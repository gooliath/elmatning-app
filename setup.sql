-- Elmätning och vatten: kör hela filen en gång i Supabase → SQL Editor → Run.

create table if not exists public.docs (
  coll text not null,
  id text not null,
  data jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (coll, id)
);

alter table public.docs enable row level security;
grant select, insert, update, delete on public.docs to authenticated;
alter table public.docs replica identity full;

drop policy if exists "inloggade kan allt" on public.docs;
create policy "inloggade kan allt" on public.docs
  for all to authenticated using (true) with check (true);

do $$ begin
  alter publication supabase_realtime add table public.docs;
exception when duplicate_object then null; end $$;

-- Startdata: företaget, fastigheterna och lokalerna med andelar för vatten och värme.
insert into public.docs (coll, id, data) values
  ('settings','main','{"company": "Bergman & Gustavsson Holding AB", "vat": 0.25, "props": [{"id": "lodgatan", "name": "Lodgatan 10"}, {"id": "hyvelgatan", "name": "Hyvelgatan 38"}], "addr": "", "pay": "", "days": 30}'::jsonb),
  ('objects','L-A','{"id": "L-A", "prop": "lodgatan", "kundnr": "", "namn": "Sr Bilcenter", "order": 1, "water": 0.075}'::jsonb),
  ('objects','L-B','{"id": "L-B", "prop": "lodgatan", "kundnr": "", "namn": "Viking Kontroll", "order": 2, "water": 0.025}'::jsonb),
  ('objects','L-C','{"id": "L-C", "prop": "lodgatan", "kundnr": "", "namn": "CityMail", "order": 3, "water": 0.0375}'::jsonb),
  ('objects','L-D','{"id": "L-D", "prop": "lodgatan", "kundnr": "", "namn": "CityMail", "order": 4, "water": 0.0375}'::jsonb),
  ('objects','L-E','{"id": "L-E", "prop": "lodgatan", "kundnr": "", "namn": "Knivsta Carwash", "order": 5, "water": 0.7}'::jsonb),
  ('objects','L-F','{"id": "L-F", "prop": "lodgatan", "kundnr": "", "namn": "Viking Kontroll", "order": 6, "water": 0.025}'::jsonb),
  ('objects','L-G','{"id": "L-G", "prop": "lodgatan", "kundnr": "", "namn": "Viking Kontroll", "order": 7, "water": 0.025}'::jsonb),
  ('objects','L-H','{"id": "L-H", "prop": "lodgatan", "kundnr": "", "namn": "Knivsta Billackering", "order": 8, "water": 0.075}'::jsonb),
  ('objects','H-A','{"id": "H-A", "prop": "hyvelgatan", "kundnr": "", "namn": "Raw Motion", "order": 9, "water": 1.0, "heat": 0.7}'::jsonb),
  ('objects','H-B','{"id": "H-B", "prop": "hyvelgatan", "kundnr": "", "namn": "Musikstudio", "order": 10}'::jsonb),
  ('objects','H-C','{"id": "H-C", "prop": "hyvelgatan", "kundnr": "", "namn": "Simrace Sweden", "order": 11}'::jsonb)
on conflict (coll, id) do nothing;
