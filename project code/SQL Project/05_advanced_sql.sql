-- 05_advanced_sql.sql
-- Covers Subqueries, Set Operators, and Analytical/Window Functions

-- 1. Single-row subquery: Find employees earning more than the average salary
SELECT last_name, salary
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);

-- 2. Multi-row subquery using IN: Find employees in specific departments
SELECT first_name, last_name, department_id
FROM employees
WHERE department_id IN (SELECT department_id FROM departments WHERE location_id = 1700);

-- 3. Correlated Subquery: Find employees who earn more than the average salary of their own department
SELECT e1.last_name, e1.salary, e1.department_id
FROM employees e1
WHERE e1.salary > (
    SELECT AVG(e2.salary) 
    FROM employees e2 
    WHERE e1.department_id = e2.department_id
);

-- 4. Analytical/Window Functions: RANK and DENSE_RANK
SELECT 
    department_id, 
    last_name, 
    salary,
    RANK() OVER (PARTITION BY department_id ORDER BY salary DESC) AS dept_salary_rank,
    DENSE_RANK() OVER (PARTITION BY department_id ORDER BY salary DESC) AS dept_salary_dense_rank
FROM employees
WHERE department_id IS NOT NULL;

-- 5. Set Operators: UNION to combine results
SELECT department_id FROM departments
UNION
SELECT department_id FROM employees;
