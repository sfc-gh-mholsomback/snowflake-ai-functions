-- Lab setup. Edit the variables, then run the whole script.

-- 1. Variables
SET lab_database = 'HOL_AI_FUNCTIONS';   -- shared database for all labs, or an existing database
SET lab_schema = 'AI_SIMILARITY';        -- this lab's schema
-- To use a warehouse other than your default, uncomment the next line and assign
-- the warehouse here, or set the warehouse manually before you run this script.
-- SET lab_warehouse = 'MY_WAREHOUSE';
SET create_lab_database = TRUE;          -- TRUE = create the database if it does not exist; FALSE = use an existing database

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

-- 4. Synthetic data (all names, emails, and companies are invented)
CREATE OR REPLACE TABLE lab_first_party_records (
    first_party_id NUMBER,
    full_name VARCHAR,
    email VARCHAR,
    company VARCHAR,
    city VARCHAR
);

INSERT INTO lab_first_party_records VALUES
    (1, 'Maria Garcia',  'maria.garcia@example.com',         'Blue Harbor Foods',  'Miami'),
    (2, 'Tom Becker',    'tom.becker@example.org',           'Riverside Bank',     'Seattle'),
    (3, 'Lena Kim',      'lkim@orchidlabs.example',          'Orchid Labs',        'Boston'),
    (4, 'Priya Patel',   'priya.patel@summithealth.example', 'Summit Health',      'Chicago'),
    (5, 'Jon Smyth',     'jsmyth@acme.example',              'Acme Inc',           'Austin'),
    (6, 'Derek Shaw',    'dshaw@ironpeak.example',           'Iron Peak Motors',   'Phoenix'),
    (7, 'Sara Lindqvist', 'sara.l@nordic.example',           'Nordic Telecom',     'Minneapolis'),
    (8, 'Omar Haddad',   'ohaddad@cityfresh.example',        'City Fresh Grocers', 'Dallas');

CREATE OR REPLACE TABLE lab_third_party_profiles (
    third_party_id NUMBER,
    full_name VARCHAR,
    email VARCHAR,
    company VARCHAR,
    city VARCHAR
);

INSERT INTO lab_third_party_profiles VALUES
    (101, 'Maria Garcia',   'MARIA.GARCIA@example.com',            'Blue Harbor Foods',   'Miami'),
    (102, 'Thomas Becker',  'thomas.becker@riversidebank.example', 'Riverside Bank NA',   'Seattle'),
    (103, 'Lena Kimm',      'lena.kim@orchidlabs.example',         'Orchid Lab',          'Boston'),
    (104, 'Priya Patil',    'ppatil@summithealthgroup.example',    'Summit Health Group', 'Chicago'),
    (105, 'John Smith',     'jsmith@acme-inc.example',             'ACME Incorporated',   'Austin'),
    (106, 'Mark Olsen',     'molsen@northwind.example',            'Northwind Retail',    'Denver'),
    (107, 'Omar Haddad',    'omar.haddad@cityfresh.example',       'City Fresh Grocers',  'Dallas'),
    (108, 'Nina Rossi',     'nina.rossi@bluewave.example',         'BlueWave Media',      'Portland');

-- Setup ends here. The matching passes are the lab exercise in lab.sql.
