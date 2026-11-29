-- Membership fees and payments.
--
-- * A payment covers [period_start, period_end]; a member is "paid up" while period_end >= today.
-- * The member status follows the payments automatically (active <-> pending_payment); manual states
--   (exempt, issue, left) are never overwritten.
-- * Accounting permission: every approved user can read fees, but only users with
--   profiles.can_manage_accounting (and administrators, always) can record, change or delete payments,
--   grant or remove fee exemptions, attach receipts and send fee reminders.
-- * Receipts are stored in the private "receipts" bucket. They may show bank or ID details, so they can
--   only be opened by restricted users and above, or by accounting managers.

-- ---------------------------------------------------------------------------------------------------
-- Accounting permission
-- ---------------------------------------------------------------------------------------------------
alter table public.profiles add column can_manage_accounting boolean not null default false;

create function public.can_manage_accounting()
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select public.has_role('admin')
    or (public.has_role('general')
      and coalesce((select p.can_manage_accounting from public.profiles p where p.id = auth.uid()), false));
$$;
revoke all on function public.can_manage_accounting() from public, anon;
grant execute on function public.can_manage_accounting() to authenticated;

-- Only administrators grant roles or the accounting permission.
create or replace function public.protect_profile_role()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  if auth.uid() is not null and not public.has_role('admin') then
    if new.role is distinct from old.role then
      raise exception 'Only administrators can change roles' using errcode = '42501';
    end if;
    if new.can_manage_accounting is distinct from old.can_manage_accounting then
      raise exception 'Only administrators can grant the accounting permission' using errcode = '42501';
    end if;
  end if;
  return new;
end;
$$;

drop policy "staff full access" on public.membership_fees;
create policy "staff read fees" on public.membership_fees
  for select to authenticated using (public.has_role('general'));
create policy "accounting insert fees" on public.membership_fees
  for insert to authenticated with check (public.can_manage_accounting());
create policy "accounting update fees" on public.membership_fees
  for update to authenticated using (public.can_manage_accounting()) with check (public.can_manage_accounting());
create policy "accounting delete fees" on public.membership_fees
  for delete to authenticated using (public.can_manage_accounting());

-- Fee exemptions are part of the accounting situation. Leaving, re-admission and incidents are not.
create function public.protect_fee_exemption()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  if auth.uid() is null or public.can_manage_accounting() then
    return new;
  end if;
  if tg_table_name = 'members' then
    if (new.status = 'exempt' and (tg_op = 'INSERT' or old.status <> 'exempt'))
      or (tg_op = 'UPDATE' and old.status = 'exempt' and new.status in ('active', 'pending_payment')) then
      raise exception 'Only accounting managers can grant or remove fee exemptions' using errcode = '42501';
    end if;
  elsif tg_op = 'INSERT' then
    if new.fee_exempt or new.fee_exemption_reason is not null then
      raise exception 'Only accounting managers can grant or remove fee exemptions' using errcode = '42501';
    end if;
  elsif new.fee_exempt is distinct from old.fee_exempt
    or new.fee_exemption_reason is distinct from old.fee_exemption_reason then
    raise exception 'Only accounting managers can grant or remove fee exemptions' using errcode = '42501';
  end if;
  return new;
end;
$$;

create trigger protect_fee_exemption
  before insert or update of status on public.members
  for each row execute function public.protect_fee_exemption();
create trigger protect_fee_exemption
  before insert or update of fee_exempt, fee_exemption_reason on public.member_private
  for each row execute function public.protect_fee_exemption();

alter table public.instance_settings
  add column fee_reminder_days integer not null default 30 check (fee_reminder_days between 0 and 365);
grant select (fee_reminder_days) on public.instance_settings to authenticated;

alter table public.membership_fees
  add column notes text,
  add column created_by uuid default auth.uid() references auth.users (id) on delete set null;

create index membership_fees_member_idx on public.membership_fees (member_id, period_end desc);
create index membership_fees_paid_on_idx on public.membership_fees (paid_on);

-- ---------------------------------------------------------------------------------------------------
-- Status synchronisation
-- ---------------------------------------------------------------------------------------------------
create function public.sync_member_fee_status(p_member_id uuid)
returns void
language sql
security definer
set search_path = ''
as $$
  update public.members m
  set status = case
    when (select max(f.period_end) from public.membership_fees f where f.member_id = m.id) >= current_date
      then 'active'::public.member_status
    else 'pending_payment'::public.member_status
  end
  where m.id = p_member_id
    and m.status in ('active', 'pending_payment')
    and m.status is distinct from case
      when (select max(f.period_end) from public.membership_fees f where f.member_id = m.id) >= current_date
        then 'active'::public.member_status
      else 'pending_payment'::public.member_status
    end;
$$;

create function public.membership_fees_sync_status()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  if tg_op in ('UPDATE', 'DELETE') then
    perform public.sync_member_fee_status(old.member_id);
  end if;
  if tg_op in ('INSERT', 'UPDATE') then
    perform public.sync_member_fee_status(new.member_id);
  end if;
  return null;
end;
$$;

create trigger sync_member_status
  after insert or update or delete on public.membership_fees
  for each row execute function public.membership_fees_sync_status();

-- Daily: members whose last period ended yesterday go back to pending_payment.
create function public.sync_all_member_fee_statuses()
returns integer
language plpgsql
security definer
set search_path = ''
as $$
declare
  n integer;
begin
  with paid as (
    select m.id,
      case when max(f.period_end) >= current_date then 'active' else 'pending_payment' end::public.member_status as expected
    from public.members m
    left join public.membership_fees f on f.member_id = m.id
    where m.status in ('active', 'pending_payment')
    group by m.id
  )
  update public.members m set status = paid.expected
  from paid
  where m.id = paid.id and m.status <> paid.expected;
  get diagnostics n = row_count;
  return n;
end;
$$;
revoke all on function public.sync_all_member_fee_statuses() from public, anon, authenticated;
revoke all on function public.sync_member_fee_status(uuid) from public, anon, authenticated;

create extension if not exists pg_cron with schema pg_catalog;
select cron.schedule('sync-member-fee-statuses', '15 0 * * *', 'select public.sync_all_member_fee_statuses()');

-- ---------------------------------------------------------------------------------------------------
-- Overview used by the fees page (RLS of the underlying tables applies: security_invoker)
-- ---------------------------------------------------------------------------------------------------
create view public.member_fee_overview
with (security_invoker = true)
as
select
  m.id,
  m.member_number,
  m.first_name,
  m.last_name,
  m.email,
  m.phone,
  m.status,
  m.joined_on,
  f.paid_until,
  f.last_paid_on,
  f.last_amount,
  coalesce(f.payments, 0) as payments,
  r.last_reminder_at,
  case
    when m.status = 'left' then 'left'
    when m.status = 'exempt' then 'exempt'
    when f.paid_until is null then 'never_paid'
    when f.paid_until < current_date then 'overdue'
    when f.paid_until < current_date + s.fee_reminder_days then 'expiring'
    else 'current'
  end as fee_state
from public.members m
cross join public.instance_settings s
left join lateral (
  select
    max(period_end) as paid_until,
    max(paid_on) as last_paid_on,
    (array_agg(amount order by paid_on desc))[1] as last_amount,
    count(*) as payments
  from public.membership_fees
  where member_id = m.id
) f on true
left join lateral (
  select max(sent_at) as last_reminder_at
  from public.email_log
  where member_id = m.id and kind = 'fee_reminder' and status in ('sent', 'captured')
) r on true;

grant select on public.member_fee_overview to authenticated;

-- Income and payments per month for the fees page (aggregates only).
create function public.fee_income_summary(p_from date, p_to date)
returns table (month date, payments bigint, amount numeric)
language sql
stable
security invoker
set search_path = ''
as $$
  select date_trunc('month', paid_on)::date, count(*), sum(amount)
  from public.membership_fees
  where paid_on between p_from and p_to
  group by 1
  order by 1;
$$;
revoke all on function public.fee_income_summary(date, date) from public, anon;
grant execute on function public.fee_income_summary(date, date) to authenticated;

-- ---------------------------------------------------------------------------------------------------
-- Receipts bucket
-- ---------------------------------------------------------------------------------------------------
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('receipts', 'receipts', false, 5242880, array['application/pdf', 'image/png', 'image/jpeg', 'image/webp'])
on conflict (id) do nothing;

create policy "accounting upload receipts" on storage.objects
  for insert to authenticated with check (bucket_id = 'receipts' and public.can_manage_accounting());
create policy "restricted or accounting read receipts" on storage.objects
  for select to authenticated
  using (bucket_id = 'receipts' and (public.has_role('restricted') or public.can_manage_accounting()));
create policy "accounting delete receipts" on storage.objects
  for delete to authenticated using (bucket_id = 'receipts' and public.can_manage_accounting());
