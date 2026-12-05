-- Lab teardown. Use the same variable values as setup.sql.

SET lab_database = 'HOL_AI_COMPLETE';
SET lab_schema = 'AI_COMPLETE_LAB';
SET delete_lab_database = FALSE;          -- Change to TRUE only if you want to delete the lab database

SET lab_fqn = $lab_database || '.' || $lab_schema;

EXECUTE IMMEDIATE $$
BEGIN
  IF ($delete_lab_database) THEN
    EXECUTE IMMEDIATE 'DROP DATABASE IF EXISTS ' || $lab_database;
  ELSE
    EXECUTE IMMEDIATE 'DROP TABLE IF EXISTS ' || $lab_fqn || '.complaint_assessments';
    EXECUTE IMMEDIATE 'DROP TABLE IF EXISTS ' || $lab_fqn || '.mood_predictions';
    EXECUTE IMMEDIATE 'DROP TABLE IF EXISTS ' || $lab_fqn || '.sport_predictions';
    EXECUTE IMMEDIATE 'DROP TABLE IF EXISTS ' || $lab_fqn || '.ad_complaints';
    EXECUTE IMMEDIATE 'DROP TABLE IF EXISTS ' || $lab_fqn || '.mood_clips';
    EXECUTE IMMEDIATE 'DROP TABLE IF EXISTS ' || $lab_fqn || '.sport_clips';
    EXECUTE IMMEDIATE 'DROP TABLE IF EXISTS ' || $lab_fqn || '.watersports';
    EXECUTE IMMEDIATE 'DROP STAGE IF EXISTS ' || $lab_fqn || '.clips';
  END IF;
END;
$$;
