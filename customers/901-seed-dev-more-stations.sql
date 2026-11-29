--liquibase formatted sql

-- Mas estaciones de DESARROLLO para que haya ordenes en varias sedes (R2). Solo --contexts=dev.

--changeset fumiga:customers-901-seed-dev-more-stations context:dev
INSERT INTO customers.station (id, site_id, type, code, zone, location_detail, qr_code, status, map_x, map_y)
SELECT gen_random_uuid(), t.site_id::uuid, t.type, t.type || '-' || lpad(n::text, 2, '0'), t.zone, t.zone || ' - punto ' || n,
       'FP-' || upper(substr(md5(t.site_id || t.type || n), 1, 12)), 'active', 20 + n * 40, t.y
FROM (VALUES
  ('00000000-0000-0000-0000-000000005102', 'EC', 4, 'Perimetro exterior', 20),
  ('00000000-0000-0000-0000-000000005102', 'UV', 2, 'Almacen',            200),
  ('00000000-0000-0000-0000-000000005102', 'TP', 2, 'Almacen',            320),
  ('00000000-0000-0000-0000-000000005201', 'EC', 6, 'Perimetro exterior', 20),
  ('00000000-0000-0000-0000-000000005201', 'UV', 2, 'Linea de produccion', 200),
  ('00000000-0000-0000-0000-000000005301', 'EC', 4, 'Perimetro',          20),
  ('00000000-0000-0000-0000-000000005301', 'TP', 2, 'Cafeteria',          320),
  ('00000000-0000-0000-0000-000000005401', 'EC', 4, 'Muelle',             20),
  ('00000000-0000-0000-0000-000000005401', 'TP', 2, 'Panaderia',          320),
  ('00000000-0000-0000-0000-000000005501', 'EC', 6, 'Perimetro humedo',   20)
) AS t(site_id, type, total, zone, y)
CROSS JOIN LATERAL generate_series(1, t.total) AS n;
--rollback DELETE FROM customers.station WHERE site_id <> '00000000-0000-0000-0000-000000005101';
