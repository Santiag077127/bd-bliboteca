
--liquibase formatted sql

--changeset system:rollback-tables
-- Eliminar tablas en orden inverso de dependencias
DROP TABLE IF EXISTS bill.bill_item CASCADE;
DROP TABLE IF EXISTS bill.bill CASCADE;
DROP TABLE IF EXISTS inventory.inventory CASCADE;
DROP TABLE IF EXISTS inventory.product CASCADE;
DROP TABLE IF EXISTS inventory.category CASCADE;
DROP TABLE IF EXISTS security.form CASCADE;
DROP TABLE IF EXISTS security."user" CASCADE;
DROP TABLE IF EXISTS security.role CASCADE;
