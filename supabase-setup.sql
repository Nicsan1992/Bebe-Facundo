-- =========================================================
-- Lista Secreta Facundo - Supabase setup
-- Correos de aviso: vicentesanmartin.fre@gmail.com , gabrielasandovalarce@gmail.com
-- =========================================================

-- 1) Tabla de regalos
create table if not exists public.gifts (
  id text primary key,
  list_id int,
  name text not null,
  description text,
  link text,
  price numeric,
  is_reserved boolean not null default false,
  reserved_by_name text,
  reserved_by_email text,
  reserved_at timestamptz
);

-- 2) Historial de reservas (auditoría)
create table if not exists public.gift_reservations (
  id bigserial primary key,
  gift_id text not null references public.gifts(id),
  gift_name text not null,
  reserver_name text not null,
  reserver_email text not null,
  created_at timestamptz not null default now()
);

-- 3) Limpiar e insertar regalos
truncate table public.gift_reservations restart identity cascade;
truncate table public.gifts restart identity cascade;

insert into public.gifts (id, list_id, name, description, link, price) values
('g1-0', 1, 'Silla Mecedora Tavia Beige', 'Silla mecedora para lactancia y descanso, color beige', 'https://www.relan.cl/products/silla-mecedora-tavia-beige', NULL),
('g2-1', 2, 'Carrito Organizador Metálico 3 Niveles Blanco', 'Carrito organizador con asa y ruedas, 3 niveles, blanco', 'https://www.falabella.com/falabella-cl/product/139542986/Carrito-Organizador-Metalico-Con-Asa-Ruedas-3-Niveles-Blanco/139542987', NULL),
('g3-2', 3, 'Colchón de Cuna 70 x 130 x 12 cm', 'Colchón para cuna, medidas 70 x 130 x 12 cm', 'https://drimkip.cl/colchon-de-cuna-70-x-130-x-12cm.html', NULL),
('g4-3', 4, 'Sábanas 300 Hilos Cuna Evolutiva 70x140 cm - Blanco', 'Juego de sábanas 300 hilos para cuna evolutiva, blanco', 'https://www.carestino.cl/producto/sabanas-300-hilos-para-cuna-evolutiva-de-70x140cm-blanco/', NULL),
('g5-4', 5, 'Set cuna colecho', 'Juego de sabanas para cuna colecho', 'https://www.mercadolibre.cl/p/MLC66949598?matt_tool=94515950&pdp_filters=item_id:MLC3951906738&ua=B9zOXpOk2dRNNHufD0fdlZmi0FWVMcxB3pMU7La9ZvOCgPC8#origin=share&sid=share&wid=MLC3951906738&action=whatsapp', 35000.0),
('g6-5', 6, 'Set 2 Sacaleche / Extractor de Leche Materna con Control Remoto + 10 Bolsas', 'Extractor de leche materna eléctrico con control remoto, incluye 10 bolsas', 'https://bebesit.cl/products/set-2-sacaleche-extractor-leche-materna-control-remoto-10-bolsas', NULL),
('g7-6', 7, 'Monitor Digital Portátil', 'Monitor de bebé digital portátil', 'https://bebesit.cl/products/monitor-digital-portatil', NULL),
('g8-7', 8, 'Porta Bebé B009R Gris', 'Porta bebé / canguro ergonómico, color gris', 'https://www.baby-planet.cl/products/porta-bebe-b009r-grey', NULL),
('g9-8', 9, 'Mudador Portátil', 'Mudador portátil para cambio de pañales', 'https://www.simplegracia.cl/products/mudador-portatil', NULL),
('g10-9', 10, 'Bolso Maternal Premium Black Gold', 'Bolso maternal / pañalera premium, negro y dorado', 'https://www.falabella.com/falabella-cl/product/149733952/bolso-maternal-premium-black-gold/149733953', NULL),
('g11-10', 11, 'Set de tutos', 'Set de mantas tutos para bebé', 'https://www.mercadolibre.cl/up/MLCU2465876591?matt_tool=94515950&pdp_filters=item_id:MLC2747915966&ua=j8pRcmUQSLOSCghFQDD2AVh7iYa7jC8dYCUQDNPZFeCubKHm#origin=share&sid=share&wid=MLC2747915966&action=whatsapp', 8450.0),
('g12-11', 12, 'Manta de Algodón Café', 'Manta de algodón para bebé, color café', 'https://www.falabella.com/falabella-cl/product/148487017/manta-algodon-cafe/149835148', NULL),
('g13-12', 13, 'Set de tutos', 'Set de tutos (manta)', 'https://www.mercadolibre.cl/p/MLC62526330?attributes=PATTERN_NAME:MLC65971669,COLOR:MLC62526330&matt_tool=94515950&pdp_filters=item_id:MLC1766382955&ua=eamZgWlr3bKhL-M95dN4sUZki0E9sB16ATTw9MZF_iWelGnE#origin=share&sid=share&wid=MLC1766382955&action=whatsapp', 8990.0),
('g14-13', 14, 'Pack de Baberos', 'Baberos', 'https://www.mercadolibre.cl/p/MLC65124676?matt_tool=94515950&pdp_filters=item_id:MLC3553346636&ua=U_tmyNxeuCcCok2-SmmGtaF6p3qSsTyI47Vfw3L8IQVpCndh#origin=share&sid=share&wid=MLC3553346636&action=whatsapp', 9990.0),
('g15-14', 15, 'Cobertor de cuna', 'Cobertor de cuna', 'https://www.mercadolibre.cl/up/MLCU3556047941?matt_tool=94515950&pdp_filters=item_id:MLC3332335336&ua=FKE0BzVQ7T5GNRHPGqIE6k-osu9n0-GmcxMzPq08za_XwuRD#origin=share&sid=share&wid=MLC3332335336&action=whatsapp', 14990.0),
('g16-15', 16, 'Manta / Frazada Polar para Bebés', 'Manta polar suave para bebé', 'https://www.falabella.com/falabella-cl/product/147969186/Manta-Frazada-Cobija-Polar-Para-Bebes/147969189', NULL),
('g17-16', 17, 'Manta Regalería Niño Celeste', 'Manta de regalo para niño, color celeste', 'https://www.opaline.cl/manta-regaleria-nino-celeste-mnpl0340i25/p', NULL),
('g18-17', 18, 'Saco de Dormir Unisex', 'Saco de dormir para bebé, unisex', 'https://www.opaline.cl/saco-de-dormir-unisex/p', NULL),
('g19-18', 19, 'Pack de toallas de baño', 'Toallas de baño', 'https://www.mercadolibre.cl/up/MLCU4141102446?matt_tool=94515950&pdp_filters=item_id:MLC2013912027&ua=fPaCkSJSsw3M7-iXxUoMlxc1gp96YiBRWIM2eLXrqBj706fr#origin=share&sid=share&wid=MLC2013912027&action=whatsapp', 18250.0),
('g20-19', 20, 'Protecto Cama', 'Protecto de cama', 'https://www.mercadolibre.cl/up/MLCU4026952279?matt_tool=94515950&pdp_filters=item_id:MLC4034285808&ua=fg7_dyR7qS0ehi-yORCQ5zal5KDvTz0bYkuGNrh1Bdrcy53S#origin=share&sid=share&wid=MLC4034285808&action=whatsapp', 14715.0),
('g21-20', 21, 'Cojín de lactancia', 'Cojín de lactancia', 'https://www.mercadolibre.cl/up/MLCU4010784599?matt_tool=94515950&pdp_filters=item_id:MLC1976973383&ua=Xa6JbuUG224R5DoBiQWojNK25RNNRCX3_VLbfYm7vAx1OWi6#origin=share&sid=share&wid=MLC1976973383&action=whatsapp', 29990.0),
('g22-21', 22, 'Mamadera', 'Mamadera Phillips', 'https://www.mercadolibre.cl/p/MLC29164190?matt_tool=94515950&pdp_filters=item_id:MLC4085080602&ua=nhLqsAXbIzTGZ71W7A6NGPLZiKvgjUhGbyDkgti5nmKeO4V5#origin=share&sid=share&wid=MLC4085080602&action=whatsapp', 15990.0),
('g23-22', 23, 'Aspirador Nasal Eléctrico para Bebé (Saca Mocos)', 'Limpiador / aspirador nasal eléctrico para bebé', 'https://www.falabella.com/falabella-cl/product/140928208/Aspirador-Nasal-Para-Bebe-Saca-Mocos-Electrico-Limpiador/140928209', NULL),
('g24-23', 24, 'Lima de uñas de bebé', '', 'https://www.mercadolibre.cl/p/MLC41552105?matt_tool=94515950&pdp_filters=item_id:MLC3037581468&ua=KEjGmAJz56i5H-LqZGYwoUBC-B15F7jeZ8QNbFZV8_rzi3F2#origin=share&sid=share&wid=MLC3037581468&action=whatsapp', 11695.0),
('g25-24', 25, 'Juego de Sábanas Cuna Colecho Bebé', 'Juego de sábanas para cuna de colecho', 'https://www.falabella.com/falabella-cl/product/137955281/Juego-de-sabana-cuna-colecho-bebe/137955282', NULL),
('g26-25', 26, 'Bee Bee Juego de Sábanas Colecho Punto Beige', 'Juego de sábanas colecho, tejido punto, beige', 'https://www.falabella.com/falabella-cl/product/16379704/Bee-Bee-Juego-Sabanas-Colecho-Punto-Beige/16379704', NULL),
('g27-26', 27, 'Juego de Sábanas Colecho Estrellas Grises', 'Juego de sábanas colecho, diseño estrellas grises', 'https://www.falabella.com/falabella-cl/product/128374413/JUEGO-DE-SABANAS-COLECHO-ESTRELLAS-GRISES/128374414', NULL),
('g28-27', 28, 'Sábanas 300 Hilos Cuna Evolutiva 70x140 cm - Beige', 'Juego de sábanas 300 hilos para cuna evolutiva, beige', 'https://www.carestino.cl/producto/sabanas-300-hilos-para-cuna-evolutiva-de-70x140cm-beige/', NULL),
('g29-28', 29, 'Chupete Ultra Soft 0-6 Niño Philips Avent', 'Chupete Philips Avent Ultra Soft, 0-6 meses, niño', 'https://www.falabella.com/falabella-cl/product/146246576/Chupete-Ultra-Soft-0-6-Nino-Philips-Avent/146246577', NULL),
('g30-29', 30, 'Pack x3 Tutos de Algodón Bebesit', 'Pack de 3 tutos (mantitas de apego) de algodón, Bebesit', 'https://www.falabella.com/falabella-cl/product/80759469/pack-x3-tutos-algodon-bebesit/80759469', NULL),
('g31-30', 31, 'Pañales Talla RN', '', NULL, NULL),
('g32-31', 32, 'Pañales Talla P1', '', NULL, NULL),
('g33-32', 33, 'Pañales Talla P2', '', NULL, NULL),
('g34-33', 34, 'Pañales Talla P3', '', NULL, NULL),
('g35-34', 35, 'Pañales Talla P3', '', NULL, NULL);

-- 4) RLS
alter table public.gifts enable row level security;
alter table public.gift_reservations enable row level security;

drop policy if exists "public read gifts" on public.gifts;
create policy "public read gifts" on public.gifts
  for select to anon, authenticated using (true);

drop policy if exists "public read reservations" on public.gift_reservations;
create policy "public read reservations" on public.gift_reservations
  for select to anon, authenticated using (true);

-- No inserts/updates directos desde el cliente (solo por función)
drop policy if exists "no direct write gifts" on public.gifts;
-- sin policy de write = denegado por defecto con RLS

-- 5) Función segura de reserva (evita doble reserva)
create or replace function public.reserve_gift(
  p_gift_id text,
  p_name text,
  p_email text
) returns json
language plpgsql
security definer
set search_path = public
as $$
declare
  v_gift public.gifts%rowtype;
  v_name text := trim(p_name);
  v_email text := lower(trim(p_email));
begin
  if v_name is null or length(v_name) < 2 then
    return json_build_object('ok', false, 'error', 'Nombre inválido');
  end if;
  if v_email is null or position('@' in v_email) = 0 then
    return json_build_object('ok', false, 'error', 'Correo inválido');
  end if;

  select * into v_gift from public.gifts where id = p_gift_id for update;
  if not found then
    return json_build_object('ok', false, 'error', 'Regalo no encontrado');
  end if;
  if v_gift.is_reserved then
    return json_build_object('ok', false, 'error', 'Este regalo ya fue reservado', 'reserved_by', v_gift.reserved_by_name);
  end if;

  update public.gifts
  set is_reserved = true,
      reserved_by_name = v_name,
      reserved_by_email = v_email,
      reserved_at = now()
  where id = p_gift_id;

  insert into public.gift_reservations (gift_id, gift_name, reserver_name, reserver_email)
  values (p_gift_id, v_gift.name, v_name, v_email);

  return json_build_object(
    'ok', true,
    'gift_id', p_gift_id,
    'gift_name', v_gift.name,
    'reserved_by_name', v_name,
    'reserved_by_email', v_email,
    'link', v_gift.link
  );
end;
$$;

revoke all on function public.reserve_gift(text, text, text) from public;
grant execute on function public.reserve_gift(text, text, text) to anon, authenticated;

-- 6) Lectura
grant select on public.gifts to anon, authenticated;
grant select on public.gift_reservations to anon, authenticated;
