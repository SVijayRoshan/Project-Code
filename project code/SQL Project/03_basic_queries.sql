-- 03_basic_queries.sql
-- Covers Single Table Queries, Filtering, Sorting, and Single Row Functions

-- 1. Basic SELECT with column alias
SELECT employee_id, first_name, last_name, salary AS monthly_salary
FROM employees;

-- 2. Filtering data with WHERE clause and operators
SELECT first_name, last_name, salary, department_id
FROM employees
WHERE salary > 10000 AND department_id = 80;

-- 3. Sorting data with ORDER BY
SELECT last_name, hire_date
FROM employees
ORDER BY hire_date DESC;

-- 4. Using Single Row Functions (Character, Number, Date)
SELECT 
    UPPER(last_name) AS upper_name,
    LOWER(email) AS lower_email,
    ROUND(salary * 1.15, 0) AS new_salary, -- 15% raise
    EXTRACT(YEAR FROM age(CURRENT_DATE, hire_date)) * 12 + EXTRACT(MONTH FROM age(CURRENT_DATE, hire_date)) AS months_worked
FROM employees;

-- 5. Conversion Functions and COALESCE (Postgres alternative to NVL)
SELECT 
    first_name || ' ' || last_name AS full_name,
    TO_CHAR(hire_date, 'DD-Mon-YYYY') AS formatted_hire_date,
    COALESCE(CAST(commission_pct AS VARCHAR), 'No Commission') AS commission_status
FROM employees;
