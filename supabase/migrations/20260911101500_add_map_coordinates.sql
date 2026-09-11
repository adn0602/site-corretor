-- Coordenadas para o mapa público de empreendimentos.
alter table public.lancamentos
  add column if not exists latitude double precision,
  add column if not exists longitude double precision;

create index if not exists lancamentos_coordinates_idx
  on public.lancamentos (latitude, longitude)
  where latitude is not null and longitude is not null;

comment on column public.lancamentos.latitude is 'Latitude do endereço do empreendimento para exibição no mapa.';
comment on column public.lancamentos.longitude is 'Longitude do endereço do empreendimento para exibição no mapa.';
