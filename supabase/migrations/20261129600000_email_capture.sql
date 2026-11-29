-- Capture mode for outgoing e-mail (EMAIL_DELIVERY=capture, used by the public demo).
-- Captured e-mails are not sent: the rendered message is stored so the app can show a preview.
-- Sent and failed e-mails keep only the subject (no body copies of real messages).

alter table public.email_log
  add column subject text,
  add column body_text text,
  add column body_html text;

alter table public.email_log drop constraint email_log_status_check;
alter table public.email_log
  add constraint email_log_status_check check (status in ('sent', 'failed', 'captured'));

create index email_log_member_idx on public.email_log (member_id, sent_at desc);
