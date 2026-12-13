--liquibase formatted sql

--changeset fumiga:customers-004-contract-without-fee
-- Dueño 2026-12-13: el contrato no lleva cuota; el administrador pone el valor en cada orden. Los contratos viejos conservan la suya.
ALTER TABLE customers.contract ALTER COLUMN monthly_fee_cop DROP NOT NULL;
--rollback UPDATE customers.contract SET monthly_fee_cop = 1 WHERE monthly_fee_cop IS NULL; ALTER TABLE customers.contract ALTER COLUMN monthly_fee_cop SET NOT NULL;
