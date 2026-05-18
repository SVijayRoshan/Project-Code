-- 04_joins_and_grouping.sql
-- Covers Multi-Table Queries, Joins, and Grouping Functions (Aggregate)

-- 1. INNER JOIN: Retrieve employees and their department names
SELECT e.first_name, e.last_name, d.department_name
FROM employees e
JOIN departments d ON e.department_id = d.department_id;

-- 2. LEFT OUTER JOIN: Retrieve all departments and any employees in them (if any)
SELECT d.department_name, e.last_name
FROM departments d
LEFT JOIN employees e ON d.department_id = e.department_id;

-- 3. SELF JOIN: Retrieve employees and their manager's names
SELECT emp.last_name AS employee_name, mgr.last_name AS manager_name
FROM employees emp
LEFT JOIN employees mgr ON emp.manager_id = mgr.employee_id;

-- 4. GROUP BY and Aggregate Functions: Find average salary per department
SELECT d.department_name, COUNT(e.employee_id) AS num_employees, ROUND(AVG(e.salary), 2) AS avg_salary
FROM employees e
JOIN departments d ON e.department_id = d.department_id
GROUP BY d.department_name;

-- 5. HAVING clause: Filter grouped results (departments with more than 1 employee)
SELECT department_id, COUNT(employee_id) AS total_employees
FROM employees
GROUP BY department_id
HAVING COUNT(employee_id) > 1;
