-- =============================================================================
-- Fotos do aparelho na OS (checklist de entrada)
-- Execute no SQL Editor do Supabase. Pode ser executado mais de uma vez.
-- =============================================================================

-- Coluna com os links das fotos
alter table public.orders add column if not exists photos text[] not null default '{}';

-- Bucket público para leitura (links com nomes aleatórios) e upload pela chave pública
insert into storage.buckets (id, name, public)
values ('os-fotos', 'os-fotos', true)
on conflict (id) do update set public = true;

drop policy if exists "anon_upload_os_fotos" on storage.objects;
create policy "anon_upload_os_fotos" on storage.objects
  for insert to anon, authenticated
  with check (bucket_id = 'os-fotos');

drop policy if exists "public_read_os_fotos" on storage.objects;
create policy "public_read_os_fotos" on storage.objects
  for select to anon, authenticated
  using (bucket_id = 'os-fotos');
