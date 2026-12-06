-- Lab: Generate responses from text and media files inputs and get structured decision responses using AI_COMPLETE
-- Run setup.sql and upload the clips first. Follow lab_instructions.md for the explanation of each step.

-- Set your context (use the same values as setup.sql) -------------------------
SET lab_database = 'HOL_AI_FUNCTIONS';
SET lab_schema = 'AI_COMPLETE';
-- To use a warehouse other than your default, uncomment the next line and assign
-- the warehouse here, or set the warehouse manually before you run this script.
-- SET lab_warehouse = 'MY_WAREHOUSE';

-- USE WAREHOUSE IDENTIFIER($lab_warehouse);   -- uncomment together with lab_warehouse above

SET lab_fqn = $lab_database || '.' || $lab_schema;

USE SCHEMA IDENTIFIER($lab_fqn);

-- Confirm the clips are on the shared media stage
LIST @media.files/video/;


-- =============================================================================
-- EXERCISE 1: TEXT INPUT
-- =============================================================================

-- STEP 1: Describe each watersport --------------------------------------------
SELECT
    sport_name,
    AI_COMPLETE(
        'claude-sonnet-4-6',
        'Write a short paragraph that describes the watersport ' || sport_name ||
        ' and explains why people enjoy it. Return only the paragraph.'
    ) AS description
FROM watersports
ORDER BY sport_name;


-- =============================================================================
-- EXERCISE 2: MEDIA FILE INPUT
-- =============================================================================

-- STEP 2: Identify the sport in each clip -------------------------------------
CREATE OR REPLACE TABLE sport_predictions AS
SELECT
    file_name,
    sport_label,
    AI_COMPLETE(
        'twelvelabs-pegasus-1-5',
        'Identify the watersport shown in this video. Answer JET_SKI, KITEBOARDING, SAILING, SURFING, or WINDSURFING only if the video clearly shows that sport. If it shows a different activity, or you are not sure, answer OTHER.',
        TO_FILE('@media.files', 'video/' || file_name),
        {},
        {
            'type': 'json',
            'schema': {
                'type': 'object',
                'properties': {
                    'sport':      {'type': 'string', 'enum': ['JET_SKI', 'KITEBOARDING', 'SAILING', 'SURFING', 'WINDSURFING', 'OTHER']},
                    'reason':     {'type': 'string'}
                },
                'required': ['sport', 'reason']
            }
        }
    ) AS result
FROM sport_clips;

SELECT
    file_name,
    result:sport::STRING       AS predicted_sport,
    result:reason::STRING      AS reason
FROM sport_predictions
ORDER BY file_name;


-- STEP 3: Compare sport predictions with labels -------------------------------
SELECT
    file_name,
    sport_label,
    result:sport::STRING                  AS predicted_sport,
    sport_label = result:sport::STRING    AS is_match
FROM sport_predictions
ORDER BY sport_label;


-- STEP 4: Identify the mood of each clip --------------------------------------
CREATE OR REPLACE TABLE mood_predictions AS
SELECT
    file_name,
    search_term,
    AI_COMPLETE(
        'twelvelabs-pegasus-1-5',
        'What is the overall mood of this video? Give one answer for the whole video. Answer HAPPY, SAD, or AFRAID only if the video clearly shows that mood. If it shows a different mood, or you are not sure, answer OTHER.',
        TO_FILE('@media.files', 'video/' || file_name),
        {},
        {
            'type': 'json',
            'schema': {
                'type': 'object',
                'properties': {
                    'mood':       {'type': 'string', 'enum': ['HAPPY', 'SAD', 'AFRAID', 'OTHER']},
                    'reason':     {'type': 'string'}
                },
                'required': ['mood', 'reason']
            }
        }
    ) AS result
FROM mood_clips;

SELECT
    file_name,
    result:mood::STRING        AS predicted_mood,
    result:reason::STRING      AS reason
FROM mood_predictions
ORDER BY file_name;


-- STEP 5: Compare mood predictions with search terms --------------------------
SELECT
    file_name,
    search_term,
    result:mood::STRING                  AS predicted_mood,
    search_term = result:mood::STRING    AS is_match
FROM mood_predictions
ORDER BY search_term;


-- =============================================================================
-- EXERCISE 3: STRUCTURED DECISIONS
-- =============================================================================

-- STEP 6: Assess each complaint -----------------------------------------------
-- One call answers three typed questions: a choice, a score, and a true-or-false probability.
CREATE OR REPLACE TABLE complaint_assessments AS
SELECT
    complaint_id,
    complaint_text,
    PARSE_JSON(AI_COMPLETE(
        model => 'snowflake-decision',
        prompt => TO_JSON({
            'state': complaint_text,
            'questions': {
                'topic': {
                    'type': 'choice',
                    'instructions': 'What is this ad complaint mainly about?',
                    'criteria': {
                        'billing':   'Charges, invoices, or rates',
                        'delivery':  'Ads not serving, pacing, or frequency',
                        'targeting': 'Ads reaching the wrong audience or region',
                        'creative':  'Wrong or outdated ad content'
                    }
                },
                'urgency': {
                    'type': 'score',
                    'instructions': 'How urgently does this need action?',
                    'criteria': ['Can wait', 'Soon', 'Immediate']
                },
                'brand_safety': {
                    'type': 'noul',
                    'instructions': 'The ad appeared next to unsafe or harmful content'
                }
            }
        })
    )) AS d
FROM ad_complaints;

SELECT
    complaint_id,
    complaint_text,
    d:answers:topic:choice::STRING            AS topic,
    ROUND(d:answers:topic:confidence::FLOAT, 2) AS topic_confidence,
    ROUND(d:answers:urgency:score::FLOAT, 2)    AS urgency_score,
    ROUND(d:answers:brand_safety:noul::FLOAT, 2) AS brand_safety_probability
FROM complaint_assessments
ORDER BY complaint_id;


-- STEP 7: Route each complaint ------------------------------------------------
SELECT
    complaint_id,
    complaint_text,
    CASE
        WHEN d:answers:brand_safety:noul::FLOAT >= 0.7 THEN 'BRAND_SAFETY_ESCALATION'
        WHEN d:answers:topic:confidence::FLOAT < 0.6   THEN 'REVIEW'
        ELSE UPPER(d:answers:topic:choice::STRING) || '_QUEUE'
    END AS route,
    ROUND(d:answers:urgency:score::FLOAT, 2) AS urgency_score
FROM complaint_assessments
ORDER BY route, urgency_score DESC;
