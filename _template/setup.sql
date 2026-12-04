-- Lab setup. Edit the variables, then run the whole script.

-- 1. Variables
SET lab_database = 'MY_DATABASE';     -- database to create, or an existing database
SET lab_schema = 'MY_LAB_SCHEMA';     -- schema to create, or an existing schema
-- To use a warehouse other than your default, uncomment the next line and assign
-- the warehouse here, or set the warehouse manually before you run this script.
-- SET lab_warehouse = 'MY_WAREHOUSE';
SET create_lab_database = TRUE;       -- TRUE = create the database and schema; FALSE = use an existing schema

-- 2. Context
-- USE WAREHOUSE IDENTIFIER($lab_warehouse);   -- uncomment together with lab_warehouse above

-- 3. Database and schema
SET lab_fqn = $lab_database || '.' || $lab_schema;

EXECUTE IMMEDIATE $$
BEGIN
  IF ($create_lab_database) THEN
    EXECUTE IMMEDIATE 'CREATE DATABASE IF NOT EXISTS ' || $lab_database;
  END IF;
  EXECUTE IMMEDIATE 'CREATE SCHEMA IF NOT EXISTS ' || $lab_fqn;
END;
$$;

USE SCHEMA IDENTIFIER($lab_fqn);

-- 4. Synthetic data

-- 5. Lab-specific objects
