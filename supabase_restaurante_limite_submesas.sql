-- Limite de submesas por mesa e vínculo das contas à mesa.
-- Execute depois de supabase_restaurante_submesas.sql no SQL Editor do Supabase.

alter table public.rest_mesas
  add column if not exists limite_submesas integer not null default 2;

update public.rest_mesas
   set limite_submesas = 2
 where limite_submesas is null or limite_submesas < 0;

alter table public.rest_mesas
  drop constraint if exists rest_mesas_limite_submesas_check;

alter table public.rest_mesas
  add constraint rest_mesas_limite_submesas_check
  check (limite_submesas between 0 and 50);
