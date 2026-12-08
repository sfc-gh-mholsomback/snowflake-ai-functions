# Snowflake AI Functions Hands-On Labs

A lab series that covers the Snowflake AI functions one at a time. Each lab focuses on a single function, takes about 15 minutes, and runs in your own Snowflake account with synthetic data that the lab generates for you. All labs share one database, `HOL_AI_FUNCTIONS`, and each lab has its own schema. Labs that work with images, audio, or video read the files from one shared stage, so you upload the files from the repository's `media/` folder only once. Every lab is self-contained, so you can run them in any order.

## The lab series

Each lab teaches one AI function through a short, realistic exercise. The function list comes from the [Cortex AI Functions](https://docs.snowflake.com/en/user-guide/snowflake-cortex/aisql) documentation.

| Function | What it does | Lab | Status |
| --- | --- | --- | --- |
| [`AI_SIMILARITY`](https://docs.snowflake.com/en/sql-reference/functions/ai_similarity) | Calculates the embedding similarity between two inputs | [`ai-similarity-record-matching`](ai-similarity-record-matching/lab_instructions.md) | Available |
| [`AI_COMPLETE`](https://docs.snowflake.com/en/sql-reference/functions/ai_complete) | Generates a completion for a text string or image using a selected LLM | [`ai-complete`](ai-complete/lab_instructions.md) | Available |
| [`AI_CLASSIFY`](https://docs.snowflake.com/en/sql-reference/functions/ai_classify) | Classifies text or images into user-defined categories | [`ai-classify`](ai-classify/lab_instructions.md) | Available |
| [`AI_FILTER`](https://docs.snowflake.com/en/sql-reference/functions/ai_filter) | Returns True or False for a text or image input, so you can filter in `SELECT`, `WHERE`, or `JOIN ... ON` | [`ai-filter`](ai-filter/lab_instructions.md) | Available |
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
| `setup.sql` | Creates the shared database if needed, the lab's schema, and synthetic source data. Media labs also create the shared media stage if needed. |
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
    ├── setup.sql              # Variables, database and schema, synthetic source data
    ├── lab.sql                # The queries the user runs, in numbered steps
    ├── teardown.sql           # Removes everything the lab created
    └── lab_instructions.md    # Instructions for the user, matching the steps in lab.sql
```

Lab folder names use lowercase kebab-case and start with the function name, for example `ai-similarity-record-matching`.

All media for the labs lives in the root `media/` folder: images in `media/images/`, audio in `media/audio/`, and video in `media/video/`. Lab folders do not contain media files. Record the source, author, and license for every media file in `media/PROVENANCE.md`.

## Shared database and media

All labs run in one database, `HOL_AI_FUNCTIONS`:

| Schema | Contents |
| --- | --- |
| One per lab, named for the function, for example `AI_CLASSIFY` | The lab's source data and results |
| `MEDIA` | One stage, `FILES`, with an `images/`, `audio/`, and `video/` folder that mirror the repository's `media/` folder |

Every lab that uses media creates the `MEDIA` schema and the `FILES` stage if they do not exist, so you can run the labs in any order. The stage uses server-side encryption and a directory table, which AI functions need to read files. Upload each media folder once, by the first lab that needs it. Each lab's instructions include a `LIST` check, so you can skip the upload when the files are already there. Labs refer to the stage as `@media.files`, relative to the lab's database.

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
| Create the shared database | `CREATE DATABASE` on the account (the role then owns the database and can create schemas and objects in it) |
| Use an existing database | `USAGE` and `CREATE SCHEMA` on the database, plus `CREATE TABLE` (and any other object types the lab creates) on the lab's schema. Media labs also need `CREATE STAGE` on the `MEDIA` schema if the stage does not exist yet. |
| Warehouse | `USAGE` on a warehouse |
| Call AI functions | The privileges that the [Cortex AI Functions documentation](https://docs.snowflake.com/en/user-guide/snowflake-cortex/aisql-privileges-and-access) requires: the `USE AI FUNCTIONS` account-level privilege and one of the `SNOWFLAKE.CORTEX_USER` or `SNOWFLAKE.AI_FUNCTIONS_USER` database roles |

An administrator must grant the AI function privileges beforehand, because granting them requires a higher privilege than the labs use. If a lab cannot be built without a privilege beyond what these options cover, the `lab_instructions.md` must state which privilege and why, and an administrator should grant it to a non-admin role beforehand. Labs never use `USE ROLE` to switch to an admin role. Run them with a role you already hold.

## Lab standards

Every lab follows these rules:

1. **Self-contained.** Text data is generated in SQL. Images, audio, and video come only from the repository's `media/` folder, through the shared media stage.
2. **Configurable location.** The target database and the lab's schema are set by variables at the top of `setup.sql`.
3. **Safe cleanup.** `teardown.sql` removes only what the lab created. By default it keeps the lab's schema, the other labs, and the shared media. It drops the lab's schema only when `delete_lab_schema` is set to `TRUE`, and the whole database only when `delete_lab_database` is set to `TRUE`.
4. **Re-runnable.** `setup.sql` can be run more than once without errors.
5. **No secrets.** Labs never contain credentials, tokens, or account-specific identifiers. Use placeholders.
6. **Customer-ready.** Each `lab_instructions.md` states what you will learn, prerequisites, estimated time, steps, and cleanup.
7. **Non-production warning.** Each `lab_instructions.md` opens with the non-production notice.
8. **Least privilege.** Each lab lists its required privileges. No lab requires `ACCOUNTADMIN`, `SECURITYADMIN`, or `ORGADMIN`, and no script switches roles.
9. **Matching steps.** The numbered steps in `lab_instructions.md` match the numbered steps in `lab.sql`.
10. **Explains the lab.** Each `lab_instructions.md` has an "About this lab" section that explains the problem and what the lab builds, and a table of the concepts it covers with the step where each appears.
11. **Generic.** Labs use invented, generic names and scenarios. They do not name customers or partners.
12. **Context first.** `lab_instructions.md` starts its instructions with a "Set the context" section that lists the default variables and how to use an existing database.
13. **One function, 15 minutes.** Each lab focuses on one AI function and is sized for about 15 minutes. A lab may use other functions or helper functions where they support the main one.
14. **Setup is not the lab.** `setup.sql` creates only the database, schemas, shared media stage, and source data. The AI function work happens in `lab.sql`.

## Standard variables

Each lab's `setup.sql` begins with the same variable block. The database is shared, and the schema is named for the lab's function, for example `AI_SIMILARITY`:

```sql
-- Where the lab objects will live
SET lab_database = 'HOL_AI_FUNCTIONS';   -- shared database for all labs, or an existing database
SET lab_schema   = '<FUNCTION_NAME>';    -- this lab's schema, for example AI_CLASSIFY
-- To use a warehouse other than your default, uncomment the next line and assign
-- the warehouse here, or set the warehouse manually before you run this script.
-- SET lab_warehouse = 'MY_WAREHOUSE';

-- TRUE  = create the database if it does not exist
-- FALSE = use an existing database
SET create_lab_database = TRUE;
```

`lab.sql` repeats `lab_database` and `lab_schema` in its first step, with the same commented-out `lab_warehouse` line. `teardown.sql` repeats `lab_database` and `lab_schema`, plus the safe-by-default `delete_lab_schema` and `delete_lab_database` flags. The values must match across the files.

### Default: the shared database

With `create_lab_database = TRUE`, setup creates `HOL_AI_FUNCTIONS` if it does not exist, and then the lab's schema. Teardown drops only the lab's objects by default.

### Option: use an existing database

Set `create_lab_database = FALSE` in `setup.sql`, and set `lab_database` to an existing database in `setup.sql`, `lab.sql`, and `teardown.sql`. Setup creates the lab's schema, and for media labs the `MEDIA` schema and stage, if they do not exist.

Each `lab_instructions.md` starts its instructions with a "Set the context" section that lists the defaults and these changes.

## Standard setup pattern

`setup.sql` in each lab follows this order:

```sql
-- 1. Variables (see above)

-- 2. Context
-- USE WAREHOUSE IDENTIFIER($lab_warehouse);   -- uncomment together with lab_warehouse

-- 3. Database, schema, and shared media
SET lab_fqn = $lab_database || '.' || $lab_schema;

EXECUTE IMMEDIATE $$
BEGIN
  IF ($create_lab_database) THEN
    EXECUTE IMMEDIATE 'CREATE DATABASE IF NOT EXISTS ' || $lab_database;
  END IF;
  EXECUTE IMMEDIATE 'CREATE SCHEMA IF NOT EXISTS ' || $lab_fqn;

  -- Media labs only: the shared MEDIA schema and FILES stage
  EXECUTE IMMEDIATE 'CREATE SCHEMA IF NOT EXISTS ' || $lab_database || '.MEDIA';
  EXECUTE IMMEDIATE 'CREATE STAGE IF NOT EXISTS ' || $lab_database || '.MEDIA.FILES '
    || 'DIRECTORY = (ENABLE = TRUE) ENCRYPTION = (TYPE = ''SNOWFLAKE_SSE'')';
END;
$$;

USE SCHEMA IDENTIFIER($lab_fqn);

-- 4. Synthetic source data (see below)
```

## Generating data

Labs generate synthetic data with SQL, so text data needs no files. Use `GENERATOR`, `SEQ4()`, and `UNIFORM()` with a fixed seed so results are repeatable. Use a different seed for each column, otherwise columns will be correlated. Small hand-written `INSERT` statements are also fine when the lab depends on specific example records. Labs that need images, audio, or video read them from the shared media stage; see [Shared database and media](#shared-database-and-media).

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

`teardown.sql` uses the same database and schema variables plus two safe-by-default flags:

- By default, it drops only the objects the lab created in its schema. The schema, the other labs, and the shared media stay.
- If `delete_lab_schema = TRUE`, it drops the lab's schema.
- If `delete_lab_database = TRUE`, it drops the whole database, including every lab and the shared media.

Run it when you finish the lab to avoid ongoing storage and compute cost.

## Creating a new lab

1. Copy `_template/` to a new folder named for the function and the exercise, for example `ai-classify-ticket-routing`.
2. Set `lab_schema` in all three SQL files to the function name. Keep `lab_database` as `HOL_AI_FUNCTIONS`.
3. Add synthetic source data and the objects needed before the lab to `setup.sql`. If the lab uses media, uncomment the shared media lines in `setup.sql`, and refer to files as `@media.files/<folder>/<file>`.
4. Write the numbered steps and queries that users run in `lab.sql`.
5. Write the matching instructions in `lab_instructions.md`, with the same step numbers as `lab.sql`.
6. Add matching cleanup to `teardown.sql`. Never drop the `MEDIA` schema or stage outside the `delete_lab_database` path.
7. Run `setup.sql`, `lab.sql`, and `teardown.sql` end to end on a clean account, and run every query in `lab_instructions.md`, before sharing.
8. Update the status in the series table at the top of this file.
