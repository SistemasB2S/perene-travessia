create table public.diagnostic_leads (
  id uuid primary key default gen_random_uuid(),
  full_name text not null check (char_length(trim(full_name)) between 2 and 160),
  company_name text not null check (char_length(trim(company_name)) between 2 and 180),
  relation_to_company text not null check (char_length(trim(relation_to_company)) between 2 and 80),
  employee_range text not null check (char_length(trim(employee_range)) between 1 and 80),
  revenue_range text not null check (char_length(trim(revenue_range)) between 1 and 80),
  family_participants text not null check (char_length(trim(family_participants)) between 1 and 80),
  current_objective text not null check (char_length(trim(current_objective)) between 2 and 180),
  whatsapp text not null check (char_length(regexp_replace(whatsapp, '[^0-9]', '', 'g')) between 10 and 15),
  email text not null check (email ~* '^[A-Z0-9._%+-]+@[A-Z0-9.-]+[.][A-Z]{2,}$'),
  consent boolean not null check (consent is true),
  created_at timestamptz not null default now()
);

alter table public.diagnostic_leads enable row level security;
revoke all on table public.diagnostic_leads from anon, authenticated;
grant insert on table public.diagnostic_leads to anon;

create policy "public_diagnostic_lead_insert"
on public.diagnostic_leads
for insert
to anon
with check (
  consent is true
  and char_length(trim(full_name)) between 2 and 160
  and char_length(trim(company_name)) between 2 and 180
  and char_length(regexp_replace(whatsapp, '[^0-9]', '', 'g')) between 10 and 15
);
