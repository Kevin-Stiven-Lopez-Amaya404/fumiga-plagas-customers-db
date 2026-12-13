--liquibase formatted sql

-- DCL (2026-12-13): el servicio customers se conecta con su propio rol, customers_app, que solo puede leer y escribir datos
-- de su esquema. No crea ni cambia tablas (eso lo hace Liquibase con el usuario dueno) ni ve los otros esquemas.
-- La clave del rol NO va aqui: la pone infra (deploy/db-roles.sh) desde el .env del servidor.

--changeset fumiga:customers-100-app-role splitStatements:false
DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'customers_app') THEN
        CREATE ROLE customers_app NOLOGIN;
    END IF;
    EXECUTE format('GRANT CONNECT ON DATABASE %I TO customers_app', current_database());
END
$$;
--rollback DROP OWNED BY customers_app; DROP ROLE IF EXISTS customers_app;

--changeset fumiga:customers-100-app-grants runOnChange:true
GRANT USAGE ON SCHEMA customers TO customers_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA customers TO customers_app;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA customers TO customers_app;
-- Las tablas y secuencias que Liquibase cree despues en este esquema quedan con los mismos permisos.
ALTER DEFAULT PRIVILEGES IN SCHEMA customers GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO customers_app;
ALTER DEFAULT PRIVILEGES IN SCHEMA customers GRANT USAGE, SELECT, UPDATE ON SEQUENCES TO customers_app;
--rollback REVOKE ALL ON ALL TABLES IN SCHEMA customers FROM customers_app; REVOKE ALL ON ALL SEQUENCES IN SCHEMA customers FROM customers_app; REVOKE USAGE ON SCHEMA customers FROM customers_app;
