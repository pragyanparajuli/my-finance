-- Run this entire script in Supabase Dashboard > SQL Editor.
create extension if not exists pgcrypto;
create table if not exists public.accounts (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  name text not null,
  kind text not null default 'Bank',
  opening_balance numeric(16,2) not null default 0,
  created_at timestamptz not null default now()
);
create table if not exists public.transactions (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  account_id uuid not null references public.accounts(id) on delete cascade,
  txn_date date not null,
  description text not null,
  amount numeric(16,2) not null,
  txn_type text not null default 'expense' check (txn_type in ('income','expense','transfer')),
  category text not null default 'Other',
  source text,
  external_id text,
  created_at timestamptz not null default now()
);
create unique index if not exists transactions_user_external_unique
  on public.transactions(user_id, external_id);
create index if not exists transactions_user_date_idx on public.transactions(user_id, txn_date desc);
create table if not exists public.category_rules (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  keyword text not null,
  category text not null,
  created_at timestamptz not null default now(),
  unique(user_id, keyword)
);

alter table public.accounts enable row level security;
alter table public.transactions enable row level security;
alter table public.category_rules enable row level security;

drop policy if exists "Users manage own accounts" on public.accounts;
create policy "Users manage own accounts" on public.accounts for all to authenticated
using (auth.uid() = user_id) with check (auth.uid() = user_id);
drop policy if exists "Users manage own transactions" on public.transactions;
create policy "Users manage own transactions" on public.transactions for all to authenticated
using (auth.uid() = user_id and exists (select 1 from public.accounts a where a.id = account_id and a.user_id = auth.uid()))
with check (auth.uid() = user_id and exists (select 1 from public.accounts a where a.id = account_id and a.user_id = auth.uid()));
drop policy if exists "Users manage own category rules" on public.category_rules;
create policy "Users manage own category rules" on public.category_rules for all to authenticated
using (auth.uid() = user_id) with check (auth.uid() = user_id);
