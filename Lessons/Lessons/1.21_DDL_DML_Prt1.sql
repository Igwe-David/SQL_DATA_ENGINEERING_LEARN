--.read "1.21_DDL_DML_Prt1.sql"

-- Local DuckDB doesn't support CREATE DATABASE / DROP DATABASE (that's MotherDuck-only).
-- ATTACH/DETACH is the local equivalent of creating/removing a database file.

DETACH DATABASE IF EXISTS jobs_mart;

ATTACH 'jobs_mart.duckdb' AS jobs_mart;

SHOW DATABASES;

SELECT *
FROM information_schema.schemata;

USE jobs_mart;

CREATE SCHEMA IF NOT EXISTS staging;

--DROP SCHEMA staging;

CREATE TABLE IF NOT EXISTS jobs_mart.staging.preferred_roles (
    role_id INTEGER PRIMARY KEY,
    role_name VARCHAR
);

SELECT *
FROM information_schema.tables
WHERE table_catalog = 'jobs_mart';

SELECT table_schema, table_name
FROM information_schema.tables
WHERE table_name = 'preferred_roles';

DROP TABLE IF EXISTS jobs_mart.staging.preferred_roles;

CREATE TABLE IF NOT EXISTS jobs_mart.staging.preferred_roles (
    role_id INTEGER PRIMARY KEY,
    role_name VARCHAR
);

INSERT INTO staging.preferred_roles (role_id, role_name)
VALUES
    (1, 'Data Engineer'),
    (2, 'Senior Data Engineer'),
    (3, 'Software Data Engineer');

SELECT *
FROM staging.preferred_roles;

ALTER TABLE staging.preferred_roles
ADD COLUMN preferred_role BOOLEAN;

UPDATE staging.preferred_roles
SET preferred_role =  TRUE
WHERE role_id = 1 OR role_id = 2;

UPDATE staging.preferred_roles
SET preferred_role =  FALSE
WHERE role_id = 3;

ALTER TABLE staging.preferred_roles
RENAME TO priority_roles;

SELECT *
FROM staging.priority_roles;

ALTER TABLE staging.priority_roles
RENAME COLUMN preferred_role TO priority_lvl;

ALTER TABLE staging.priority_roles
ALTER COLUMN priority_lvl TYPE INTEGER;

UPDATE staging.priority_roles
SET priority_lvl =  3
WHERE role_id = 3;

SELECT *
FROM staging.priority_roles;