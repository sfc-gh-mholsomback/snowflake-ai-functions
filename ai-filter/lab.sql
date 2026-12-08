-- Lab: Filter text and images with AI_FILTER
-- Run setup.sql and upload the images first. Follow lab_instructions.md for the explanation of each step.

-- STEP 1: Set your context (use the same values as setup.sql) ----------------
SET lab_database = 'HOL_AI_FUNCTIONS';
SET lab_schema = 'AI_FILTER';
-- To use a warehouse other than your default, uncomment the next line and assign
-- the warehouse here, or set the warehouse manually before you run this script.
-- SET lab_warehouse = 'MY_WAREHOUSE';

-- USE WAREHOUSE IDENTIFIER($lab_warehouse);   -- uncomment together with lab_warehouse above

SET lab_fqn = $lab_database || '.' || $lab_schema;

USE SCHEMA IDENTIFIER($lab_fqn);


-- =============================================================================
-- EXERCISE 1: FILTER TEXT
-- =============================================================================

-- STEP 2: Ask a simple yes-or-no question -------------------------------------
SELECT AI_FILTER('Is Canada in North America?') AS answer;


-- STEP 3: Look at the product reviews -----------------------------------------
SELECT * FROM product_reviews ORDER BY review_id;


-- STEP 4: Find reviewers to contact -------------------------------------------
-- AI_FILTER in the WHERE clause keeps only the rows where the answer is TRUE.
CREATE OR REPLACE TABLE outreach_list AS
SELECT review_id, product, review_text
FROM product_reviews
WHERE AI_FILTER(PROMPT(
    'In the following product review, is the customer''s main complaint about the shipping or the customer service, rather than about the product itself? Review: {0}',
    review_text
));

SELECT * FROM outreach_list ORDER BY review_id;


-- STEP 5: Compare with the expected answers -----------------------------------
SELECT
    review_id,
    review_text,
    expected_outreach,
    AI_FILTER(PROMPT(
        'In the following product review, is the customer''s main complaint about the shipping or the customer service, rather than about the product itself? Review: {0}',
        review_text
    )) AS ai_filter_result,
    expected_outreach = ai_filter_result AS is_match
FROM product_reviews
ORDER BY review_id;


-- =============================================================================
-- EXERCISE 2: FILTER IMAGES
-- =============================================================================

-- STEP 6: Ask whether each image shows a flower -------------------------------
-- Refresh the directory table so it includes the files you uploaded.
ALTER STAGE media.files REFRESH;

SELECT
    relative_path,
    relative_path ILIKE 'images/flowers/%' AS is_flower_folder,
    AI_FILTER('Is this a picture of a flower?', TO_FILE('@media.files', relative_path)) AS is_flower,
    is_flower_folder = is_flower AS is_match
FROM DIRECTORY(@media.files)
WHERE relative_path ILIKE 'images/%'
ORDER BY relative_path;


-- STEP 7: Keep only the flower images -----------------------------------------
SELECT relative_path
FROM DIRECTORY(@media.files)
WHERE relative_path ILIKE 'images/%'
  AND AI_FILTER('Is this a picture of a flower?', TO_FILE('@media.files', relative_path))
ORDER BY relative_path;


-- STEP 8: Keep only the large animal images -----------------------------------
SELECT relative_path
FROM DIRECTORY(@media.files)
WHERE relative_path ILIKE 'images/%'
  AND AI_FILTER('Is this a picture of a large animal?', TO_FILE('@media.files', relative_path))
ORDER BY relative_path;
