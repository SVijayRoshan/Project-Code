-- run_all.sql
-- Master script to execute all project files in sequence in psql

\echo '=== Creating Schema ==='
\i 01_schema_setup.sql

\echo '=== Inserting Data ==='
\i 02_sample_data.sql

\echo '=== Creating Procedures and Functions ==='
\i 05_procedures_functions.sql

\echo '=== Creating Package Equivalents ==='
\i 06_packages.sql

\echo '=== Creating Triggers ==='
\i 07_triggers.sql

\echo '=== Setup Complete ==='
\echo 'Now you can execute the anonymous blocks to test the concepts:'
\echo 'psql -d postgres -U vijayroshan -f 03_anonymous_blocks.sql'
\echo 'psql -d postgres -U vijayroshan -f 04_cursors_exceptions.sql'
\echo 'psql -d postgres -U vijayroshan -f 08_collections_bulk.sql'
