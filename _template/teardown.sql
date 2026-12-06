-- Lab teardown. Use the same variable values as setup.sql.

SET lab_database = 'HOL_AI_FUNCTIONS';
SET lab_schema = 'MY_LAB_SCHEMA';
SET delete_lab_schema = FALSE;        -- Change to TRUE to delete this lab's schema
SET delete_lab_database = FALSE;      -- Change to TRUE only to delete the whole database, including every lab and the shared media

SET lab_fqn = $lab_database || '.' || $lab_schema;

-- Default: drop only the objects this lab created. The shared MEDIA schema is kept.
EXECUTE IMMEDIATE $$
BEGIN
  IF ($delete_lab_database) THEN
    EXECUTE IMMEDIATE 'DROP DATABASE IF EXISTS ' || $lab_database;
  ELSEIF ($delete_lab_schema) THEN
    EXECUTE IMMEDIATE 'DROP SCHEMA IF EXISTS ' || $lab_fqn;
  ELSE
    -- One statement per object created by setup.sql or lab.sql, for example:
    -- EXECUTE IMMEDIATE 'DROP TABLE IF EXISTS ' || $lab_fqn || '.lab_orders';
    NULL;
  END IF;
END;
$$;
