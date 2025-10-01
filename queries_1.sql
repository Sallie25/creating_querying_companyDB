-- Step 1: Create the database
DROP DATABASE IF EXISTS `CompanyDB`;
CREATE DATABASE CompanyDB;


-- Step 2: Use the database
USE CompanyDB;


-- Step 3: Create the Employees table
CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    department VARCHAR(50),
    gender VARCHAR(10),
    age INT,
    salary INT,
    employment_status VARCHAR(20)
);


-- Step 4: Insert data into Employees table
INSERT INTO Employees (employee_id, full_name, department, gender, age, salary, employment_status) VALUES
(1, 'Alice Johnson', 'HR', 'Female', 29, 52000, 'Active'),
(2, 'Ahmed Bello', 'Sales', 'Male', 34, 48000, 'Active'),
(3, 'Grace Samson', 'IT', 'Female', 27, 72000, 'Resigned'),
(4, 'David Olatunji', 'Engineering', 'Male', 41, 88000, 'Active'),
(5, 'Ngozi Eze', 'HR', 'Female', 38, 60000, 'Suspended'),
(6, 'James Okoro', 'Sales', 'Male', 25, 45000, 'Active'),
(7, 'Mary Peters', 'Engineering', 'Female', 31, 67000, 'Active'),
(8, 'Samuel Adeleke', 'IT', 'Male', 45, 99000, 'Resigned'),
(9, 'Halima Musa', 'Sales', 'Female', 30, 55000, 'Active'),
(10, 'John Obi', 'Engineering', 'Male', 29, 80000, 'Active');

-- Select all employees older than 30
SELECT * FROM employees;
SELECT *
FROM employees
WHERE age > 30;

-- Select all female employees in the HR department
SELECT *
FROM employees
WHERE gender = "Female"
AND department = "HR";

-- Select employees who are in Sales OR earn more than 80,000
SELECT *
FROM employees
WHERE  department = "Sales"
OR salary > 80000;

-- Select employees who are NOT in the IT department and NOT Resigned
SELECT *
FROM employees
WHERE  department != "IT"
AND employment_status != "Resigned"
;
-- List employees ordered by age (youngest to oldest)
SELECT *
FROM employees
ORDER BY age ASC
;

-- List active employees ordered by salary (highest to lowest)
SELECT *
FROM employees
WHERE employment_status= "Active"
ORDER BY salary DESC
;
-- Count the number of employees
SELECT COUNT(*) AS No_of_employees
FROM employees
;
-- Find the average salary of employees
SELECT AVG(salary) As Average_salary
FROM employees
;
-- Find the maximum salary in the Sales department
SELECT MAX(salary) AS Highest_Salary
FROM employees
WHERE department = "Sales"
;
-- Get the total salary paid to active employees
SELECT SUM(salary) AS Active_employees_total_salary
FROM employees
WHERE employment_status = "Active"
;
-- Show how many employees are in each department
SELECT department, COUNT(department) 
FROM employees
GROUP BY department
;
-- Show average salary by department
SELECT department, AVG(salary) 
FROM employees
GROUP BY department
;
-- Show number of employees by employment_status
SELECT employment_status, COUNT(*) 
FROM employees
GROUP BY employment_status
;

-- Find employees whose names start with "A"
SELECT *
FROM employees
WHERE full_name LIKE "A%"
;

-- Find employees whose names end with "e"
SELECT *
FROM employees
WHERE full_name LIKE "%e"
;

-- Find employees whose names contain "son"
SELECT *
FROM employees
WHERE full_name LIKE "%son%"
;
