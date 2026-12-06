-- Lab: Classify text and images with AI_CLASSIFY
-- Run setup.sql and upload the images first. Follow lab_instructions.md for the explanation of each step.

-- Set your context (use the same values as setup.sql) -------------------------
SET lab_database = 'HOL_AI_FUNCTIONS';
SET lab_schema = 'AI_CLASSIFY';
-- To use a warehouse other than your default, uncomment the next line and assign
-- the warehouse here, or set the warehouse manually before you run this script.
-- SET lab_warehouse = 'MY_WAREHOUSE';

-- USE WAREHOUSE IDENTIFIER($lab_warehouse);   -- uncomment together with lab_warehouse above

SET lab_fqn = $lab_database || '.' || $lab_schema;

USE SCHEMA IDENTIFIER($lab_fqn);


-- =============================================================================
-- EXERCISE 1: CLASSIFY TEXT
-- =============================================================================

-- STEP 1: Look at the page snippets -------------------------------------------
SELECT * FROM page_snippets ORDER BY page_id;


-- STEP 2: Classify each page into one category --------------------------------
SELECT
    page_id,
    page_text,
    expected_category,
    AI_CLASSIFY(
        page_text,
        ['travel', 'food and drink', 'automotive', 'personal finance', 'sports']
    ):labels[0]::STRING AS predicted_category,
    expected_category = predicted_category AS is_match
FROM page_snippets
ORDER BY page_id;


-- STEP 3: Allow more than one category per page -------------------------------
-- A task description and label descriptions give the model more context.
SELECT
    page_id,
    page_text,
    AI_CLASSIFY(
        page_text,
        [
            {'label': 'travel',           'description': 'destinations, trips, and places to visit'},
            {'label': 'food and drink',   'description': 'cooking, recipes, restaurants, and things to eat or drink'},
            {'label': 'automotive',       'description': 'cars, trucks, and driving'},
            {'label': 'personal finance', 'description': 'saving, spending, budgets, loans, and costs'},
            {'label': 'sports',           'description': 'games, teams, athletes, and training'}
        ],
        {
            'task_description': 'Identify every ad interest category that this web page is relevant to, for contextual ad targeting.',
            'output_mode': 'multi'
        }
    ):labels AS categories
FROM page_snippets
ORDER BY page_id;


-- =============================================================================
-- EXERCISE 2: CLASSIFY IMAGES
-- =============================================================================

-- STEP 4: List the images and their expected labels ---------------------------
-- Refresh the directory table so it includes the files you uploaded.
ALTER STAGE media.files REFRESH;

CREATE OR REPLACE TABLE image_files AS
SELECT
    relative_path,
    CASE
        WHEN relative_path ILIKE '%GreatDane%' THEN 'big dog'
        WHEN relative_path ILIKE '%Dachshund%' THEN 'small dog'
        WHEN relative_path ILIKE '%Goldfish%'  THEN 'fish'
        WHEN relative_path ILIKE '%Flower%'    THEN 'flower'
    END AS expected_label
FROM DIRECTORY(@media.files)
WHERE relative_path ILIKE 'images/%';

SELECT * FROM image_files ORDER BY expected_label, relative_path;


-- STEP 5: Classify each image -------------------------------------------------
CREATE OR REPLACE TABLE image_classifications AS
SELECT
    relative_path,
    expected_label,
    AI_CLASSIFY(
        TO_FILE('@media.files', relative_path),
        ['big dog', 'small dog', 'fish', 'flower']
    ):labels[0]::STRING AS predicted_label
FROM image_files;

SELECT
    relative_path,
    expected_label,
    predicted_label,
    expected_label = predicted_label AS is_match
FROM image_classifications
ORDER BY expected_label, relative_path;


-- STEP 6: Summarize the image results -----------------------------------------
SELECT
    expected_label,
    COUNT(*)                                          AS images,
    COUNT_IF(expected_label = predicted_label)        AS correct
FROM image_classifications
GROUP BY expected_label
ORDER BY expected_label;
