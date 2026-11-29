-- Aggregated reports (annual report, audits, grant applications).
--
-- The functions are SECURITY DEFINER so that the totals include every record, also the ones with
-- confidential tags that general users cannot open. They only ever return counts (never names or
-- free text), and they require an approved user.

create function public.report_assistance(p_from date, p_to date, p_region_id uuid default null)
returns jsonb
language plpgsql
stable
security definer
set search_path = ''
as $$
declare
  result jsonb;
begin
  if not public.has_role('general') then
    raise exception 'Not allowed' using errcode = '42501';
  end if;

  with records as (
    select r.*, m.region_id
    from public.assistance_records r
    left join public.members m on m.id = r.member_id
    where r.occurred_on between p_from and p_to
      and (p_region_id is null or m.region_id = p_region_id)
  )
  select jsonb_build_object(
    'total', (select count(*) from records),
    'families', (select count(distinct member_id) from records where member_id is not null),
    'non_members', (select count(distinct coalesce(contact_id::text, lower(trim(person_name)))) from records where member_id is null),
    'linked', (select count(*) from records where member_id is not null),
    'unlinked', (select count(*) from records where member_id is null),
    'by_month', coalesce((
      select jsonb_agg(jsonb_build_object('key', to_char(month, 'YYYY-MM'), 'count', n) order by month)
      from (select date_trunc('month', occurred_on)::date as month, count(*) as n from records group by 1) s
    ), '[]'),
    'by_tag', coalesce((
      select jsonb_agg(jsonb_build_object('key', t.id, 'code', t.code, 'name', t.name, 'sensitive', t.is_sensitive, 'count', s.n)
                       order by t.sort_order, t.code)
      from public.tags t
      join (select art.tag_id, count(*) as n from public.assistance_record_tags art
            join records r on r.id = art.record_id group by art.tag_id) s on s.tag_id = t.id
    ), '[]'),
    'by_channel', coalesce((
      select jsonb_agg(jsonb_build_object('key', channel, 'count', n) order by n desc)
      from (select unnest(channels) as channel, count(*) as n from records group by 1) s
    ), '[]'),
    'by_sex', coalesce((
      select jsonb_agg(jsonb_build_object('key', sex, 'count', n) order by n desc)
      from (select sex, count(*) as n from records group by 1) s
    ), '[]'),
    'by_topic', jsonb_build_array(
      jsonb_build_object('key', 'info_membership', 'count', (select count(*) from records where info_membership)),
      jsonb_build_object('key', 'info_social_action', 'count', (select count(*) from records where info_social_action)),
      jsonb_build_object('key', 'info_activities', 'count', (select count(*) from records where info_activities)),
      jsonb_build_object('key', 'title_information', 'count', (select count(*) from records where title_information)),
      jsonb_build_object('key', 'title_processing', 'count', (select count(*) from records where title_processing))
    ),
    'by_referral', coalesce((
      select jsonb_agg(jsonb_build_object('key', b.id, 'name', b.name, 'count', s.n) order by s.n desc)
      from public.referral_bodies b
      join (select arr.referral_body_id, count(*) as n from public.assistance_record_referrals arr
            join records r on r.id = arr.record_id group by 1) s on s.referral_body_id = b.id
    ), '[]'),
    'by_region', coalesce((
      select jsonb_agg(jsonb_build_object('key', s.region_id, 'name', rg.name, 'count', s.n) order by s.n desc)
      from (select region_id, count(*) as n from records group by 1) s
      left join public.regions rg on rg.id = s.region_id
    ), '[]')
  ) into result;

  return result;
end;
$$;

create function public.report_members(p_from date, p_to date, p_region_id uuid default null)
returns jsonb
language plpgsql
stable
security definer
set search_path = ''
as $$
declare
  result jsonb;
  ref_year integer := extract(year from p_to)::integer;
begin
  if not public.has_role('general') then
    raise exception 'Not allowed' using errcode = '42501';
  end if;

  with scoped as (
    select * from public.members m where p_region_id is null or m.region_id = p_region_id
  ),
  -- Members belonging to the association at the end of the period.
  current_members as (
    select * from scoped where joined_on <= p_to and (left_on is null or left_on > p_to)
  ),
  children as (
    select f.* from public.family_members f join current_members m on m.id = f.member_id
  )
  select jsonb_build_object(
    'members_at_end', (select count(*) from current_members),
    'joined', (select count(*) from scoped where joined_on between p_from and p_to),
    'left', (select count(*) from scoped where left_on between p_from and p_to),
    'family_members', (select count(*) from children),
    'people', (select count(*) from current_members) + (select count(*) from children),
    'by_status', coalesce((
      select jsonb_agg(jsonb_build_object('key', status, 'count', n) order by n desc)
      from (select status, count(*) as n from current_members group by 1) s
    ), '[]'),
    'joined_by_month', coalesce((
      select jsonb_agg(jsonb_build_object('key', to_char(month, 'YYYY-MM'), 'count', n) order by month)
      from (select date_trunc('month', joined_on)::date as month, count(*) as n
            from scoped where joined_on between p_from and p_to group by 1) s
    ), '[]'),
    'by_origin', coalesce((
      select jsonb_agg(jsonb_build_object('key', coalesce(origin::text, 'unknown'), 'count', n) order by n desc)
      from (select origin, count(*) as n from scoped where joined_on between p_from and p_to group by 1) s
    ), '[]'),
    'by_region', coalesce((
      select jsonb_agg(jsonb_build_object('key', s.region_id, 'name', rg.name, 'count', s.n) order by s.n desc)
      from (select region_id, count(*) as n from current_members group by 1) s
      left join public.regions rg on rg.id = s.region_id
    ), '[]'),
    'by_special_zone', coalesce((
      select jsonb_agg(jsonb_build_object('key', z.id, 'name', z.name, 'count', s.n) order by s.n desc)
      from public.special_zones z
      join (select msz.special_zone_id, count(*) as n from public.member_special_zones msz
            join current_members m on m.id = msz.member_id group by 1) s on s.special_zone_id = z.id
    ), '[]'),
    'by_family_size', coalesce((
      select jsonb_agg(jsonb_build_object('key', size, 'count', n) order by size)
      from (
        select least(1 + coalesce(c.n, 0), 5) as size, count(*) as n
        from current_members m
        left join (select member_id, count(*) as n from children group by 1) c on c.member_id = m.id
        group by 1
      ) s
    ), '[]'),
    'children_by_age', coalesce((
      select jsonb_agg(jsonb_build_object('key', bucket, 'count', n) order by bucket)
      from (
        select case
                 when ref_year - birth_year < 3 then '0-2'
                 when ref_year - birth_year < 6 then '3-5'
                 when ref_year - birth_year < 12 then '6-11'
                 when ref_year - birth_year < 18 then '12-17'
                 else '18+'
               end as bucket,
               count(*) as n
        from children group by 1
      ) s
    ), '[]')
  ) into result;

  return result;
end;
$$;

create function public.report_contacts(p_from date, p_to date)
returns jsonb
language plpgsql
stable
security definer
set search_path = ''
as $$
declare
  result jsonb;
begin
  if not public.has_role('general') then
    raise exception 'Not allowed' using errcode = '42501';
  end if;

  with period as (select * from public.contacts where contacted_on between p_from and p_to)
  select jsonb_build_object(
    'total', (select count(*) from period),
    'converted', (select count(*) from period where member_id is not null),
    'by_channel', coalesce((
      select jsonb_agg(jsonb_build_object('key', entry_channel, 'count', n) order by n desc)
      from (select entry_channel, count(*) as n from period group by 1) s
    ), '[]'),
    'by_status', coalesce((
      select jsonb_agg(jsonb_build_object('key', status, 'count', n) order by n desc)
      from (select status, count(*) as n from period group by 1) s
    ), '[]')
  ) into result;
  return result;
end;
$$;

revoke all on function public.report_assistance(date, date, uuid) from public, anon;
revoke all on function public.report_members(date, date, uuid) from public, anon;
revoke all on function public.report_contacts(date, date) from public, anon;
grant execute on function public.report_assistance(date, date, uuid) to authenticated;
grant execute on function public.report_members(date, date, uuid) to authenticated;
grant execute on function public.report_contacts(date, date) to authenticated;
