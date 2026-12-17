-- =====================================================
-- MySQL Assignment 1 - DDL Commands & Constraints
-- =====================================================

-- =====================================================
-- PART A : DDL COMMANDS
-- =====================================================

-- 1. TABLE CREATION (CREATE)
DROP DATABASE IF EXISTS EMPLOYEE ;
CREATE DATABASE employee;
USE employee;

CREATE TABLE Departments (
    department_id   INT,
    department_name VARCHAR(100)
);

CREATE TABLE Location (
    location_id INT,
    location    VARCHAR(30)
);

CREATE TABLE Employees (
    employee_id   INT,
    employee_name VARCHAR(50),
    gender        ENUM('M','F'),
    age           INT,
    hire_date     DATE,
    designation   VARCHAR(100),
    department_id INT,
    location_id   INT,
    salary        DECIMAL(10,2)
);

-- 2. TABLE ALTERATION (ALTER)
-- a) Add "email" column
ALTER TABLE Employees ADD COLUMN email VARCHAR(100);

-- b) Make "designation" wider (100 -> 255)
ALTER TABLE Employees MODIFY COLUMN designation VARCHAR(255);

-- c) Drop "age" column
ALTER TABLE Employees DROP COLUMN age;

-- d) Rename "hire_date" to "date_of_joining"
ALTER TABLE Employees RENAME COLUMN hire_date TO date_of_joining;
DESCRIBE EMPLOYEES;
-- 3. TABLE RENAMING (RENAME)
RENAME TABLE Departments TO Departments_Info;
RENAME TABLE Location TO Locations;
SHOW TABLES;
-- 4. TABLE TRUNCATION (TRUNCATE)
TRUNCATE TABLE Employees;
SELECT * FROM EMPLOYEES;
-- 5. DATABASE & TABLE DROPPING (DROP)
DROP TABLE Employees;
SHOW TABLES;
DROP DATABASE employee;
SHOW DATABASES;


-- =====================================================
-- PART B : CONSTRAINTS
-- =====================================================

-- 1. DATABASE RECREATION
DROP DATABASE IF EXISTS employee;
CREATE DATABASE employee;
USE employee;

-- 2. DEPARTMENTS TABLE
CREATE TABLE Departments (
    department_id   INT PRIMARY KEY,                    -- uniquely identifies each department
    department_name VARCHAR(100) NOT NULL UNIQUE        -- no null, no duplicates
);

-- 3. LOCATION TABLE
CREATE TABLE Location (
    location_id INT PRIMARY KEY AUTO_INCREMENT,         -- auto-generated, increases 1,2,3...
    location    VARCHAR(30) NOT NULL UNIQUE             -- no null, no duplicates
);

-- 4. EMPLOYEES TABLE
CREATE TABLE Employees (
    employee_id   INT PRIMARY KEY,                      -- distinct identifier
    employee_name VARCHAR(50) NOT NULL,                 -- name must be given
    gender        ENUM('M','F'),                        -- only 'M' or 'F'
    age           INT CHECK (age >= 18),                -- age 18 or above
    hire_date     DATE DEFAULT (CURRENT_DATE),          -- today's date if not given
    designation   VARCHAR(100),
    department_id INT,
    location_id   INT,
    salary        DECIMAL(10,2),
    FOREIGN KEY (department_id) REFERENCES Departments(department_id),
    FOREIGN KEY (location_id)   REFERENCES Location(location_id)
);
SHOW TABLES;
DESCRIBE Departments;
DESCRIBE Location;
DESCRIBE Employees;
SHOW CREATE TABLE Employees;