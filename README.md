# MySQL Assignment 1 – DDL Commands & Constraints
 
This assignment uses an **Employee Database** to practise MySQL DDL (Data Definition Language) commands and table constraints.
 
## Database Schema
 
The `employee` database has three tables:
 
| Table | Columns |
|-------|---------|
| **departments** | `department_id` (INT, PK), `department_name` (VARCHAR 100) |
| **location** | `location_id` (INT, PK), `location` (VARCHAR 30) |
| **employees** | `employee_id` (INT, PK), `employee_name` (VARCHAR 50), `gender` (ENUM 'M','F'), `age` (INT), `hire_date` (DATE), `designation` (VARCHAR 100), `department_id` (INT, FK), `location_id` (INT, FK), `salary` (DECIMAL 10,2) |
 
**Relationships**
- One department → many employees (`employees.department_id` → `departments.department_id`)
- One location → many employees (`employees.location_id` → `location.location_id`)
 
## Part A – DDL Commands
 
| # | Task | Commands used |
|---|------|---------------|
| 1 | Create the `employee` database and its 3 tables | `CREATE DATABASE`, `CREATE TABLE` |
| 2 | Add an `email` column, widen `designation`, drop `age`, rename `hire_date` to `date_of_joining` | `ALTER TABLE ... ADD / MODIFY / DROP / RENAME COLUMN` |
| 3 | Rename `Departments` to `Departments_Info` and `Location` to `Locations` | `RENAME TABLE` |
| 4 | Remove all rows from `Employees` | `TRUNCATE TABLE` |
| 5 | Drop the `Employees` table, then the `employee` database | `DROP TABLE`, `DROP DATABASE` |
 
## Part B – Constraints
 
The database is dropped (if it exists) and created again with these constraints:
 
| Table | Column | Constraint | Purpose |
|-------|--------|-----------|---------|
| Departments | `department_id` | `PRIMARY KEY` | Each department is unique |
| Departments | `department_name` | `NOT NULL UNIQUE` | No empty or duplicate names |
| Location | `location_id` | `PRIMARY KEY AUTO_INCREMENT` | IDs are generated automatically (1, 2, 3…) |
| Location | `location` | `NOT NULL UNIQUE` | No empty or duplicate locations |
| Employees | `employee_id` | `PRIMARY KEY` | Each employee is unique |
| Employees | `employee_name` | `NOT NULL` | Name must always be given |
| Employees | `gender` | `ENUM('M','F')` | Only 'M' or 'F' allowed |
| Employees | `age` | `CHECK (age >= 18)` | Employee must be 18 or above |
| Employees | `hire_date` | `DEFAULT (CURRENT_DATE)` | Today's date if not given |
| Employees | `department_id`, `location_id` | `FOREIGN KEY` | Links to the Departments and Location tables |
 
## Files
 
| File | Description |
|------|-------------|
| `MySQL_Assignment_1.sql` | SQL script with all answers (Part A and Part B) |
| `MySQL_Assignment_1___DDL_Commands__Constraints.pdf` | Assignment questions and schema |
 
## How to Run
 
1. Open **MySQL Workbench** (or the MySQL command line).
2. Open `MySQL_Assignment_1.sql`.
3. Run the script from top to bottom.
 
> Requires **MySQL 8.0.16 or later**, because `CHECK` constraints and `DEFAULT (CURRENT_DATE)` only work from that version.
 
## Concepts Covered
 
`CREATE` · `ALTER` · `RENAME` · `TRUNCATE` · `DROP` · `PRIMARY KEY` · `FOREIGN KEY` · `UNIQUE` · `NOT NULL` · `CHECK` · `DEFAULT` · `AUTO_INCREMENT` · `ENUM`
 
## Author
 
**Shahima Changarath**
Program in AI-Driven Data Analytics
[GitHub](https://github.com/Shahima-Sha) · [LinkedIn](https://www.linkedin.com/in/shahima-changarath-5b257844a)
 
