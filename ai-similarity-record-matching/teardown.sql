-- Lab teardown. Use the same variable values as setup.sql.

SET lab_database = 'HOL_AI_SIMILARITY';
SET lab_schema = 'RECORD_MATCHING';
SET delete_lab_database = FALSE;          -- Change to TRUE only if you want to delete the lab database

SET lab_fqn = $lab_database || '.' || $lab_schema;

EXECUTE IMMEDIATE $$
BEGIN
  IF ($delete_lab_database) THEN
    EXECUTE IMMEDIATE 'DROP DATABASE IF EXISTS ' || $lab_database;
  ELSE
    EXECUTE IMMEDIATE 'DROP TABLE IF EXISTS ' || $lab_fqn || '.lab_match_results';
    EXECUTE IMMEDIATE 'DROP TABLE IF EXISTS ' || $lab_fqn || '.lab_pass2_ai_candidates';
    EXECUTE IMMEDIATE 'DROP TABLE IF EXISTS ' || $lab_fqn || '.lab_pass1_email_matches';
    EXECUTE IMMEDIATE 'DROP TABLE IF EXISTS ' || $lab_fqn || '.lab_third_party_profiles';
    EXECUTE IMMEDIATE 'DROP TABLE IF EXISTS ' || $lab_fqn || '.lab_first_party_records';
  END IF;
END;
$$;
