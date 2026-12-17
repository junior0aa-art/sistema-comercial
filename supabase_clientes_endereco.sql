-- Dados adicionais de endereço para entrega e referência do cliente.
alter table public.clientes add column if not exists complemento text;
alter table public.clientes add column if not exists ponto_referencia text;
