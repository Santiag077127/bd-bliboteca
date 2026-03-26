--liquibase formatted sql

--changeset system:crear-extension-uuid-ossp
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
--rollback DROP EXTENSION IF EXISTS "uuid-ossp";

--comment: Extensión para generar UUIDs en PostgreSQL