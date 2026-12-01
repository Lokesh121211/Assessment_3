# HCL Training – SQL Assessment 3
Student name: [fill in]

Student ID: [fill in]

Database: MySQL [run SELECT VERSION(); and fill in]

Folder name SQL-Assessment-2 follows the supplied instructions despite the Assessment 3 title.

## Execution
Use MySQL 8.0.16+ (enforced CHECK constraints), preferably a fresh practice database. Open each script in MySQL Workbench and execute in this order. Scripts create objects once; do not rerun all scripts on existing tables without reviewing them.

1. database/01_create_tables.sql – schema, PK, FK, salary check.
2. database/02_insert_sample_data.sql – original sample rows (six employees).
3. queries/03_crud_queries.sql – Q9–17; resets Ravi salary after demonstration.
4. queries/04_joins_aggregations.sql – Q18–27.
5. queries/05_views_indexes_constraints.sql – views, index, constraints and cascading. Expected failure tests are commented; run individually.
6. queries/06_transactions.sql – COMMIT, ROLLBACK and isolation.
7. queries/07_ai_validation_queries.sql – Q41–46 and empty department test.

Theory answers: [theory_answers.md](theory_answers.md). AI query and inspection: [validation document](ai-validation/07_ai_generated_sql_validation.md). Actual MySQL execution is pending; expected outputs are not evidence of execution.

## Screenshots (add actual evidence)
- screenshots/table_creation.png
- screenshots/query_execution.png
- screenshots/joins_aggregations.png
- Optional: screenshots/transactions.png, screenshots/ai_validation.png

## Submission
Fill student details/version, execute and verify every script, complete AI validation results, capture screenshots, then commit and push this folder to your assigned repository.
