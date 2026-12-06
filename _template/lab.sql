-- Lab: <Feature name>
-- Run setup.sql first. Follow lab_instructions.md for the explanation of each step.

-- STEP 1: Set your context (use the same values as setup.sql) ----------------
SET lab_database = 'HOL_AI_FUNCTIONS';
SET lab_schema = 'MY_LAB_SCHEMA';
-- To use a warehouse other than your default, uncomment the next line and assign
-- the warehouse here, or set the warehouse manually before you run this script.
-- SET lab_warehouse = 'MY_WAREHOUSE';

-- USE WAREHOUSE IDENTIFIER($lab_warehouse);   -- uncomment together with lab_warehouse above

SET lab_fqn = $lab_database || '.' || $lab_schema;

USE SCHEMA IDENTIFIER($lab_fqn);


-- STEP 2: <Title> ------------------------------------------------------------


-- STEP 3: <Title> ------------------------------------------------------------
