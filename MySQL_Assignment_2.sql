-- MySQL Assignment 2 - Querying Data
-- Name: Shahima
-- Run this after creating the tables (Assignment 1) and running "employee data.sql"

USE employee;

-- 1. DISTINCT VALUES
-- Retrieve distinct salaries from the employees table
SELECT DISTINCT salary
FROM employees;

-- 2. ALIAS (AS)
-- Show age as Employee_Age and salary as Employee_Salary
SELECT employee_name,
       age AS Employee_Age,
       salary AS Employee_Salary
FROM employees;

-- 3. WHERE CLAUSE & OPERATORS
-- 3a. Salary greater than 50000 and hired before 2016-01-01
SELECT *
FROM employees
WHERE salary > 50000
  AND hire_date < '2016-01-01';

-- 3b. Find the employee whose designation is missing
SELECT *
FROM employees
WHERE designation IS NULL;

-- Fill the missing designation with 'Data Scientist'
SET SQL_SAFE_UPDATES = 0;

UPDATE employees
SET designation = 'Data Scientist'
WHERE designation IS NULL;

SET SQL_SAFE_UPDATES = 1;

-- Check the update
SELECT employee_id, employee_name, designation
FROM employees
WHERE employee_id = 5004;

-- SORTING AND GROUPING DATA

-- 1. ORDER BY
-- Department ID ascending, salary descending
SELECT *
FROM employees
ORDER BY department_id ASC, salary DESC;

-- 2. LIMIT
-- First 5 employees hired in the year 2018
SELECT *
FROM employees
WHERE YEAR(hire_date) = 2018
ORDER BY hire_date
LIMIT 5;

-- 3. AGGREGATE FUNCTIONS
-- 3a. Sum of all salaries in the Finance department
SELECT SUM(e.salary) AS Total_Finance_Salary
FROM employees e
JOIN departments d ON e.department_id = d.department_id
WHERE d.department_name = 'Finance';

-- 3b. Minimum age among all employees
SELECT MIN(age) AS Minimum_Age
FROM employees;

-- 4. GROUP BY
-- 4a. Maximum salary for each location
SELECT l.location, MAX(e.salary) AS Maximum_Salary
FROM employees e
JOIN location l ON e.location_id = l.location_id
GROUP BY l.location;

-- 4b. Average salary for each designation containing 'Analyst'
SELECT designation, AVG(salary) AS Average_Salary
FROM employees
WHERE designation LIKE '%Analyst%'
GROUP BY designation;

-- 5. HAVING
-- 5a. Departments with less than 3 employees
SELECT d.department_name, COUNT(e.employee_id) AS Employee_Count
FROM departments d
LEFT JOIN employees e ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
HAVING COUNT(e.employee_id) < 3;

-- 5b. Locations with female employees whose average age is below 30
SELECT l.location, AVG(e.age) AS Average_Female_Age
FROM employees e
JOIN location l ON e.location_id = l.location_id
WHERE e.gender = 'F'
GROUP BY l.location
HAVING AVG(e.age) < 30;

-- JOINS

-- 1. INNER JOIN
-- Employee names, designations and department names
SELECT e.employee_name, e.designation, d.department_name
FROM employees e
INNER JOIN departments d ON e.department_id = d.department_id;

-- 2. LEFT JOIN
-- All departments with total employees, including departments with none
SELECT d.department_name, COUNT(e.employee_id) AS Total_Employees
FROM departments d
LEFT JOIN employees e ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name;

-- 3. RIGHT JOIN
-- All locations with employee names (NULL if no employee is assigned)
SELECT l.location, e.employee_name
FROM employees e
RIGHT JOIN location l ON e.location_id = l.location_id;
