-- PKM Lucky Draw v2.9.4 migration for an EXISTING Supabase database.
-- Run in Supabase SQL Editor. Existing participant rows are preserved.

-- Backfill older rows that were registered before Name and Contact became mandatory.
update public.participants
set full_name = 'LEGACY REGISTRATION'
where full_name is null or btrim(full_name) = '';

update public.participants
set name_key = 'LEGACY-' || id::text
where name_key is null or btrim(name_key) = '';

update public.participants
set contact = 'NOT PROVIDED'
where contact is null or btrim(contact) = '';

update public.participants
set contact_key = 'LEGACY-' || id::text
where contact_key is null or btrim(contact_key) = '';

alter table public.participants alter column full_name set not null;
alter table public.participants alter column name_key set not null;
alter table public.participants alter column nric set not null;
alter table public.participants alter column nric_key set not null;
alter table public.participants alter column contact set not null;
alter table public.participants alter column contact_key set not null;

-- Ensure the expected public Storage bucket exists. The API can also create it
-- automatically at first upload when using the server-side service-role key.
insert into storage.buckets (id, name, public)
values ('lucky-draw', 'lucky-draw', true)
on conflict (id) do update set public = true;
