-- Lab Experiment 04 – Implementation of Different Types of Operators in SQL
-- ======================================================================

-- Step 1: Create Database
DROP DATABASE IF EXISTS OperatorLab;
CREATE DATABASE OperatorLab;
USE OperatorLab;

-- Step 2: Create Tables
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    Name VARCHAR(50),
    Age INT,
    Salary DECIMAL(10, 2),
    Department VARCHAR(50),
    HireDate DATE,
    Address VARCHAR(100)
);

CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50),
    EmployeeID INT,
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID)
);

-- Step 3: Insert Sample Data
INSERT INTO Employees (EmployeeID, Name, Age, Salary, Department, HireDate, Address) VALUES
(1001, 'Ashish', 28, 60000, 'IT', '2024-05-01', '123 Main St, New York'),
(1002, 'Binay', 45, 80000, 'HR', '2020-07-15', '456 Elm St, Chicago'),
(1003, 'Charlie', 32, 55000, 'Finance', '2022-01-10', '789 Oak St, Los Angeles'),
(1004, 'Dhruv', 38, 75000, 'HR', '2021-10-30', '101 Pine St, New York');

INSERT INTO Departments (DepartmentID, DepartmentName, EmployeeID) VALUES
(1, 'IT', 1001),
(2, 'HR', 1002),
(3, 'Finance', 1003);

-- ======================================================================
-- PRACTICE TASKS
-- ======================================================================

-- ========================
-- Exercise 1: Arithmetic Operators
-- ========================

-- a. Add a bonus (10% of Salary) to each employee's salary.
-- WRITE YOUR QUERY BELOW
	select Name, Salary, (Salary + (salary*0.10)) as Bonus_Salary
    from Employees;
    
    /* # Name, Salary, Bonus_Salary
'Ashish', '60000.00', '66000.0000'
'Binay', '80000.00', '88000.0000'
'Charlie', '55000.00', '60500.0000'
'Dhruv', '75000.00', '82500.0000'
*/

-- b. Subtract tax (15% of Salary) from each employee's salary.
-- WRITE YOUR QUERY BELOW
select Name,Salary,(Salary - (Salary * 0.15)) as Salary_After_tax
from Employees;

/*
# Name, Salary, Salary_After_tax
'Ashish', '60000.00', '51000.0000'
'Binay', '80000.00', '68000.0000'
'Charlie', '55000.00', '46750.0000'
'Dhruv', '75000.00', '63750.0000'
*/

-- c. Calculate the yearly salary from the monthly salary (Salary * 12).
-- WRITE YOUR QUERY BELOW
select  Name, Salary,(Salary * 12) as Annual_Salary
from Employees;

/*
# Name, Salary, Annual_Salary
'Ashish', '60000.00', '720000.00'
'Binay', '80000.00', '960000.00'
'Charlie', '55000.00', '660000.00'
'Dhruv', '75000.00', '900000.00'
*/

-- d. Find the remainder when employees' ages are divided by 5.
-- WRITE YOUR QUERY BELOW
select Name, Age, (Age % 5) as Age_Remainder
from Employees;

/*
# Name, Age, Age_Remainder
'Ashish', '28', '3'
'Binay', '45', '0'
'Charlie', '32', '2'
'Dhruv', '38', '3'
*/

-- ========================
-- Exercise 2: Logical Operators
-- ========================

-- a. Employees older than 30 and salary greater than 50000.
-- WRITE YOUR QUERY BELOW
select * from Employees
where Age > 30 and Salary > 50000;

/*
# EmployeeID, Name, Age, Salary, Department, HireDate, Address
'1002', 'Binay', '45', '80000.00', 'HR', '2020-07-15', '456 Elm St, Chicago'
'1003', 'Charlie', '32', '55000.00', 'Finance', '2022-01-10', '789 Oak St, Los Angeles'
'1004', 'Dhruv', '38', '75000.00', 'HR', '2021-10-30', '101 Pine St, New York'
*/

-- b. Employees either in 'HR' department OR salary > 70000.
-- WRITE YOUR QUERY BELOW
select * from Employees
where Department = 'HR' or Salary > 70000;

/*
# EmployeeID, Name, Age, Salary, Department, HireDate, Address
'1002', 'Binay', '45', '80000.00', 'HR', '2020-07-15', '456 Elm St, Chicago'
'1004', 'Dhruv', '38', '75000.00', 'HR', '2021-10-30', '101 Pine St, New York'
*/

-- c. Employees who do NOT live in 'New York'.
-- WRITE YOUR QUERY BELOW
Select * from Employees
where Address not like '%New York%';

/*
# EmployeeID, Name, Age, Salary, Department, HireDate, Address
'1002', 'Binay', '45', '80000.00', 'HR', '2020-07-15', '456 Elm St, Chicago'
'1003', 'Charlie', '32', '55000.00', 'Finance', '2022-01-10', '789 Oak St, Los Angeles'
*/


-- ========================
-- Exercise 3: Comparison Operators
-- ========================

-- a. Find employees with salary = 60000.
-- WRITE YOUR QUERY BELOW

select * from Employees
where Salary = 60000;

/*
# EmployeeID, Name, Age, Salary, Department, HireDate, Address
'1001', 'Ashish', '28', '60000.00', 'IT', '2024-05-01', '123 Main St, New York'
*/

-- b. List employees not in the 'IT' department.
-- WRITE YOUR QUERY BELOW
select * from Employees
where Department not like 'IT';

/*
# EmployeeID, Name, Age, Salary, Department, HireDate, Address
'1002', 'Binay', '45', '80000.00', 'HR', '2020-07-15', '456 Elm St, Chicago'
'1003', 'Charlie', '32', '55000.00', 'Finance', '2022-01-10', '789 Oak St, Los Angeles'
'1004', 'Dhruv', '38', '75000.00', 'HR', '2021-10-30', '101 Pine St, New York'
*/ 

-- c. Retrieve employees younger than 25 with salary > 50000.
-- WRITE YOUR QUERY BELOW
select * from Employees
where Age < 25 and Salary > 50000;

/*
# EmployeeID, Name, Age, Salary, Department, HireDate, Address
*/

-- ========================
-- Exercise 4: Special Operators
-- ========================

-- a. BETWEEN → List employees with age between 25 and 35.
-- WRITE YOUR QUERY BELOW
select * from Employees
where Age between 25 and 35;

/*
# EmployeeID, Name, Age, Salary, Department, HireDate, Address
'1001', 'Ashish', '28', '60000.00', 'IT', '2024-05-01', '123 Main St, New York'
'1003', 'Charlie', '32', '55000.00', 'Finance', '2022-01-10', '789 Oak St, Los Angeles'

*/

-- b. IN → Find employees working in 'HR', 'IT', or 'Finance'.
-- WRITE YOUR QUERY BELOW
select * from Employees
where Department in ('HR','IT','Finance');

/*
# EmployeeID, Name, Age, Salary, Department, HireDate, Address
'1001', 'Ashish', '28', '60000.00', 'IT', '2024-05-01', '123 Main St, New York'
'1002', 'Binay', '45', '80000.00', 'HR', '2020-07-15', '456 Elm St, Chicago'
'1003', 'Charlie', '32', '55000.00', 'Finance', '2022-01-10', '789 Oak St, Los Angeles'
'1004', 'Dhruv', '38', '75000.00', 'HR', '2021-10-30', '101 Pine St, New York'
*/

-- c. LIKE → Find employees whose names start with 'A'.
-- WRITE YOUR QUERY BELOW
select * from Employees
where Name like 'A%';

/*
# EmployeeID, Name, Age, Salary, Department, HireDate, Address
'1001', 'Ashish', '28', '60000.00', 'IT', '2024-05-01', '123 Main St, New York'
*/

-- d. IS NULL → List employees whose address is not available.
-- WRITE YOUR QUERY BELOW

select * from Employees 
where Address is null;

/*
# EmployeeID, Name, Age, Salary, Department, HireDate, Address
*/

-- ========================
-- Exercise 5: Set Operators
-- ========================

-- NOTE: For these, assume you have two Employee tables (Employees2022 and Employees2023).
CREATE TABLE Employees2022 (
    EmployeeID INT,
    Name VARCHAR(50),
    Department VARCHAR(50)
);

CREATE TABLE Employees2023 (
    EmployeeID INT,
    Name VARCHAR(50),
    Department VARCHAR(50)
);

INSERT INTO Employees2022 VALUES
(1001, 'Ashish', 'IT'),
(1002, 'Binay', 'HR'),
(1003, 'Charlie', 'Finance');

INSERT INTO Employees2023 VALUES
(1001, 'Ashish', 'IT'),
(1004, 'Dhruv', 'HR'),
(1005, 'Esha', 'Finance');

-- a. UNION → Retrieve employees from 'HR' department in 2023 and 2022.
-- WRITE YOUR QUERY BELOW
select Name, Department from Employees where Department = 'HR'
union
select Name, Department from Employees where Department = 'HR';

/*
# Name, Department
'Binay', 'HR'
'Dhruv', 'HR'
*/

-- b. INTERSECT → Find common employees in 'IT' department across 2022 & 2023.
-- (MySQL doesn’t have INTERSECT directly – use INNER JOIN / EXISTS workaround)
-- WRITE YOUR QUERY BELOW
select e22.Name, e22.Department
from Employees2022 e22
inner join Employees2023 e23
on e22.EmployeeID= e23.EmployeeID
where e22.Department = 'IT' and e23.Department = 'IT';
/*
# Name, Department
'Ashish', 'IT'
*/


-- c. EXCEPT → Find employees who worked in 2023 but not in 2022.
-- (MySQL doesn’t have EXCEPT directly – use LEFT JOIN / NOT EXISTS workaround)
-- WRITE YOUR QUERY BELOW
SELECT e23.Name, e23.Department
FROM Employees2023 e23
LEFT JOIN Employees2022 e22
ON e23.EmployeeID = e22.EmployeeID
WHERE e22.EmployeeID IS NULL;

/*
# Name, Department
'Dhruv', 'HR'
'Esha', 'Finance'
*/
 
-- ======================================================================
-- END OF EXPERIMENT 04