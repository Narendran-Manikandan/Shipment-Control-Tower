-- Shipping documents (PDF, Excel, images). Run ONCE in Supabase: SQL Editor, New query, paste, Run.
-- Run it AFTER supabase-setup.sql. Not tested against a real Supabase project.
-- NOTE: with the public key in users.js, anyone who has the key can list, read, add and delete these
-- files. Use sample documents only for the demo.

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('ect-docs', 'ect-docs', false, 5242880, array[
  'application/pdf','application/vnd.ms-excel',
  'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet','text/csv',
  'image/png','image/jpeg','image/gif','image/webp'])
on conflict (id) do update set public = false,
  file_size_limit = excluded.file_size_limit, allowed_mime_types = excluded.allowed_mime_types;

drop policy if exists "ect docs read"   on storage.objects;
drop policy if exists "ect docs add"    on storage.objects;
drop policy if exists "ect docs delete" on storage.objects;
create policy "ect docs read"   on storage.objects for select to anon using (bucket_id = 'ect-docs');
create policy "ect docs add"    on storage.objects for insert to anon with check (bucket_id = 'ect-docs');
create policy "ect docs delete" on storage.objects for delete to anon using (bucket_id = 'ect-docs');

-- REMOVE IT (if you no longer want documents):
-- drop policy if exists "ect docs read" on storage.objects;
-- drop policy if exists "ect docs add" on storage.objects;
-- drop policy if exists "ect docs delete" on storage.objects;
