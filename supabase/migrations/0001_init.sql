create extension if not exists pgcrypto;

create table if not exists shops (
  id uuid primary key default gen_random_uuid(),
  user_id uuid,
  name text not null,
  address text not null,
  area text,
  city text not null,
  phone text,
  meat_types text[] default '{}',
  hours text,
  source text default 'admin',
  confidence numeric default 1.0,
  review_status text default 'published',
  created_at timestamptz not null default now()
);
alter table shops enable row level security;
drop policy if exists "shops_v1_read" on shops;
create policy "shops_v1_read" on shops for select using (true);
drop policy if exists "shops_v1_write" on shops;
create policy "shops_v1_write" on shops for all using (true) with check (true);

create table if not exists submissions (
  id uuid primary key default gen_random_uuid(),
  user_id uuid,
  name text not null,
  address text not null,
  area text,
  city text not null,
  phone text,
  meat_types text[] default '{}',
  hours text,
  submitter_note text,
  source text default 'public_form',
  confidence numeric default 0.5,
  review_status text default 'pending',
  created_at timestamptz not null default now()
);
alter table submissions enable row level security;
drop policy if exists "submissions_v1_read" on submissions;
create policy "submissions_v1_read" on submissions for select using (true);
drop policy if exists "submissions_v1_write" on submissions;
create policy "submissions_v1_write" on submissions for all using (true) with check (true);

create table if not exists audit_logs (
  id uuid primary key default gen_random_uuid(),
  user_id uuid,
  action text not null,
  target_table text not null,
  target_id uuid,
  actor text default 'anonymous',
  metadata jsonb,
  created_at timestamptz not null default now()
);
alter table audit_logs enable row level security;
drop policy if exists "audit_logs_v1_read" on audit_logs;
create policy "audit_logs_v1_read" on audit_logs for select using (true);
drop policy if exists "audit_logs_v1_write" on audit_logs;
create policy "audit_logs_v1_write" on audit_logs for all using (true) with check (true);

insert into shops (name, address, area, city, phone, meat_types, hours, source, confidence, review_status) values
('Tayyib Halal Butchers', '12 Stratford Road', 'Sparkbrook', 'Birmingham', '0121 773 4455', array['beef','mutton','chicken'], 'Mon–Sat 8am–7pm', 'seed', 1.0, 'published'),
('Bismillah Meat Centre', '45 Ladypool Road', 'Coventry', 'Birmingham', '0121 449 2210', array['beef','chicken'], 'Mon–Sun 9am–8pm', 'seed', 1.0, 'published'),
('Al-Noor Halal Meats', '7 Whitechapel Road', 'Whitechapel', 'London', '020 7377 8899', array['beef','mutton','chicken'], 'Mon–Sun 7am–9pm', 'seed', 1.0, 'published'),
('Zabiha Fresh Poultry', '301 Drummond Street', 'Euston', 'London', '020 7388 1200', array['chicken'], 'Tue–Sun 10am–7pm', 'seed', 1.0, 'published'),
('Madina Halal Butchers', '18 Wilmslow Road', 'Rusholme', 'Manchester', '0161 256 7700', array['beef','mutton'], 'Mon–Sat 8am–6:30pm', 'seed', 1.0, 'published')
on conflict do nothing;

insert into submissions (name, address, area, city, phone, meat_types, hours, submitter_note, source, confidence, review_status) values
('Greenland Halal', '5 Cromer Street', 'Balsall Heath', 'Birmingham', '0121 440 9090', array['beef','chicken'], 'Mon–Sat 9am–6pm', 'Small shop, good prices on chicken.', 'public_form', 0.5, 'pending')
on conflict do nothing;