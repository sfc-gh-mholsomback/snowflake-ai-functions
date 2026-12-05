-- Lab setup. Edit the variables, then run the whole script.

-- 1. Variables
SET lab_database = 'HOL_AI_CLASSIFY';    -- database to create, or an existing database
SET lab_schema = 'AI_CLASSIFY_LAB';      -- schema to create, or an existing schema
-- To use a warehouse other than your default, uncomment the next line and assign
-- the warehouse here, or set the warehouse manually before you run this script.
-- SET lab_warehouse = 'MY_WAREHOUSE';
SET create_lab_database = TRUE;          -- TRUE = create the database and schema; FALSE = use an existing schema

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

-- 4. Exercise 1 data: web page snippets for contextual ad targeting (all text is invented)
CREATE OR REPLACE TABLE page_snippets (
    page_id NUMBER,
    page_text VARCHAR,
    expected_category VARCHAR
);

INSERT INTO page_snippets VALUES
    (1,  'The ten best beaches in Portugal, with tips on when to go and where to stay.',                         'travel'),
    (2,  'How to make a weeknight pasta with roasted tomatoes, garlic, and fresh basil in twenty minutes.',     'food and drink'),
    (3,  'We test drove the new electric pickup truck and compared its range with three rivals.',              'automotive'),
    (4,  'Five ways to build an emergency fund, even when you are paying off student loans.',                  'personal finance'),
    (5,  'The home team rallied in the final quarter to win the championship by two points.',                  'sports'),
    (6,  'A food lover''s guide to the night markets of Taipei, from dumplings to bubble tea.',                 'travel'),
    (7,  'Should you lease or buy your next car? We break down the monthly costs and the long-term savings.',  'automotive'),
    (8,  'Marathon training on a budget: the gear that is worth paying for and the gear that is not.',         'sports');

-- 5. Exercise 2 objects: stage for the images
-- AI functions read files from a stage with server-side encryption.
-- The directory table lets you list and query the uploaded files.
CREATE STAGE IF NOT EXISTS images
    DIRECTORY = (ENABLE = TRUE)
    ENCRYPTION = (TYPE = 'SNOWFLAKE_SSE');

-- Setup ends here. Upload the images to the IMAGES stage, then continue with lab.sql.
