-- Security fixes (Dec 2026): RLS on exposed tables + lock journal RPC

alter table public.ticket_types enable row level security;
alter table public.coa_accounts enable row level security;
alter table public.etr_receipts enable row level security;

create policy ticket_types_public_read on public.ticket_types for select using (is_active = true);
create policy ticket_types_admin_all on public.ticket_types for all using (auth.role() = 'authenticated') with check (auth.role() = 'authenticated');
create policy coa_accounts_admin_all on public.coa_accounts for all using (auth.role() = 'authenticated') with check (auth.role() = 'authenticated');
create policy etr_receipts_admin_all on public.etr_receipts for all using (auth.role() = 'authenticated') with check (auth.role() = 'authenticated');

revoke execute on function public.post_journal_entry(text, text, uuid, text, text, numeric, text) from public, anon;
grant execute on function public.post_journal_entry(text, text, uuid, text, text, numeric, text) to authenticated, service_role;
alter function public.post_journal_entry(text, text, uuid, text, text, numeric, text) set search_path = public;
