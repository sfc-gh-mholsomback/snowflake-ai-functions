-- Lab: Fuzzy first-party record matching with AI_SIMILARITY
-- Run setup.sql first. Follow lab_instructions.md for the explanation of each step.

-- STEP 1: Set your context (use the same values as setup.sql) ----------------
SET lab_database = 'HOL_AI_SIMILARITY';
SET lab_schema = 'RECORD_MATCHING';
-- To use a warehouse other than your default, uncomment the next line and assign
-- the warehouse here, or set the warehouse manually before you run this script.
-- SET lab_warehouse = 'MY_WAREHOUSE';

-- USE WAREHOUSE IDENTIFIER($lab_warehouse);   -- uncomment together with lab_warehouse above

SET lab_fqn = $lab_database || '.' || $lab_schema;

USE SCHEMA IDENTIFIER($lab_fqn);


-- STEP 2: Look at the two source tables --------------------------------------
SELECT * FROM lab_first_party_records ORDER BY first_party_id;
SELECT * FROM lab_third_party_profiles ORDER BY third_party_id;


-- STEP 3: See how AI_SIMILARITY scores a pair --------------------------------
SELECT AI_SIMILARITY(
    'Tom Becker | Riverside Bank | Seattle',
    'Thomas Becker | Riverside Bank NA | Seattle'
) AS similar_pair,
AI_SIMILARITY(
    'Tom Becker | Riverside Bank | Seattle',
    'Mark Olsen | Northwind Retail | Denver'
) AS unrelated_pair;


-- STEP 4: Run pass 1, deterministic match on hashed email ---------------------
CREATE OR REPLACE TABLE lab_pass1_email_matches AS
SELECT
    c.first_party_id,
    d.third_party_id
FROM lab_first_party_records AS c
JOIN lab_third_party_profiles AS d
  ON SHA2(LOWER(TRIM(c.email)), 256) = SHA2(LOWER(TRIM(d.email)), 256);

SELECT * FROM lab_pass1_email_matches ORDER BY first_party_id;


-- STEP 5: Run pass 2, AI_SIMILARITY for remaining records ---------------------
CREATE OR REPLACE TABLE lab_pass2_ai_candidates AS
WITH unmatched_first_party AS (
    SELECT * FROM lab_first_party_records
    WHERE first_party_id NOT IN (SELECT first_party_id FROM lab_pass1_email_matches)
),
unmatched_third_party AS (
    SELECT * FROM lab_third_party_profiles
    WHERE third_party_id NOT IN (SELECT third_party_id FROM lab_pass1_email_matches)
)
SELECT
    c.first_party_id,
    d.third_party_id,
    AI_SIMILARITY(
        c.full_name || ' | ' || c.company || ' | ' || c.city,
        d.full_name || ' | ' || d.company || ' | ' || d.city
    ) AS score
FROM unmatched_first_party AS c
CROSS JOIN unmatched_third_party AS d
QUALIFY ROW_NUMBER() OVER (PARTITION BY c.first_party_id ORDER BY score DESC) = 1;

SELECT * FROM lab_pass2_ai_candidates ORDER BY first_party_id;


-- STEP 6: Build and review the decisions -------------------------------------
CREATE OR REPLACE TABLE lab_match_results AS
WITH all_candidates AS (
    SELECT first_party_id, third_party_id, 'EMAIL_HASH' AS method, 1.0::FLOAT AS score
    FROM lab_pass1_email_matches
    UNION ALL
    SELECT first_party_id, third_party_id, 'AI_SIMILARITY' AS method, score
    FROM lab_pass2_ai_candidates
)
SELECT
    c.first_party_id,
    c.full_name AS first_party_name,
    a.third_party_id,
    d.full_name AS profile_name,
    a.method,
    ROUND(a.score, 3) AS score,
    CASE
        WHEN a.score >= 0.85 THEN 'AUTO_MATCH'
        WHEN a.score >= 0.60 THEN 'REVIEW'
        ELSE 'NO_MATCH'
    END AS decision
FROM lab_first_party_records AS c
LEFT JOIN all_candidates AS a ON a.first_party_id = c.first_party_id
LEFT JOIN lab_third_party_profiles AS d ON d.third_party_id = a.third_party_id
ORDER BY c.first_party_id;

-- Full view: every first-party record and every third-party profile, with matched pairs joined.
-- NO_MATCH candidates are unjoined, so they show null on the first-party side.
WITH pairs AS (
    SELECT
        first_party_id,
        CASE WHEN decision IN ('AUTO_MATCH', 'REVIEW') THEN third_party_id END AS third_party_id,
        method,
        score,
        decision
    FROM lab_match_results
)
SELECT
    c.first_party_id,
    c.full_name AS first_party_name,
    c.email AS first_party_email,
    c.company AS first_party_company,
    c.city AS first_party_city,
    pr.method,
    pr.score,
    pr.decision,
    p.third_party_id,
    p.full_name AS third_party_name,
    p.email AS third_party_email,
    p.company AS third_party_company,
    p.city AS third_party_city
FROM lab_first_party_records AS c
LEFT JOIN pairs AS pr
  ON pr.first_party_id = c.first_party_id
FULL OUTER JOIN lab_third_party_profiles AS p
  ON p.third_party_id = pr.third_party_id
ORDER BY c.first_party_id NULLS LAST, p.third_party_id;


-- STEP 7: Summarize the results ----------------------------------------------
SELECT decision, COUNT(*) AS records
FROM lab_match_results
GROUP BY decision
ORDER BY decision;
