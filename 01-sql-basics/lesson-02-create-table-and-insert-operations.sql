-- Create a new database named practice
CREATE DATABASE practice;

-- Display all databases available on the MySQL server
SHOW DATABASES;

-- Select the practice database for subsequent operations
USE practice;

-- Display all tables inside the selected database
SHOW TABLES;


-- Create an employee table with six columns.
-- At this stage, no constraints are applied to the columns.
CREATE TABLE employee(
    FirstName VARCHAR(20),
    MiddleName VARCHAR(20),
    LastName VARCHAR(20),
    Age int,
    Salary int,
    Location VARCHAR(20)
);


-- Display the structure and data types of the employee table
DESCRIBE employee;

-- Retrieve all columns and records from the employee table
SELECT * FROM employee;

-- Insert one employee record by providing values for all columns
INSERT INTO employee VALUES('Kapil','Kumar','Sharma',28,10000,'Bangalore');

-- Insert another employee record
INSERT INTO employee VALUES('Satish','Kumar','Sharma',28,10000,'Bangalore');

-- Insert a record by specifying selected columns.
-- MiddleName is omitted, so it receives NULL because it allows NULL.
INSERT INTO employee(FirstName,LastName,Age,Salary,Location) VALUES('Rajesh','Sharma',32,20000,'Bangalore');


-- Insert multiple employee records using a single INSERT statement
INSERT INTO employee(FirstName,MiddleName,LastName,Age,Salary,Location) VALUES('Ramesh','Sharma','Reddy',30,24000,'Bangalore'),
('Suyal','Singh','Reddy',27,28000,'Bangalore');


--  Drop the existing table to recreate it with different constraints.
-- WARNING: This permanently removes the table and its records.
DROP TABLE employee;



-- NOT NULL prevents a column from accepting NULL values.
-- MiddleName is intentionally left nullable.
CREATE TABLE employee(
    FirstName VARCHAR(20) NOT NULL,
    MiddleName VARCHAR(20),
    LastName VARCHAR(20) NOT NULL,
    Age int NOT NULL,
    Salary int NOT NULL,
    Location VARCHAR(20) NOT NULL
);

--  Display the table structure and inspect its NOT NULL constraints
DESCRIBE employee;

-- Drop the table to experiment with DEFAULT values
DROP TABLE employee;



-- DEFAULT automatically supplies Bangalore when Location is omitted.
-- Location is nullable here because NOT NULL is not specified.
CREATE TABLE employee(
    FirstName VARCHAR(20) NOT NULL,
    MiddleName VARCHAR(20),
    LastName VARCHAR(20) NOT NULL,
    Age int NOT NULL,
    Salary int NOT NULL,
    Location VARCHAR(20) DEFAULT 'Bangalore'
);

-- Display the table structure and inspect its default value
DESCRIBE employee;

-- Omit Location to test whether MySQL uses its default value
INSERT INTO employee(FirstName,LastName,Age,Salary) VALUES('Karen','Sharma',32,20000);

-- Retrieve the inserted record and verify the default Location
SELECT * FROM employee;

-- Supply an explicit Location instead of using the default value
INSERT INTO employee(FirstName,LastName,Age,Salary,Location) VALUES('Rajesh','Kumar',30,30000,'Hyderabad');

-- Retrieve all records to verify the explicitly supplied Location
SELECT * FROM employee;

-- Explicitly insert NULL into Location.
-- This is allowed because Location does not have a NOT NULL constraint.
INSERT INTO employee(FirstName,LastName,Age,Salary,Location) VALUES('Virat','Kohli',28,25000,null);

-- Verify that the explicitly inserted NULL is stored
SELECT * FROM employee;

-- Drop the previous table before creating the final version
DROP TABLE employee;

-- Location cannot contain NULL.
-- If Location is omitted during insertion, Bangalore is used automatically.
CREATE TABLE employee(
    FirstName VARCHAR(20) NOT NULL,
    MiddleName VARCHAR(20),
    LastName VARCHAR(20) NOT NULL,
    Age int NOT NULL,
    Salary int NOT NULL,
    Location VARCHAR(20) NOT NULL DEFAULT 'Bangalore'
);



-- Insert an employee without specifying Location.
-- MySQL should automatically use the default value 'Bangalore'.
INSERT INTO employee(FirstName,LastName,Age,Salary)
VALUES('Arun','Kumar',29,35000);

-- Verify that the default Location was applied
SELECT * FROM employee;

-- Attempt to insert NULL into the Location column.
-- This should fail because Location has a NOT NULL constraint.
INSERT INTO employee(FirstName,LastName,Age,Salary,Location)
VALUES('Rahul','Sharma',27,30000,NULL);


