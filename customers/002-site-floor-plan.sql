--liquibase formatted sql

--changeset fumiga:customers-002-site-floor-plan
-- RN-CUS-06: plano de la sede (la imagen vive en el almacenamiento de archivos; aqui su tipo y cuando se subio).
ALTER TABLE customers.site ADD COLUMN floor_plan_type VARCHAR(40);
ALTER TABLE customers.site ADD COLUMN floor_plan_updated_at TIMESTAMPTZ;
--rollback ALTER TABLE customers.site DROP COLUMN floor_plan_updated_at; ALTER TABLE customers.site DROP COLUMN floor_plan_type;
