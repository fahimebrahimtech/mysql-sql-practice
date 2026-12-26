-- Display all available databases in MySQL.
SHOW DATABASES;

-- Select the practice database for the following operations.
USE practice;

-- Remove the existing practice table to avoid creation conflicts.
-- Warning: This permanently removes the existing table and its data.
DROP TABLE IF EXISTS employee;

-- Create an employee table with primary key, NOT NULL,
-- and DEFAULT constraints.
CREATE TABLE employee(
    id INT PRIMARY KEY,
    FirstName VARCHAR(20) NOT NULL,
    MiddleName VARCHAR(20),
    LastName VARCHAR(20) NOT NULL,
    Age INT NOT NULL,
    Salary INT NOT NULL,
    Location VARCHAR(20) NOT NULL DEFAULT 'Bangalore'
);

-- Display the table structure and column constraints.
DESC employee;

-- Insert multiple employee records using a single INSERT statement.
INSERT INTO employee(id,FirstName,LastName,Age,Salary) VALUES(1,'Rajesh','Sharma',28,10000),(2,'Kapil','Sharma',30,20000),(3,'Maneesh','Sharma',32,30000);

-- Retrieve all rows and columns from the employee table.
SELECT * FROM employee;

-- Retrieve only the first and last names of employees.
SELECT FirstName,LastName FROM employee;

-- Retrieve employees whose age is greater than 29.
SELECT * FROM employee WHERE Age > 29;

-- Retrieve employees by first name.
-- The comparison is case-insensitive under a case-insensitive collation.
SELECT * FROM employee WHERE FirstName='maneesh';

-- Perform a case-sensitive comparison using the BINARY operator.
-- Note: The BINARY operator is outdated in modern MySQL versions.
SELECT * FROM employee WHERE BINARY FirstName='maneesh';

-- Perform a case-sensitive comparison using CAST().
-- This is the recommended alternative to the BINARY operator.
SELECT * FROM employee
WHERE CAST(FirstName AS BINARY) = 'maneesh';

-- Assign temporary column aliases to improve result readability.
SELECT FirstName AS Name,LastName AS Surname FROM employee;

-- Display employee records before performing update operations.
SELECT * FROM employee;

-- Update the last name of employees matching the specified first name.
UPDATE employee SET LastName = 'Sinha' WHERE FirstName = 'MANEESH';

-- Verify the updated last name.
SELECT * FROM employee;

-- Update the location of employees matching the first name Kapil.
UPDATE employee SET Location = 'Hyderabad' WHERE FirstName = 'kapil';

-- Verify the updated employee location.
SELECT * FROM employee;

-- Update the location of all employees.
-- Warning: Without a WHERE clause, every row is affected.
UPDATE employee SET Location = 'Hyderabad';

-- Increase the salary of every employee by 5000.
-- Without a WHERE clause, the update applies to all records.
UPDATE employee SET Salary = Salary + 5000;

-- Verify the updated location and salaries.
SELECT * FROM employee;

-- Update the location of employees satisfying both conditions.
-- The AND operator requires both conditions to be true.
UPDATE employee SET Location = 'Bangalore' WHERE FirstName = 'maneesh' AND LastName = 'sinha';

-- Verify the conditional update.
SELECT * FROM employee;

-- Delete the employee record with ID 3.
DELETE FROM employee WHERE id = 3;

-- Verify that the specified employee record has been removed.
SELECT * FROM employee;

-- Delete all remaining employee records.
-- Warning: Without a WHERE clause, all rows are deleted.
-- The table structure remains unchanged.
DELETE FROM employee;

-- Verify that the employee table contains no records.
SELECT * FROM employee;


-- Display the table structure before making modifications.
DESC employee;

-- Add a new nullable column to store employee job titles.
ALTER TABLE employee ADD COLUMN Jobtitle VARCHAR(50);

-- Verify that the new column has been added.
DESC employee;

-- Remove the Jobtitle column from the employee table.
ALTER TABLE employee DROP COLUMN Jobtitle;

-- Verify that the column has been removed.
DESC employee;

-- Increase the maximum length of FirstName from 20 to 30 characters.
-- Explicitly retain the existing NOT NULL constraint.
ALTER TABLE employee MODIFY COLUMN FirstName VARCHAR(30) NOT NULL;

-- Verify the modified column definition.
DESC employee;

-- Remove the primary key constraint without deleting the ID column.
ALTER TABLE employee DROP PRIMARY KEY;

-- Verify that the primary key constraint has been removed.
DESC employee;

-- Restore the primary key constraint on the ID column.
ALTER TABLE employee ADD PRIMARY KEY(id);

-- Verify that the primary key constraint has been restored.
DESC employee;

-- Verify that the employee table is empty before inserting records.
Select * FROM employee;

-- Repopulate the employee table to demonstrate TRUNCATE.
INSERT INTO employee(id,FirstName,LastName,Age,Salary) VALUES(1,'Rajesh','Sharma',28,10000),(2,'Kapil','Sharma',30,20000),(3,'Maneesh','Sharma',32,30000);

-- Display employee records before truncating the table.
SELECT * FROM employee;

-- Remove all records while retaining the table definition.
-- Warning: TRUNCATE causes an implicit commit in MySQL.
TRUNCATE TABLE employee;

-- Verify that all employee records have been removed.
SELECT * FROM employee;

-- Verify that the table structure remains unchanged.
DESC employee;


-- ============================================================
--  CRUD Operations Summary
-- ============================================================

-- Create : INSERT - Add new records.
-- Read   : SELECT - Retrieve existing records.
-- Update : UPDATE - Modify existing records.
-- Delete : DELETE - Remove existing records.


-- ============================================================
--  SQL Command Classification
-- ============================================================

-- DDL (Data Definition Language):
-- CREATE, ALTER, DROP, TRUNCATE
-- Used to define or modify database structures.

-- DML (Data Manipulation Language):
-- INSERT, UPDATE, DELETE
-- Used to manipulate data stored in database tables.

-- DQL (Data Query Language):
-- SELECT
-- Used to retrieve data from database tables.
-- SELECT is also classified as DML in some SQL references.