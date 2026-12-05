# Snowflake AI Functions Hands-On Labs

A lab series that covers the Snowflake AI functions one at a time. Each lab focuses on a single function, takes about 15 minutes, and runs in your own Snowflake account with synthetic data that the lab generates for you. Labs that work with images, audio, or video use files from the repository's `media/` folder, which you upload to a stage during setup. Every lab is self-contained, so you can run them in any order.

## The lab series

Each lab teaches one AI function through a short, realistic exercise. The function list comes from the [Cortex AI Functions](https://docs.snowflake.com/en/user-guide/snowflake-cortex/aisql) documentation.

| Function | What it does | Lab | Status |
| --- | --- | --- | --- |
| [`AI_SIMILARITY`](https://docs.snowflake.com/en/sql-reference/functions/ai_similarity) | Calculates the embedding similarity between two inputs | [`ai-similarity-record-matching`](ai-similarity-record-matching/lab_instructions.md) | Available |
| [`AI_COMPLETE`](https://docs.snowflake.com/en/sql-reference/functions/ai_complete) | Generates a completion for a text string or image using a selected LLM | [`ai-complete`](ai-complete/lab_instructions.md) | Available |
| [`AI_CLASSIFY`](https://docs.snowflake.com/en/sql-reference/functions/ai_classify) | Classifies text or images into user-defined categories | [`ai-classify`](ai-classify/lab_instructions.md) | Available |
| [`AI_FILTER`](https://docs.snowflake.com/en/sql-reference/functions/ai_filter) | Returns True or False for a text or image input, so you can filter in `SELECT`, `WHERE`, or `JOIN ... ON` | | Planned |
| [`AI_AGG`](https://docs.snowflake.com/en/sql-reference/functions/ai_agg) | Aggregates a text column and returns insights across rows from a prompt | | Planned |
| [`AI_EMBED`](https://docs.snowflake.com/en/sql-reference/functions/ai_embed) | Generates an embedding vector for text or an image | | Planned |
| [`AI_MULTI_EMBED`](https://docs.snowflake.com/en/sql-reference/functions/ai_multi_embed) | Creates multimodal embeddings from text, images, audio, or video | | Planned |
| [`AI_EXTRACT`](https://docs.snowflake.com/en/sql-reference/functions/ai_extract) | Extracts information from text, images, and documents | | Planned |
| [`AI_SENTIMENT`](https://docs.snowflake.com/en/sql-reference/functions/ai_sentiment) | Extracts sentiment from text | | Planned |
| [`AI_SUMMARIZE`](https://docs.snowflake.com/en/sql-reference/functions/ai_summarize) | Summarizes text, images, and documents | | Planned |
| [`AI_SUMMARIZE_AGG`](https://docs.snowflake.com/en/sql-reference/functions/ai_summarize_agg) | Aggregates a text column and returns a summary across rows | | Planned |
| [`AI_TRANSCRIBE`](https://docs.snowflake.com/en/sql-reference/functions/ai_transcribe) | Transcribes audio and video files in a stage | | Planned |
| [`AI_PARSE_DOCUMENT`](https://docs.snowflake.com/en/sql-reference/functions/ai_parse_document) | Extracts text, with or without layout, from documents in a stage | | Planned |
| [`AI_REDACT`](https://docs.snowflake.com/en/sql-reference/functions/ai_redact) | Redacts personally identifiable information (PII) from text | | Planned |
| [`AI_TRANSLATE`](https://docs.snowflake.com/en/sql-reference/functions/ai_translate) | Translates text between supported languages | | Planned |

The documentation also lists helper functions: `TO_FILE`, `AI_COUNT_TOKENS`, and `PROMPT`. They support the functions above, so the labs use them where needed instead of giving each one its own lab.

The documentation notes that some individual functions are Preview features and that availability varies by region. Check the status of a function before you use it in production.

## How a lab works

Each lab is one folder with four files:

| File | Purpose |
| --- | --- |
| `lab_instructions.md` | Start here. Explains the lab, the concepts it covers, the privileges you need, and each step |
| `setup.sql` | Creates the database, schema, and synthetic source data |
| `lab.sql` | The queries you run, in numbered steps that match the instructions |
| `teardown.sql` | Removes everything the lab created |

To run a lab:

1. Open the lab's `lab_instructions.md` and read "About this lab".
2. Follow "Set the context" to choose your database, schema, and warehouse.
3. Run `setup.sql`.
4. Run `lab.sql` step by step as the instructions describe.
5. Run `teardown.sql` when you finish.

Each lab is designed to take about 15 minutes.

## Repository layout

```
HOLs/
├── README.md              # This file: the series and the standards shared by all labs
├── media/                  # Shared media used across labs
│   ├── images/             # Reusable images, grouped by subject
│   ├── audio/              # Reusable audio files
│   ├── video/              # Reusable video files
│   └── PROVENANCE.md       # Source and license information
├── _template/             # Copy this folder to start a new lab
│   ├── setup.sql
│   ├── lab.sql
│   ├── teardown.sql
│   └── lab_instructions.md
└── <lab-name>/
    ├── setup.sql              # Variables, database/schema, synthetic source data
    ├── lab.sql                # The queries the user runs, in numbered steps
    ├── teardown.sql           # Removes everything the lab created
    └── lab_instructions.md    # Instructions for the user, matching the steps in lab.sql
```

Lab folder names use lowercase kebab-case and start with the function name, for example `ai-similarity-record-matching`.

All media for the labs lives in the root `media/` folder: images in `media/images/`, audio in `media/audio/`, and video in `media/video/`. Lab folders do not contain media files. Record the source, author, and license for every media file in `media/PROVENANCE.md`.

## Non-production use only

> **Run these labs only in a non-production environment**, such as a trial, sandbox, or development account. Labs create and drop objects and are not designed or reviewed for production use.

## Prerequisites

- A Snowflake account for non-production use, in a region where Cortex AI Functions are available. See the [regional availability](https://docs.snowflake.com/en/user-guide/snowflake-cortex/aisql-regional-availability) page.
- A role with the privileges listed in the lab's `lab_instructions.md` (see below).
- A warehouse you can use. Labs use your default warehouse unless you assign one, and `X-SMALL` compute is enough unless noted.
- Snowsight, or a SQL client such as SnowSQL or the Snowflake CLI.

## Required privileges

Labs must not require elevated administrative roles. Do not use `ACCOUNTADMIN`, `SECURITYADMIN`, or `ORGADMIN` to run any lab. Each lab's `lab_instructions.md` lists the exact privileges it needs, for example:

| Option | Privileges required |
| --- | --- |
| Create a database for the lab | `CREATE DATABASE` on the account (the role then owns the database and can create schemas and objects in it) |
| Use an existing schema | `USAGE` on the database and schema, plus `CREATE TABLE` (and any other object types the lab creates) on the schema |
| Warehouse | `USAGE` on a warehouse |
| Call AI functions | The privileges that the [Cortex AI Functions documentation](https://docs.snowflake.com/en/user-guide/snowflake-cortex/aisql-privileges-and-access) requires: the `USE AI FUNCTIONS` account-level privilege and one of the `SNOWFLAKE.CORTEX_USER` or `SNOWFLAKE.AI_FUNCTIONS_USER` database roles |

An administrator must grant the AI function privileges beforehand, because granting them requires a higher privilege than the labs use. If a lab cannot be built without a privilege beyond what these options cover, the `lab_instructions.md` must state which privilege and why, and an administrator should grant it to a non-admin role beforehand. Labs never use `USE ROLE` to switch to an admin role. Run them with a role you already hold.

## Lab standards

Every lab follows these rules:

1. **Self-contained.** No external files or data sets. All data is generated in SQL.
2. **Configurable location.** The target database and schema are set by variables at the top of `setup.sql`.
3. **Safe cleanup.** `teardown.sql` removes only what the lab created. It never drops a database by default, and never drops a database or schema that existed before the lab unless `delete_lab_database` is explicitly set to `TRUE`.
4. **Re-runnable.** `setup.sql` can be run more than once without errors.
5. **No secrets.** Labs never contain credentials, tokens, or account-specific identifiers. Use placeholders.
6. **Customer-ready.** Each `lab_instructions.md` states what you will learn, prerequisites, estimated time, steps, and cleanup.
7. **Non-production warning.** Each `lab_instructions.md` opens with the non-production notice.
8. **Least privilege.** Each lab lists its required privileges. No lab requires `ACCOUNTADMIN`, `SECURITYADMIN`, or `ORGADMIN`, and no script switches roles.
9. **Matching steps.** The numbered steps in `lab_instructions.md` match the numbered steps in `lab.sql`.
10. **Explains the lab.** Each `lab_instructions.md` has an "About this lab" section that explains the problem and what the lab builds, and a table of the concepts it covers with the step where each appears.
11. **Generic.** Labs use invented, generic names and scenarios. They do not name customers or partners.
12. **Context first.** `lab_instructions.md` starts its instructions with a "Set the context" section that lists the default variables and how to use an existing database and schema.
13. **One function, 15 minutes.** Each lab focuses on one AI function and is sized for about 15 minutes. A lab may use other functions or helper functions where they support the main one.
14. **Setup is not the lab.** `setup.sql` creates only the database, schema, and source data. The AI function work happens in `lab.sql`.

## Standard variables

Each lab's `setup.sql` begins with the same variable block. The defaults use names that make sense for the lab, for example `HOL_AI_SIMILARITY` and `RECORD_MATCHING`:

```sql
-- Where the lab objects will live
SET lab_database = 'HOL_<LAB_NAME>';     -- database to create, or an existing database
SET lab_schema   = '<LAB_SCHEMA>';       -- schema to create, or an existing schema
-- To use a warehouse other than your default, uncomment the next line and assign
-- the warehouse here, or set the warehouse manually before you run this script.
-- SET lab_warehouse = 'MY_WAREHOUSE';

-- TRUE  = create the database and schema for this lab
-- FALSE = use an existing schema
SET create_lab_database = TRUE;
```

`lab.sql` repeats `lab_database` and `lab_schema` in its first step, with the same commented-out `lab_warehouse` line, and `teardown.sql` repeats `lab_database`, `lab_schema`, and a safe-by-default `delete_lab_database` flag. The values must match across the files.

### Default: create a database and schema just for the lab

With `create_lab_database = TRUE`, setup creates the database and schema. Teardown drops only the lab objects by default. Set `delete_lab_database = TRUE` in `teardown.sql` only when you explicitly want to delete the lab database.

### Option: use an existing database and schema

Set `create_lab_database = FALSE` in `setup.sql`, and point `lab_database` and `lab_schema` at a location that already exists in `setup.sql`, `lab.sql`, and `teardown.sql`. Setup creates the schema if it does not exist, and teardown drops only the objects the lab created. Leave `delete_lab_database = FALSE` in `teardown.sql` unless you explicitly want to delete the database.

Each `lab_instructions.md` starts its instructions with a "Set the context" section that lists the defaults and these changes.

## Standard setup pattern

`setup.sql` in each lab follows this order:

```sql
-- 1. Variables (see above)

-- 2. Context
-- USE WAREHOUSE IDENTIFIER($lab_warehouse);   -- uncomment together with lab_warehouse

-- 3. Database and schema
SET lab_fqn = $lab_database || '.' || $lab_schema;

EXECUTE IMMEDIATE $$
BEGIN
  IF ($create_lab_database) THEN
    EXECUTE IMMEDIATE 'CREATE DATABASE IF NOT EXISTS ' || $lab_database;
  END IF;
  EXECUTE IMMEDIATE 'CREATE SCHEMA IF NOT EXISTS ' || $lab_fqn;
END;
$$;

USE SCHEMA IDENTIFIER($lab_fqn);

-- 4. Synthetic source data (see below)
```

## Generating data

Labs generate synthetic data with SQL, so text data needs no files. Use `GENERATOR`, `SEQ4()`, and `UNIFORM()` with a fixed seed so results are repeatable. Use a different seed for each column, otherwise columns will be correlated. Small hand-written `INSERT` statements are also fine when the lab depends on specific example records. Labs that need images, audio, or video use files from `media/`; `setup.sql` creates the stage, and the lab instructions explain how to upload the files.

```sql
CREATE OR REPLACE TABLE lab_orders AS
SELECT
    SEQ4()                                              AS order_id,
    UNIFORM(1, 1000, RANDOM(101))                       AS customer_id,
    DATEADD(day, -UNIFORM(0, 364, RANDOM(102)), CURRENT_DATE()) AS order_date,
    ROUND(UNIFORM(5, 500, RANDOM(103)) + UNIFORM(0, 99, RANDOM(104)) / 100, 2) AS amount
FROM TABLE(GENERATOR(ROWCOUNT => 100000));
```

Guidelines:

- Keep data small enough to run on an `X-SMALL` warehouse in under a minute.
- Prefix lab tables with `lab_` or use a clear domain name so they are easy to identify.
- Do not use real customer or personal data.

## Teardown

`teardown.sql` uses the same database and schema variables plus a safe-by-default `delete_lab_database` flag:

- If `delete_lab_database = TRUE`, it drops the database.
- If `delete_lab_database = FALSE`, it drops only the objects the lab created in the schema.

Run it when you finish the lab to avoid ongoing storage and compute cost.

## Creating a new lab

1. Copy `_template/` to a new folder named for the function and the exercise, for example `ai-classify-ticket-routing`.
2. Edit the variable block in `setup.sql`.
3. Add synthetic source data and the objects needed before the lab to `setup.sql`.
4. Write the numbered steps and queries that users run in `lab.sql`.
5. Write the matching instructions in `lab_instructions.md`, with the same step numbers as `lab.sql`.
6. Add matching cleanup to `teardown.sql`.
7. Run `setup.sql`, `lab.sql`, and `teardown.sql` end to end on a clean account, and run every query in `lab_instructions.md`, before sharing.
8. Update the status in the series table at the top of this file.
