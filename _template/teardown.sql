-- Lab teardown. Use the same variable values as setup.sql.

SET lab_database = 'MY_DATABASE';
SET lab_schema = 'MY_LAB_SCHEMA';
SET delete_lab_database = FALSE;      -- Change to TRUE only if you want to delete the lab database

SET lab_fqn = $lab_database || '.' || $lab_schema;

-- TRUE: drop the whole database. FALSE: drop only the objects this lab created.
EXECUTE IMMEDIATE $$
BEGIN
  IF ($delete_lab_database) THEN
    EXECUTE IMMEDIATE 'DROP DATABASE IF EXISTS ' || $lab_database;
  ELSE
    -- One statement per object created by setup.sql, for example:
    -- EXECUTE IMMEDIATE 'DROP TABLE IF EXISTS ' || $lab_fqn || '.lab_orders';
    NULL;
  END IF;
END;
$$;
