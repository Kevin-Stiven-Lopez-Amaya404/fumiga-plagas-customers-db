--liquibase formatted sql

--changeset fumiga:customers-001-schema
CREATE SCHEMA IF NOT EXISTS customers;

CREATE TABLE customers.customer (
    id          UUID PRIMARY KEY,
    nit         VARCHAR(13)  NOT NULL UNIQUE CHECK (nit ~ '^\d{3}\.\d{3}\.\d{3}-\d$'),   -- RN-CUS-01
    legal_name  VARCHAR(200) NOT NULL,
    city        VARCHAR(100),
    sector      VARCHAR(100),
    status      VARCHAR(20)  NOT NULL DEFAULT 'active' CHECK (status IN ('active', 'inactive')),
    created_at  TIMESTAMPTZ  NOT NULL DEFAULT now(),
    updated_at  TIMESTAMPTZ  NOT NULL DEFAULT now()
);

CREATE TABLE customers.site (
    id             UUID PRIMARY KEY,
    customer_id    UUID NOT NULL REFERENCES customers.customer (id),
    name           VARCHAR(150) NOT NULL,
    address        VARCHAR(250) NOT NULL,
    city           VARCHAR(100),
    property_type  VARCHAR(100),
    created_at     TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX site_customer_idx ON customers.site (customer_id);

CREATE TABLE customers.contact (
    id          UUID PRIMARY KEY,
    customer_id UUID NOT NULL REFERENCES customers.customer (id),
    full_name   VARCHAR(150) NOT NULL,
    role        VARCHAR(100),
    email       VARCHAR(254) NOT NULL,
    phone       VARCHAR(30),
    is_primary  BOOLEAN NOT NULL DEFAULT false
);

CREATE TABLE customers.plan (
    id                         UUID PRIMARY KEY,
    code                       VARCHAR(40) NOT NULL UNIQUE,
    name                       VARCHAR(100) NOT NULL,
    frequency                  VARCHAR(20) NOT NULL CHECK (frequency IN ('weekly', 'biweekly', 'monthly')),
    certificate_validity_days  INT NOT NULL CHECK (certificate_validity_days > 0),
    base_fee_cop               BIGINT NOT NULL CHECK (base_fee_cop >= 0)   -- referencia por sede; la cuota real va en el contrato
);

CREATE TABLE customers.contract (
    id               UUID PRIMARY KEY,
    customer_id      UUID NOT NULL REFERENCES customers.customer (id),
    plan_id          UUID NOT NULL REFERENCES customers.plan (id),
    monthly_fee_cop  BIGINT NOT NULL CHECK (monthly_fee_cop > 0),
    starts_on        DATE NOT NULL,
    ends_on          DATE NOT NULL CHECK (ends_on > starts_on),
    pdf_object_key   VARCHAR(300),
    status           VARCHAR(20) NOT NULL DEFAULT 'active' CHECK (status IN ('active', 'ended'))
);
-- RN-CUS-04: un solo contrato activo por cliente
CREATE UNIQUE INDEX contract_one_active_idx ON customers.contract (customer_id) WHERE status = 'active';

CREATE TABLE customers.station (
    id               UUID PRIMARY KEY,
    site_id          UUID NOT NULL REFERENCES customers.site (id),
    type             VARCHAR(2) NOT NULL CHECK (type IN ('EC', 'UV', 'TP')),
    code             VARCHAR(10) NOT NULL CHECK (code ~ '^(EC|UV|TP)-\d{2,}$'),
    zone             VARCHAR(100),
    location_detail  VARCHAR(250),
    qr_code          VARCHAR(40) NOT NULL UNIQUE,                              -- RN-CUS-02 (global)
    status           VARCHAR(20) NOT NULL DEFAULT 'active' CHECK (status IN ('active', 'damaged', 'missing', 'retired')),
    map_x            INT,
    map_y            INT,
    created_at       TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at       TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT station_code_per_site UNIQUE (site_id, code)                    -- RN-CUS-02 (por sede)
);

CREATE TABLE customers.outbox (
    id            UUID PRIMARY KEY,
    type          VARCHAR(100) NOT NULL,
    version       INT NOT NULL DEFAULT 1,
    payload       JSONB NOT NULL,
    occurred_at   TIMESTAMPTZ NOT NULL DEFAULT now(),
    published_at  TIMESTAMPTZ
);
CREATE INDEX customers_outbox_pending_idx ON customers.outbox (occurred_at) WHERE published_at IS NULL;

-- Catalogo de planes (decision 2026-11-28). Es dato de referencia, no de prueba: corre en todos los ambientes.
INSERT INTO customers.plan (id, code, name, frequency, certificate_validity_days, base_fee_cop) VALUES
  ('00000000-0000-0000-0000-0000000a0001', 'PREMIUM_INDUSTRIAL', 'Premium Industrial', 'biweekly', 180, 1450000),
  ('00000000-0000-0000-0000-0000000a0002', 'COMERCIAL_PLUS',     'Comercial Plus',     'weekly',   90,  2380000),
  ('00000000-0000-0000-0000-0000000a0003', 'GASTRONOMICO',       'Gastronomico',       'biweekly', 90,  1120000),
  ('00000000-0000-0000-0000-0000000a0004', 'INSTITUCIONAL',      'Institucional',      'monthly',  180, 890000),
  ('00000000-0000-0000-0000-0000000a0005', 'AGROINDUSTRIAL',     'Agroindustrial',     'monthly',  180, 1250000);
--rollback DROP SCHEMA customers CASCADE;
