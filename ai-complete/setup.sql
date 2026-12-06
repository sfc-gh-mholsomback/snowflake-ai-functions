-- Lab setup. Edit the variables, then run the whole script.

-- 1. Variables
SET lab_database = 'HOL_AI_FUNCTIONS';   -- shared database for all labs, or an existing database
SET lab_schema = 'AI_COMPLETE';          -- this lab's schema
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

-- 4. Exercise 1 data: watersports for the text exercise
CREATE OR REPLACE TABLE watersports (
    sport_name VARCHAR
);

INSERT INTO watersports VALUES
    ('Jet skiing'),
    ('Kiteboarding'),
    ('Sailing'),
    ('Surfing'),
    ('Windsurfing');

-- 5. Exercise 2 data: clip lists for the media exercise.
-- The clips themselves are in the video/ folder of the shared MEDIA.FILES stage.

CREATE OR REPLACE TABLE sport_clips (
    file_name VARCHAR,
    sport_label VARCHAR
);

INSERT INTO sport_clips VALUES
    ('jetski_12271234-sd_640_360_25fps.mp4',        'JET_SKI'),
    ('kiteboarding_16124008-sd_540_960_30fps.mp4',  'KITEBOARDING'),
    ('sailing_14625712_540_960_30fps.mp4',          'SAILING'),
    ('surfing_8494850-sd_960_506_24fps.mp4',        'SURFING'),
    ('windsurfing_12795115-sd_640_360_25fps.mp4',   'WINDSURFING');

CREATE OR REPLACE TABLE mood_clips (
    file_name VARCHAR,
    search_term VARCHAR
);

INSERT INTO mood_clips VALUES
    ('happy_6706805-sd_540_960_25fps.mp4',   'HAPPY'),
    ('happy_7327403-sd_640_360_25fps.mp4',   'HAPPY'),
    ('sad_6381027-sd_540_960_24fps.mp4',     'SAD'),
    ('sad_6670419-sd_540_960_30fps.mp4',     'SAD'),
    ('afraid_8458632-sd_506_960_25fps.mp4',  'AFRAID'),
    ('afraid_8628054-sd_540_960_25fps.mp4',  'AFRAID'),
    ('tired_9063799-sd_960_506_25fps.mp4',   'TIRED');

-- 6. Exercise 3 data: ad complaints for the decision exercise (all text is invented)
CREATE OR REPLACE TABLE ad_complaints (
    complaint_id NUMBER,
    complaint_text VARCHAR
);

INSERT INTO ad_complaints VALUES
    (1, 'We were charged twice for the same campaign flight in March. Please refund the duplicate invoice.'),
    (2, 'Our video ads stopped serving yesterday and impressions dropped to zero. The product launch is this week.'),
    (3, 'Our ad appeared next to a news story about a violent crime. This cannot happen again.'),
    (4, 'The campaign reached people outside our approved regions. We only bought the Pacific Northwest.'),
    (5, 'The banner is showing our old logo instead of the version we approved last week.'),
    (6, 'Could you send the monthly pacing report a day earlier next month?'),
    (7, 'Our sneaker ad ran on a site full of hateful comments. Pull it now.'),
    (8, 'The invoice shows a CPM higher than the rate in our signed agreement.'),
    (9, 'The same people are seeing our ad twenty times a day even though we set a frequency cap.');

-- Setup ends here. Upload the clips to the video/ folder of the MEDIA.FILES stage if they are not there yet, then continue with lab.sql.
