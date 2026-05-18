\set QUIET 1
-- 01_schema_setup.sql
-- DDL commands to create the schema (PostgreSQL compatible)

\echo 'Tables are being dropped if they exist...'
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS jobs CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS locations CASCADE;
\echo 'Tables were successfully dropped if they existed.'

\echo 'Tables are being created...'
CREATE TABLE locations (
    location_id NUMERIC(4) PRIMARY KEY,
    city VARCHAR(30) NOT NULL,
    state_province VARCHAR(25),
    country_id CHAR(2)
);

CREATE TABLE departments (
    department_id NUMERIC(4) PRIMARY KEY,
    department_name VARCHAR(30) NOT NULL,
    location_id NUMERIC(4),
    CONSTRAINT dept_loc_fk FOREIGN KEY (location_id) REFERENCES locations(location_id)
);

CREATE TABLE jobs (
    job_id VARCHAR(10) PRIMARY KEY,
    job_title VARCHAR(35) NOT NULL,
    min_salary NUMERIC(8,2),
    max_salary NUMERIC(8,2)
);

CREATE TABLE employees (
    employee_id NUMERIC(6) PRIMARY KEY,
    first_name VARCHAR(20),
    last_name VARCHAR(25) NOT NULL,
    email VARCHAR(25) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL,
    job_id VARCHAR(10) NOT NULL,
    salary NUMERIC(8,2),
    commission_pct NUMERIC(2,2),
    manager_id NUMERIC(6),
    department_id NUMERIC(4),
    CONSTRAINT emp_job_fk FOREIGN KEY (job_id) REFERENCES jobs(job_id),
    CONSTRAINT emp_dept_fk FOREIGN KEY (department_id) REFERENCES departments(department_id),
    CONSTRAINT emp_manager_fk FOREIGN KEY (manager_id) REFERENCES employees(employee_id)
);
\echo 'Tables were successfully created.'
