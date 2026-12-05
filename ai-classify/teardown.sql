-- Lab teardown. Use the same variable values as setup.sql.

SET lab_database = 'HOL_AI_CLASSIFY';
SET lab_schema = 'AI_CLASSIFY_LAB';
SET delete_lab_database = FALSE;          -- Change to TRUE only if you want to delete the lab database

SET lab_fqn = $lab_database || '.' || $lab_schema;

EXECUTE IMMEDIATE $$
BEGIN
  IF ($delete_lab_database) THEN
    EXECUTE IMMEDIATE 'DROP DATABASE IF EXISTS ' || $lab_database;
  ELSE
    EXECUTE IMMEDIATE 'DROP TABLE IF EXISTS ' || $lab_fqn || '.image_classifications';
    EXECUTE IMMEDIATE 'DROP TABLE IF EXISTS ' || $lab_fqn || '.image_files';
    EXECUTE IMMEDIATE 'DROP TABLE IF EXISTS ' || $lab_fqn || '.page_snippets';
    EXECUTE IMMEDIATE 'DROP STAGE IF EXISTS ' || $lab_fqn || '.images';
  END IF;
END;
$$;
