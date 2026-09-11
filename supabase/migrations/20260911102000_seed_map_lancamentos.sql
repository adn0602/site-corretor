-- Carga inicial dos empreendimentos publicados no mapa.
insert into public.lancamentos (
  notion_page_id, slug, nome, status, visibilidade_site, bairro, endereco,
  incorporadora, construtora, tipologia, area, preco_inicial, descricao,
  imagem_url, materiais_url, pagina_url, destaque, ordem_destaque, fonte,
  latitude, longitude
)
values
  (
    '3d5a2225-4193-814a-af01-d68434712892', 'jaguaripe-289', 'Jaguaripe 289',
    'Ativo', 'Publicado', 'Ipanema',
    'Rua Barão de Jaguaripe, 289 - Ipanema, Rio de Janeiro - RJ',
    'Piimo - Empreendimentos Imobiliários', 'Piimo - Empreendimentos Imobiliários',
    'Não informado no material público consultado', null, null,
    'Lançamento imobiliário da Piimo em Ipanema.',
    'https://site-corretor-seven.vercel.app/IMAGEM_JAGUARIPE_289.webp',
    'https://linktr.ee/jaguaripe289',
    'https://site-corretor-seven.vercel.app/empreendimentos/jaguaripe-289.html',
    true, 1, 'Notion', -22.9814118, -43.2079885
  ),
  (
    '3d4a2225-4193-815c-aaa2-d85e6d4e40da', 'origem-porto-imperial', 'Origem Porto Imperial',
    'Ativo', 'Publicado', 'São Cristóvão',
    'R. Fonseca Teles, 120 - Imperial de São Cristóvão, Rio de Janeiro - RJ, 20940-200',
    'Riva Incorporadora', 'Riva Incorporadora',
    '2 e 3 quartos com suíte, varanda gourmet e vaga coberta', null, null,
    'Empreendimento residencial da Riva Incorporadora em São Cristóvão.',
    'https://site-corretor-seven.vercel.app/IMAGEM_ORIGEM_PORTO.webp',
    'https://linktr.ee/origemportoimperial.vendas',
    'https://site-corretor-seven.vercel.app/empreendimentos/origem-porto-imperial.html',
    true, 2, 'Notion', -22.9029263, -43.2201810
  ),
  (
    '3a8a2225-4193-809d-85c0-ccc5fd519e9d', 'pura-artefacto-ilha-pura-btg', 'Pura Artefacto - Ilha Pura BTG',
    'Ativo', 'Publicado', 'Barra Olímpica',
    'Avenida Salvador Allende, 3200, Barra Olímpica, Rio de Janeiro - RJ, 22790-714',
    'Artefacto', 'TBG', '3 a 4 suítes, 123m² a 145m² e coberturas duplex',
    '123m² a 286m²', 1291000, 'Empreendimento em vendas na Barra Olímpica.',
    'https://site-corretor-seven.vercel.app/IMAGEM_ILHA_PURA.webp',
    'https://linktr.ee/puraporartefacto',
    'https://site-corretor-seven.vercel.app/empreendimentos/ilha-pura-astra.html',
    true, 3, 'Notion', -22.98351, -43.41166
  )
on conflict (notion_page_id) do update set
  slug = excluded.slug,
  nome = excluded.nome,
  status = excluded.status,
  visibilidade_site = excluded.visibilidade_site,
  bairro = excluded.bairro,
  endereco = excluded.endereco,
  incorporadora = excluded.incorporadora,
  construtora = excluded.construtora,
  tipologia = excluded.tipologia,
  area = excluded.area,
  preco_inicial = excluded.preco_inicial,
  descricao = excluded.descricao,
  imagem_url = excluded.imagem_url,
  materiais_url = excluded.materiais_url,
  pagina_url = excluded.pagina_url,
  destaque = excluded.destaque,
  ordem_destaque = excluded.ordem_destaque,
  fonte = excluded.fonte,
  latitude = excluded.latitude,
  longitude = excluded.longitude,
  atualizado_em = now();
