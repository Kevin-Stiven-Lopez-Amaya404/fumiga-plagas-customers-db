--liquibase formatted sql

--changeset fumiga:customers-003-customer-kind-vat
-- Cobro por servicio (dueño, 2026-12-13): clientes que no son fijos, p. ej. una casa que se fumiga una sola vez.
-- kind: empresa (NIT) o persona (cedula, en la misma columna nit). charges_vat: se le suma IVA al cobro de cada servicio.
ALTER TABLE customers.customer ADD COLUMN kind VARCHAR(10) NOT NULL DEFAULT 'company' CHECK (kind IN ('company', 'person'));
ALTER TABLE customers.customer ADD COLUMN charges_vat BOOLEAN NOT NULL DEFAULT true;
ALTER TABLE customers.customer DROP CONSTRAINT customer_nit_check;
ALTER TABLE customers.customer ADD CONSTRAINT customer_document_format CHECK (
    (kind = 'company' AND nit ~ '^\d{3}\.\d{3}\.\d{3}-\d$')   -- RN-CUS-01
    OR (kind = 'person' AND nit ~ '^\d{5,12}$'));
--rollback ALTER TABLE customers.customer DROP CONSTRAINT customer_document_format;
--rollback ALTER TABLE customers.customer ADD CONSTRAINT customer_nit_check CHECK (nit ~ '^\d{3}\.\d{3}\.\d{3}-\d$');
--rollback ALTER TABLE customers.customer DROP COLUMN charges_vat;
--rollback ALTER TABLE customers.customer DROP COLUMN kind;
