-- Lab teardown. Use the same variable values as setup.sql.

SET lab_database = 'HOL_AI_FUNCTIONS';
SET lab_schema = 'AI_COMPLETE';
SET delete_lab_schema = FALSE;            -- Change to TRUE to delete this lab's schema
SET delete_lab_database = FALSE;          -- Change to TRUE only to delete the whole database, including every lab and the shared media

SET lab_fqn = $lab_database || '.' || $lab_schema;

-- Default: drop only this lab's tables. The shared MEDIA schema and its files are kept.
EXECUTE IMMEDIATE $$
BEGIN
  IF ($delete_lab_database) THEN
    EXECUTE IMMEDIATE 'DROP DATABASE IF EXISTS ' || $lab_database;
  ELSEIF ($delete_lab_schema) THEN
    EXECUTE IMMEDIATE 'DROP SCHEMA IF EXISTS ' || $lab_fqn;
  ELSE
    EXECUTE IMMEDIATE 'DROP TABLE IF EXISTS ' || $lab_fqn || '.complaint_assessments';
    EXECUTE IMMEDIATE 'DROP TABLE IF EXISTS ' || $lab_fqn || '.mood_predictions';
    EXECUTE IMMEDIATE 'DROP TABLE IF EXISTS ' || $lab_fqn || '.sport_predictions';
    EXECUTE IMMEDIATE 'DROP TABLE IF EXISTS ' || $lab_fqn || '.ad_complaints';
    EXECUTE IMMEDIATE 'DROP TABLE IF EXISTS ' || $lab_fqn || '.mood_clips';
    EXECUTE IMMEDIATE 'DROP TABLE IF EXISTS ' || $lab_fqn || '.sport_clips';
    EXECUTE IMMEDIATE 'DROP TABLE IF EXISTS ' || $lab_fqn || '.watersports';
  END IF;
END;
$$;
