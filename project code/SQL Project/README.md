# SQL Certification Course Project (PostgreSQL Version)

This project is a comprehensive practice suite designed to cover the core topics from SQL Certification Courses.
It uses a standard Human Resources (HR) schema to demonstrate database concepts ranging from foundational queries to advanced analytical functions. 
The SQL scripts have been optimized to run directly on **PostgreSQL**.

## Project Structure

*   **`01_schema_setup.sql`**: Data Definition Language (DDL) scripts to create tables (`locations`, `departments`, `jobs`, `employees`) with primary and foreign key constraints.
*   **`02_data_insertion.sql`**: Data Manipulation Language (DML) scripts containing `INSERT` statements to populate the tables with sample data.
*   **`03_basic_queries.sql`**: Covers SQL fundamentals, including single-table `SELECT` statements, data filtering (`WHERE`), sorting (`ORDER BY`), and single-row functions (character, numeric, date, and conversion functions like `COALESCE` and `TO_CHAR`).
*   **`04_joins_and_grouping.sql`**: Demonstrates multi-table queries using `INNER JOIN`, `LEFT JOIN`, and `SELF JOIN`. It also covers data aggregation using `GROUP BY` and filtering grouped data with the `HAVING` clause.
*   **`05_advanced_sql.sql`**: Focuses on complex querying techniques, including single-row, multi-row, and correlated subqueries, set operators (`UNION`), and advanced analytical/window functions (`RANK()`, `DENSE_RANK()`, `OVER(PARTITION BY)`).

## How to Run the Queries

PostgreSQL has been installed on your Mac and a database named `hr_db` has been created and populated. You have two options to run these queries:

### Option 1: Run via Terminal (Easiest)

You can execute any of the SQL scripts directly from your VS Code terminal and see the output immediately.

To run the basic queries script, copy and paste this command into your terminal:
```bash
/opt/homebrew/opt/postgresql@18/bin/psql -d hr_db -f 03_basic_queries.sql
```

You can do the same for the other files:
```bash
/opt/homebrew/opt/postgresql@18/bin/psql -d hr_db -f 04_joins_and_grouping.sql
```
```bash
/opt/homebrew/opt/postgresql@18/bin/psql -d hr_db -f 05_advanced_sql.sql
```

**Interactive Mode**
If you want to write your own queries manually, enter the interactive shell by running:
```bash
/opt/homebrew/opt/postgresql@18/bin/psql -d hr_db
```
*(Once inside, you can type queries like `SELECT * FROM employees;`. To exit, type `\q` and hit Enter).*

### Option 2: Run via VS Code Extension (Visual)

1. Go to the VS Code Extensions tab.
2. Search for and install **SQLTools** (by Matheus Mellos) and the **SQLTools PostgreSQL/Redshift Driver**.
3. Click the SQLTools icon on the left sidebar.
4. Click **Add New Connection** -> **PostgreSQL**.
5. Set Connection Name to `Local HR Database` and Database to `hr_db`.
6. Save and click **Connect**.
7. Now you can highlight any query in the `.sql` files, right-click, and choose **Run Selected Query**!
