--liquibase formatted sql

--changeset system:rollback-extension-uuid-ossp
DROP EXTENSION IF EXISTS "uuid-ossp";
