-- =============================================================================
-- Tipo de serviço (troca de peças ou reparo de placa) e termo de reparo de placa
-- Execute no SQL Editor do Supabase. Pode ser executado mais de uma vez.
-- =============================================================================

alter table public.orders add column if not exists service_type text not null default 'Troca de peças';
alter table public.orders add column if not exists board_repair jsonb not null default '{}'::jsonb;
alter table public.orders add column if not exists authorized_term text not null default '';
