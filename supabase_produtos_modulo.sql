-- Separa o catálogo de produtos por módulo ativo.
alter table public.produtos
  add column if not exists modulo text not null default 'comercial';
alter table public.produtos
  drop constraint if exists produtos_modulo_check;
alter table public.produtos
  add constraint produtos_modulo_check check (modulo in ('comercial','oficina','assistencia'));
create index if not exists idx_produtos_workspace_modulo on public.produtos(workspace_id, modulo);
