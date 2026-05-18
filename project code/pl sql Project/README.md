# PL/pgSQL Bootcamp Project: E-Commerce Order Management System (PostgreSQL Version)

This project is a comprehensive implementation of concepts taught in the "Beginner to Advanced PL/SQL" bootcamp, specially translated into **PostgreSQL's PL/pgSQL** language.

It provides an end-to-end PL/pgSQL development experience by simulating an e-commerce backend.

## Project Structure

1. **`01_schema_setup.sql`**: Data Definition Language (DDL) for PostgreSQL. Uses `IDENTITY` columns and standard types.
2. **`02_sample_data.sql`**: Data Manipulation Language (DML) for test data.
3. **`03_anonymous_blocks.sql`**: Demonstrates basic `DO $$` PL/pgSQL blocks, `%TYPE`, conditional logic, and loops.
4. **`04_cursors_exceptions.sql`**: Explicit cursors, loops, and `RAISE EXCEPTION`.
5. **`05_procedures_functions.sql`**: Implements stored procedures (PostgreSQL 11+ supports procedures with transaction control) and functions.
6. **`06_packages.sql`**: Since PostgreSQL doesn't support Packages, this uses a naming convention (`pkg_order_mgmt_...`) to emulate them.
7. **`07_triggers.sql`**: PostgreSQL `CREATE TRIGGER` mapped to a separate `RETURNS TRIGGER` function.
8. **`08_collections_bulk.sql`**: Uses PostgreSQL Arrays and `UNNEST` to emulate Oracle's Collections and Bulk SQL.
9. **`run_all.sql`**: A master `psql` script to compile the schema and code sequentially.

## How to Run locally on PostgreSQL

1. Open your terminal on Mac.
2. Navigate to this project folder:
   ```bash
   cd "/Users/vijayroshan/Desktop/project code/pl sql Project"
   ```
3. Run the master setup script using `psql`.
   ```bash
   psql -d postgres -U vijayroshan -f run_all.sql
   ```
4. Test the individual concept scripts:
   ```bash
   psql -d postgres -U vijayroshan -f 03_anonymous_blocks.sql
   psql -d postgres -U vijayroshan -f 04_cursors_exceptions.sql
   psql -d postgres -U vijayroshan -f 08_collections_bulk.sql
   ```
   
*(Note: To run inside an IDE like DBeaver or pgAdmin, just open the files and run them sequentially).*
