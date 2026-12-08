-- Lab setup. Edit the variables, then run the whole script.

-- 1. Variables
SET lab_database = 'HOL_AI_FUNCTIONS';   -- shared database for all labs, or an existing database
SET lab_schema = 'AI_FILTER';            -- this lab's schema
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

  -- All labs share one MEDIA schema and one FILES stage, so the files are uploaded once.
  -- AI functions read files from a stage with server-side encryption, and the
  -- directory table lists the files.
  EXECUTE IMMEDIATE 'CREATE SCHEMA IF NOT EXISTS ' || $lab_database || '.MEDIA';
  EXECUTE IMMEDIATE 'CREATE STAGE IF NOT EXISTS ' || $lab_database || '.MEDIA.FILES '
    || 'DIRECTORY = (ENABLE = TRUE) ENCRYPTION = (TYPE = ''SNOWFLAKE_SSE'')';
END;
$$;

USE SCHEMA IDENTIFIER($lab_fqn);

-- 4. Exercise 1 data: product reviews (all text is invented).
-- expected_outreach is TRUE when the reviewer is unhappier with shipping or
-- customer service than with the product itself.
CREATE OR REPLACE TABLE product_reviews (
    review_id NUMBER,
    product VARCHAR,
    review_text VARCHAR,
    expected_outreach BOOLEAN
);

INSERT INTO product_reviews VALUES
    (1,  'Travel mug',      'Keeps coffee hot all morning. Exactly what I wanted.',                                                      FALSE),
    (2,  'Desk lamp',       'The lamp is great, but it arrived two weeks late and the box was crushed.',                                 TRUE),
    (3,  'Running shoes',   'The soles came apart after a month. Very disappointed in the quality.',                                     FALSE),
    (4,  'Blender',         'I love the blender. Too bad support never answered my three emails about a missing lid.',                   TRUE),
    (5,  'Backpack',        'Solid backpack, lots of pockets, and it shipped fast.',                                                     FALSE),
    (6,  'Headphones',      'Sound is fine. The real problem was the courier, who left the package in the rain.',                        TRUE),
    (7,  'Yoga mat',        'Too thin and it smells like plastic. I would not buy it again.',                                            FALSE),
    (8,  'Coffee grinder',  'Nice grinder. The agent I spoke to about my order was rude and hung up on me.',                             TRUE),
    (9,  'Water bottle',    'It leaks from the lid. Shipping was quick, at least.',                                                      FALSE),
    (10, 'Phone case',      'The case is fine, but I was charged for express shipping and it took ten days. Nobody would refund me.',  TRUE);

-- Setup ends here. Upload the images to the images/ folder of the MEDIA.FILES stage if they are not there yet, then continue with lab.sql.
