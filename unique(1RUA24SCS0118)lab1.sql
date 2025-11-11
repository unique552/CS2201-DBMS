use techsol;

show databases;


/*
world
unidb
sys
studentdb
stdb
sakila
petdb
performance_schema
mysql
librarydb
information_schema
db_lab
books*/


create database Techsol;
-- 3	31	12:36:59	create database Techsol	1 row(s) affected	0.032 sec


CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Salary DECIMAL(10, 2),
    BirthDate DATE,
    HireDate DATE
);

/*3	33	12:37:41	CREATE TABLE Employees (
     EmployeeID INT PRIMARY KEY AUTO_INCREMENT,
     FirstName VARCHAR(50),
     LastName VARCHAR(50),
     Salary DECIMAL(10, 2),
     BirthDate DATE,
     HireDate DATE
 )	0 row(s) affected	0.063 sec*/

use  Techsol;

-- 3	32	12:37:19	use  Techsol	0 row(s) affected	0.000 sec


INSERT INTO Employees (FirstName, LastName, Salary, BirthDate, HireDate) VALUES
('John', 'Doe', 55000.30, '1985-06-15', '2010-01-20'),
('Jane', 'Smith', 65000.50, '1990-08-22', '2012-07-10'),
('Alice', 'Johnson', 72000.10, '1982-11-30', '2015-05-25'),
('Bob', 'Brown', 48000.90, '1978-03-12', '2018-09-15');

/*
3	34	12:38:02	INSERT INTO Employees (FirstName, LastName, Salary, BirthDate, HireDate) VALUES
 ('John', 'Doe', 55000.30, '1985-06-15', '2010-01-20'),
 ('Jane', 'Smith', 65000.50, '1990-08-22', '2012-07-10'),
 ('Alice', 'Johnson', 72000.10, '1982-11-30', '2015-05-25'),
 ('Bob', 'Brown', 48000.90, '1978-03-12', '2018-09-15')	4 row(s) affected
 Records: 4  Duplicates: 0  Warnings: 0	0.062 sec*/
 
 
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    OrderDate DATE,
    TotalAmount DECIMAL(10, 2),
    EmployeeID INT,
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID)
);
/*
3	35	12:38:42	CREATE TABLE Orders (
     OrderID INT PRIMARY KEY AUTO_INCREMENT,
     OrderDate DATE,
     TotalAmount DECIMAL(10, 2),
     EmployeeID INT,
     FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID)
 )	0 row(s) affected	0.078 sec*/

INSERT INTO Orders (OrderDate, TotalAmount, EmployeeID) VALUES
('2024-07-15', 250.00, 1),
('2024-08-10', 175.50, 2),
('2024-09-01', 300.00, 3),
('2024-09-10', 450.75, 1),
('2024-08-25', 123.40, 4);

/*
3	36	12:39:05	INSERT INTO Orders (OrderDate, TotalAmount, EmployeeID) VALUES
 ('2024-07-15', 250.00, 1),
 ('2024-08-10', 175.50, 2),
 ('2024-09-01', 300.00, 3),
 ('2024-09-10', 450.75, 1),
 ('2024-08-25', 123.40, 4)	5 row(s) affected
 Records: 5  Duplicates: 0  Warnings: 0	0.047 sec*/
 
 
desc table Orders;
--  	id	select_type 	table	partitions	type	possible_keys	key	key_len	ref	 rows	filtered	Extra
-- 	     1	     SIMPLE		    Orders				ALL	                                      5	     100.00	


SELECT EmployeeID, FirstName, LastName, ABS(Salary) AS AbsoluteSalary FROM Employees;

/*
1	John	Doe	55000.30
2	Jane	Smith	65000.50
3	Alice	Johnson	72000.10
4	Bob	Brown	48000.90*/

SELECT OrderID, CEIL(TotalAmount) AS CeilAmount FROM Orders;
/*
1	250
2	176
3	300
4	451
5	124
*/

SELECT COUNT(*) AS TotalEmployees FROM Employees;
-- 3	3	20:35:52	Use UniDB	0 row(s) affected	0.000 sec

-- 4

SELECT SUM(Salary) AS TotalSalaryExpense FROM Employees; 
 -- 240001.80
 
SELECT AVG(TotalAmount) AS AverageOrderAmount FROM Orders;
-- 259.930000

SELECT MAX(Salary) AS HighestSalary, MIN(Salary) AS LowestSalary FROM Employees;
-- 72000.10	 48000.90