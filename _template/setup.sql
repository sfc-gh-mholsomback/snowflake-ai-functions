-- Lab setup. Edit the variables, then run the whole script.

-- 1. Variables
SET lab_database = 'HOL_AI_FUNCTIONS';   -- shared database for all labs, or an existing database
SET lab_schema = 'MY_LAB_SCHEMA';        -- this lab's schema, named for the function, for example AI_CLASSIFY
-- To use a warehouse other than your default, uncomment the next line and assign
-- the warehouse here, or set the warehouse manually before you run this script.
-- SET lab_warehouse = 'MY_WAREHOUSE';
SET create_lab_database = TRUE;          -- TRUE = create the database if it does not exist; FALSE = use an existing database

-- 2. Context
-- USE WAREHOUSE IDENTIFIER($lab_warehouse);   -- uncomment together with lab_warehouse above

-- 3. Database, schema, and shared media
SET lab_fqn = $lab_database || '.' || $lab_schema;

EXECUTE IMMEDIATE $$
BEGIN
  IF ($create_lab_database) THEN
    EXECUTE IMMEDIATE 'CREATE DATABASE IF NOT EXISTS ' || $lab_database;
  END IF;
  EXECUTE IMMEDIATE 'CREATE SCHEMA IF NOT EXISTS ' || $lab_fqn;

  -- Only for labs that use images, audio, or video. All labs share one MEDIA schema
  -- and one FILES stage, so the files are uploaded once. AI functions read files from
  -- a stage with server-side encryption, and the directory table lists the files.
  -- EXECUTE IMMEDIATE 'CREATE SCHEMA IF NOT EXISTS ' || $lab_database || '.MEDIA';
  -- EXECUTE IMMEDIATE 'CREATE STAGE IF NOT EXISTS ' || $lab_database || '.MEDIA.FILES '
  --   || 'DIRECTORY = (ENABLE = TRUE) ENCRYPTION = (TYPE = ''SNOWFLAKE_SSE'')';
END;
$$;

USE SCHEMA IDENTIFIER($lab_fqn);

-- 4. Synthetic data

-- 5. Lab-specific objects
