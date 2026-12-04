# Employee Management SQL Analysis

## Project Overview

This project uses the MySQL Employees Sample Database, which contains employee, salary, department, and job title information.

The project focuses on using SQL to explore employee information, analyse salary trends, and answer business-related questions.

## Project Objectives

- Analyse employee information and department distribution.
- Explore salary trends and employee salary growth.
- Identify the highest-paid employees and common job titles.
- Examine employee department changes and gender distribution.
- Practise SQL using a real-world sample dataset.

## Key Questions Answered

- Find the current department of each employee.
- Top 5 Highest-Paid Employees by Department and Gender.
- Find departments with average salary above 70,000.
- Find the most common job title for each department.
- Find employees who have changed departments at least once.
- Calculate salary growth percentage for each employee.
- Find departments with the most gender diversity.
- Find each department manager’s average managed salary.
- Create a view of current employees with salary information, then create a stored procedure to generate department-level summaries.

## SQL Concepts Used

- SELECT, WHERE, ORDER BY
- Aggregate Functions (SUM, AVG, COUNT, MAX, MIN)
- GROUP BY and HAVING
- JOIN
- Subqueries
- Common Table Expressions (CTEs)
- Window Functions (RANK, ROW_NUMBER, PARTITION BY)
- CASE Statements
- Date Functions
- Stored Procedures

## Dataset Description

The project uses the MySQL Employees Sample Database, which contains employee, department, salary, and job title information.

### Data Dictionary

| Column Name | Description | Data Type |
|---|---|---|
| emp_no | Unique employee ID | Integer |
| first_name | Employee's first name | Text |
| last_name | Employee's last name | Text |
| gender | Employee's gender | Text |
| dept_no | Unique department ID | Text |
| dept_name | Department name | Text |
| salary | Employee's salary | Integer |
| from_date | Start date of a record | Date |
| to_date | End date of a record | Date |
| title | Employee's job title | Text |

## Tools & Technologies

- MySQL 8.0
- MySQL Workbench

## How to Run the Project

1. Download and import the MySQL Employees Sample Database.
2. Open `Employee_Management_SQL_Project.sql` in MySQL Workbench.
3. Use the `employees` database.
4. Execute the SQL script to perform the analysis.
5. Check the query results.

## Disclaimer

The MySQL Employees Sample Database is used for educational and practice purposes only. The data is provided as a sample dataset and does not represent any real organisation's current workforce or salary information.

