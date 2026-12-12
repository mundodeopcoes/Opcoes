-- Cole no Supabase: SQL Editor → New query → Run. Pode rodar de novo sem problema.
-- Cria a tabela da carteira (uma linha por usuário) e só deixa cada pessoa ver e alterar a própria.
create table if not exists public.carteiras (
  user_id    uuid primary key default auth.uid() references auth.users (id) on delete cascade,
  dados      jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

-- permissão para usuários logados usarem a tabela (projetos novos do Supabase não dão isso sozinhos)
grant usage on schema public to authenticated;
grant select, insert, update, delete on public.carteiras to authenticated;
revoke all on public.carteiras from anon;

alter table public.carteiras enable row level security;

drop policy if exists "ler a propria carteira" on public.carteiras;
drop policy if exists "criar a propria carteira" on public.carteiras;
drop policy if exists "alterar a propria carteira" on public.carteiras;
drop policy if exists "apagar a propria carteira" on public.carteiras;

create policy "ler a propria carteira"     on public.carteiras for select to authenticated using (auth.uid() = user_id);
create policy "criar a propria carteira"   on public.carteiras for insert to authenticated with check (auth.uid() = user_id);
create policy "alterar a propria carteira" on public.carteiras for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "apagar a propria carteira"  on public.carteiras for delete to authenticated using (auth.uid() = user_id);

-- conferência: deve mostrar a tabela e as 4 regras
select tablename, policyname from pg_policies where tablename = 'carteiras';
