-- -------------------------------------------------------------------------
-- Lab Experiment 04: Implementation of Different Types of SQL Operators
-- -------------------------------------------------------------------------

-- STUDENT NAME: Sreeramulagari Puneeth
-- USN: 1RUA24SCS0112
-- SECTION: B
-- -------------------------------------------------------------------------

-- Step 1: Create and select the database
DROP DATABASE IF EXISTS OperatorLab;
CREATE DATABASE OperatorLab;
USE OperatorLab;

-- Step 2: Create Employee and Department tables
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    Name VARCHAR(50),
    Age INT,
    Salary DECIMAL(10,2),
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

-- Step 3: Insert sample data
INSERT INTO Employees (EmployeeID, Name, Age, Salary, Department, HireDate, Address) VALUES
(1001, 'Ashish', 28, 60000, 'IT', '2024-05-01', '123 Main St, New York'),
(1002, 'Binay', 45, 80000, 'HR', '2020-07-15', '456 Elm St, Chicago'),
(1003, 'Charlie', 32, 55000, 'Finance', '2022-01-10', '789 Oak St, Los Angeles'),
(1004, 'Dhruv', 38, 75000, 'HR', '2021-10-30', '101 Pine St, New York');

INSERT INTO Departments (DepartmentID, DepartmentName, EmployeeID) VALUES
(1, 'IT', 1001),
(2, 'HR', 1002),
(3, 'Finance', 1003);

-- -------------------------------------------------------------------------
-- PRACTICE TASKS
-- -------------------------------------------------------------------------

-- ========================
-- 1. Arithmetic Operators
-- ========================

/* a. Add a bonus (10% of Salary) to each employee's salary */
SELECT Name, Salary + Salary * 0.10 AS BonusSalary FROM Employees;
-- Output:
-- Ashish     66000.00
-- Binay      88000.00
-- Charlie    60500.00
-- Dhruv      82500.00

/* b. Subtract tax (15% of Salary) from each employee's salary */
SELECT Name, Salary - Salary * 0.15 AS SalaryAfterTax FROM Employees;
-- Output:
-- Ashish     51000.00
-- Binay      68000.00
-- Charlie    46750.00
-- Dhruv      63750.00

/* c. Yearly salary from monthly salary (Salary * 12) */
SELECT Name, Salary * 12 AS YearlySalary FROM Employees;
-- Output:
-- Ashish     720000.00
-- Binay      960000.00
-- Charlie    660000.00
-- Dhruv      900000.00

/* d. Remainder when age is divided by 5 */
SELECT Name, Age % 5 AS AgeRemainder FROM Employees;
-- Output:
-- Ashish     3
-- Binay      0
-- Charlie    2
-- Dhruv      3

-- ========================
-- 2. Logical Operators
-- ========================

/* a. Employees older than 30 and salary greater than 50,000 */
SELECT * FROM Employees WHERE Age > 30 AND Salary > 50000;
-- Output:
-- 1002  Binay    45 80000 HR      2020-07-15 456 Elm St, Chicago
-- 1003  Charlie  32 55000 Finance 2022-01-10 789 Oak St, Los Angeles
-- 1004  Dhruv    38 75000 HR      2021-10-30 101 Pine St, New York

/* b. Employees either in 'HR' department OR salary > 70,000 */
SELECT * FROM Employees WHERE Department = 'HR' OR Salary > 70000;
-- Output:
-- 1002  Binay    45 80000 HR      2020-07-15 456 Elm St, Chicago
-- 1004  Dhruv    38 75000 HR      2021-10-30 101 Pine St, New York

/* c. Employees who do NOT live in 'New York' */
SELECT * FROM Employees WHERE Address NOT LIKE '%New York%';
-- Output:
-- 1002  Binay    45 80000 HR      2020-07-15 456 Elm St, Chicago
-- 1003  Charlie  32 55000 Finance 2022-01-10 789 Oak St, Los Angeles

-- ========================
-- 3. Comparison Operators
-- ========================

/* a. Employees with salary = 60,000 */
SELECT * FROM Employees WHERE Salary = 60000;
-- Output:
-- 1001  Ashish   28 60000 IT      2024-05-01 123 Main St, New York

/* b. Employees not in the 'IT' department */
SELECT * FROM Employees WHERE Department <> 'IT';
-- Output:
-- 1002  Binay    45 80000 HR      2020-07-15 456 Elm St, Chicago
-- 1003  Charlie  32 55000 Finance 2022-01-10 789 Oak St, Los Angeles
-- 1004  Dhruv    38 75000 HR      2021-10-30 101 Pine St, New York

/* c. Employees younger than 25 with salary > 50,000 */
SELECT * FROM Employees WHERE Age < 25 AND Salary > 50000;
-- Output:
-- (No rows - none in data meet both conditions)

-- ========================
-- 4. Special Operators
-- ========================

/* a. BETWEEN: Employees age between 25 and 35 */
SELECT * FROM Employees WHERE Age BETWEEN 25 AND 35;
-- Output:
-- 1001  Ashish   28 60000 IT      2024-05-01 123 Main St, New York
-- 1003  Charlie  32 55000 Finance 2022-01-10 789 Oak St, Los Angeles

/* b. IN: Employees in 'HR', 'IT', 'Finance' */
SELECT * FROM Employees WHERE Department IN ('HR', 'IT', 'Finance');
-- Output:
-- 1001  Ashish   28 60000 IT      2024-05-01 123 Main St, New York
-- 1002  Binay    45 80000 HR      2020-07-15 456 Elm St, Chicago
-- 1003  Charlie  32 55000 Finance 2022-01-10 789 Oak St, Los Angeles
-- 1004  Dhruv    38 75000 HR      2021-10-30 101 Pine St, New York

/* c. LIKE: Employees names start with 'A' */
SELECT * FROM Employees WHERE Name LIKE 'A%';
-- Output:
-- 1001  Ashish   28 60000 IT      2024-05-01 123 Main St, New York

/* d. IS NULL: Employees with no address */
SELECT * FROM Employees WHERE Address IS NULL;
-- Output:
-- (No rows -- all employees have addresses in sample data)

-- ========================
-- 5. Set Operators
-- ========================

-- (Assume Employees2022 and Employees2023 tables structured like Employees)

/* a. UNION: 'HR' employees in 2023 and 2022 */
SELECT Name, Department FROM Employees2023 WHERE Department = 'HR'
UNION
SELECT Name, Department FROM Employees2022 WHERE Department = 'HR';
-- Output:
-- (Depends on data; returns all unique 'HR' employees from both tables)

/* b. INTERSECT workaround: Common 'IT' employees in 2022 & 2023 */
SELECT Name FROM Employees2023 WHERE Department = 'IT'
AND Name IN (SELECT Name FROM Employees2022 WHERE Department = 'IT');
-- Output:
-- (Depends on data; returns only those 'IT' employee names present in both tables)

/* c. EXCEPT workaround: Employees in 2023 but not in 2022 */
SELECT Name FROM Employees2023
WHERE Name NOT IN (SELECT Name FROM Employees2022);
-- Output:
-- (Depends on data; returns names only found in Employees2023, not in Employees2022)

-- -------------------------------------------------------------------------
-- END of LAB 04
-- -------------------------------------------------------------------------
