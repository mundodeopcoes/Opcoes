-- Cole no Supabase: SQL Editor → New query → Run.
-- Cria a tabela da carteira (uma linha por usuário) e só deixa cada pessoa ver e alterar a própria.
create table if not exists public.carteiras (
  user_id    uuid primary key default auth.uid() references auth.users (id) on delete cascade,
  dados      jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.carteiras enable row level security;

drop policy if exists "ler a propria carteira" on public.carteiras;
drop policy if exists "criar a propria carteira" on public.carteiras;
drop policy if exists "alterar a propria carteira" on public.carteiras;
drop policy if exists "apagar a propria carteira" on public.carteiras;

create policy "ler a propria carteira"     on public.carteiras for select using (auth.uid() = user_id);
create policy "criar a propria carteira"   on public.carteiras for insert with check (auth.uid() = user_id);
create policy "alterar a propria carteira" on public.carteiras for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "apagar a propria carteira"  on public.carteiras for delete using (auth.uid() = user_id);
