--liquibase formatted sql

-- Datos semilla de DESARROLLO (docs/06-data/data-model.md § Datos semilla). Solo --contexts=dev.
-- UUID fijos: c00N = clientes, 5N0M = sedes. El usuario cliente de iam apunta a c001.

--changeset fumiga:customers-900-seed-dev context:dev
INSERT INTO customers.customer (id, nit, legal_name, city, sector, status) VALUES
  ('00000000-0000-0000-0000-00000000c001', '900.123.456-7', 'Empresa Ejemplo S.A.',         'Bogota',   'Logistica y alimentos', 'active'),
  ('00000000-0000-0000-0000-00000000c002', '900.234.567-1', 'Industrias Alimenticias S.A.', 'Bogota',   'Alimentos y bebidas',   'active'),
  ('00000000-0000-0000-0000-00000000c003', '800.456.789-2', 'Colegio San Martin',           'Medellin', 'Educativo',             'active'),
  ('00000000-0000-0000-0000-00000000c004', '900.876.543-3', 'Supermercados El Amanecer',    'Cali',     'Comercio minorista',    'active'),
  ('00000000-0000-0000-0000-00000000c005', '890.112.334-4', 'Piscicola Botero',             'Neiva',    'Agroindustrial',        'active'),
  ('00000000-0000-0000-0000-00000000c006', '901.345.678-5', 'Restaurante El Saborazo',      'Bogota',   'Gastronomico',          'inactive');

INSERT INTO customers.site (id, customer_id, name, address, city, property_type) VALUES
  ('00000000-0000-0000-0000-000000005101', '00000000-0000-0000-0000-00000000c001', 'Bodega 42',          'Parque Industrial Norte, Bodega 42',     'Bogota',   'Bodega de alto trafico'),
  ('00000000-0000-0000-0000-000000005102', '00000000-0000-0000-0000-00000000c001', 'Sede Norte',         'Autopista Norte Km 19, Bodega 7',        'Bogota',   'Almacen'),
  ('00000000-0000-0000-0000-000000005201', '00000000-0000-0000-0000-00000000c002', 'Planta Principal',   'Av. El Dorado # 68C-61',                 'Bogota',   'Planta de procesamiento'),
  ('00000000-0000-0000-0000-000000005202', '00000000-0000-0000-0000-00000000c002', 'Distribucion Norte', 'Autopista Norte Km 19',                  'Bogota',   'Centro de distribucion'),
  ('00000000-0000-0000-0000-000000005203', '00000000-0000-0000-0000-00000000c002', 'Bodega Sur',         'Zona Franca Sur, Bodega 14',             'Bogota',   'Bodega'),
  ('00000000-0000-0000-0000-000000005301', '00000000-0000-0000-0000-00000000c003', 'Campus Principal',   'Calle 10 # 43-20',                       'Medellin', 'Institucion educativa'),
  ('00000000-0000-0000-0000-000000005302', '00000000-0000-0000-0000-00000000c003', 'Sede Primaria',      'Carrera 70 # 12-05',                     'Medellin', 'Institucion educativa'),
  ('00000000-0000-0000-0000-000000005401', '00000000-0000-0000-0000-00000000c004', 'Sede Centro',        'Calle 13 # 5-40',                        'Cali',     'Supermercado'),
  ('00000000-0000-0000-0000-000000005402', '00000000-0000-0000-0000-00000000c004', 'Sede Norte',         'Avenida 6N # 28-10',                     'Cali',     'Supermercado'),
  ('00000000-0000-0000-0000-000000005403', '00000000-0000-0000-0000-00000000c004', 'Sede Sur',           'Calle 5 # 66-20',                        'Cali',     'Supermercado'),
  ('00000000-0000-0000-0000-000000005404', '00000000-0000-0000-0000-00000000c004', 'Sede Oeste',         'Avenida 4 Oeste # 7-15',                 'Cali',     'Supermercado'),
  ('00000000-0000-0000-0000-000000005405', '00000000-0000-0000-0000-00000000c004', 'Bodega Central',     'Zona Industrial Acopi, Lote 12',         'Yumbo',    'Bodega'),
  ('00000000-0000-0000-0000-000000005501', '00000000-0000-0000-0000-00000000c005', 'Granja Km 14',       'Via Neiva - Palermo Km 14',              'Neiva',    'Granja acuicola'),
  ('00000000-0000-0000-0000-000000005601', '00000000-0000-0000-0000-00000000c006', 'Zona Rosa',          'Calle 82 # 12-30',                       'Bogota',   'Cocina / casino'),
  ('00000000-0000-0000-0000-000000005602', '00000000-0000-0000-0000-00000000c006', 'Usaquen',            'Carrera 6 # 119-24',                     'Bogota',   'Cocina / casino');

INSERT INTO customers.contact (id, customer_id, full_name, role, email, phone, is_primary) VALUES
  (gen_random_uuid(), '00000000-0000-0000-0000-00000000c001', 'Carlos Mendoza',   'Jefe de Mantenimiento',     'carlos.mendoza@empresaejemplo.co',       '+57 300 111 2233', true),
  (gen_random_uuid(), '00000000-0000-0000-0000-00000000c002', 'Laura Gomez',      'Jefe de Calidad',           'laura.gomez@industriasalimenticias.co',  '+57 601 482 9100', true),
  (gen_random_uuid(), '00000000-0000-0000-0000-00000000c003', 'Andres Restrepo',  'Administracion General',    'a.restrepo@sanmartin.edu.co',            '+57 604 321 4455', true),
  (gen_random_uuid(), '00000000-0000-0000-0000-00000000c004', 'Hernando Pardo',   'Coordinador Mantenimiento', 'h.pardo@elamanecer.co',                  '+57 602 555 1020', true),
  (gen_random_uuid(), '00000000-0000-0000-0000-00000000c005', 'Patricia Botero',  'Representante Legal',       'pbotero@piscicolabotero.co',             '+57 608 870 3344', true),
  (gen_random_uuid(), '00000000-0000-0000-0000-00000000c006', 'Jorge Saavedra',   'Administrador',             'jsaavedra@elsaborazo.co',                '+57 601 612 7788', true);

INSERT INTO customers.contract (id, customer_id, plan_id, monthly_fee_cop, starts_on, ends_on, status) VALUES
  (gen_random_uuid(), '00000000-0000-0000-0000-00000000c001', '00000000-0000-0000-0000-0000000a0001',  6800000, '2026-01-01', '2026-12-31', 'active'),
  (gen_random_uuid(), '00000000-0000-0000-0000-00000000c002', '00000000-0000-0000-0000-0000000a0001', 12400000, '2026-01-01', '2026-12-31', 'active'),
  (gen_random_uuid(), '00000000-0000-0000-0000-00000000c003', '00000000-0000-0000-0000-0000000a0004',  4800000, '2026-02-01', '2027-01-31', 'active'),
  (gen_random_uuid(), '00000000-0000-0000-0000-00000000c004', '00000000-0000-0000-0000-0000000a0002', 14500000, '2026-01-01', '2026-12-31', 'active'),
  (gen_random_uuid(), '00000000-0000-0000-0000-00000000c005', '00000000-0000-0000-0000-0000000a0005',  2500000, '2026-03-01', '2027-02-28', 'active'),
  (gen_random_uuid(), '00000000-0000-0000-0000-00000000c006', '00000000-0000-0000-0000-0000000a0003',  7500000, '2025-06-01', '2026-05-31', 'ended');

-- Bodega 42: 28 estaciones (14 EC perimetro, 6 UV produccion, 8 TP almacen). EC-04 danada (alerta INC-1092).
INSERT INTO customers.station (id, site_id, type, code, zone, location_detail, qr_code, status, map_x, map_y)
SELECT gen_random_uuid(), '00000000-0000-0000-0000-000000005101', t.type, t.type || '-' || lpad(n::text, 2, '0'),
       t.zone, t.zone || ' - punto ' || n, 'FP-' || upper(substr(md5(t.type || n || 'bodega42'), 1, 12)),
       CASE WHEN t.type = 'EC' AND n = 4 THEN 'damaged' ELSE 'active' END,
       t.x0 + n * 40, t.y0
FROM (VALUES ('EC', 14, 'Perimetro exterior', 20, 20),
             ('UV', 6,  'Produccion',         60, 200),
             ('TP', 8,  'Almacen',            40, 320)) AS t(type, total, zone, x0, y0)
CROSS JOIN LATERAL generate_series(1, t.total) AS n;
--rollback DELETE FROM customers.station; DELETE FROM customers.contract; DELETE FROM customers.contact; DELETE FROM customers.site; DELETE FROM customers.customer;
