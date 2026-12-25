-- Display all available databases in MySQL.
SHOW DATABASES;

-- Select the practice database for the following operations.
USE practice;

-- Remove the existing practice table to avoid table creation conflicts.
DROP TABLE IF EXISTS employee;


-- Create an employee table without a primary key to demonstrate duplicate ID values.
CREATE TABLE employee(
    id INT,
    FirstName VARCHAR(20) NOT NULL,
    MiddleName VARCHAR(20),
    LastName VARCHAR(20) NOT NULL,
    Age INT NOT NULL,
    Salary INT NOT NULL,
    Location VARCHAR(20) NOT NULL DEFAULT 'Bangalore'
    );

-- Display the table structure and column constraints.
DESC employee;

-- Insert an employee record with an explicitly specified ID.
INSERT INTO employee(id,FirstName,LastName,Age,Salary) VALUES
(1,'Rajesh','Sharma',28,10000);

-- Insert a duplicate employee ID to demonstrate the absence of a uniqueness constraint.
INSERT INTO employee(id,FirstName,LastName,Age,Salary) VALUES
(1,'Rajesh','Sharma',28,10000);

-- Retrieve all employee records to verify that duplicate IDs are allowed.
SELECT * FROM employee;

-- Remove the table to recreate it with a primary key constraint.
DROP TABLE employee;


-- Create an employee table with a primary key to uniquely identify each record.
CREATE TABLE employee(
    id INT PRIMARY KEY,
    FirstName VARCHAR(20) NOT NULL,
    MiddleName VARCHAR(20),
    LastName VARCHAR(20) NOT NULL,
    Age INT NOT NULL,
    Salary INT NOT NULL,
    Location VARCHAR(20) NOT NULL DEFAULT 'Bangalore'
    );

-- Verify the primary key constraint in the table structure.
DESC employee;

-- Insert an employee record with a valid primary key value.
INSERT INTO employee(id,FirstName,LastName,Age,Salary) VALUES
(1,'Rajesh','Sharma',28,10000);

-- Attempt to insert a duplicate primary key value (expected to fail).
INSERT INTO employee(id,FirstName,LastName,Age,Salary) VALUES
(1,'Rajesh','Sharma',28,10000);

-- Attempt to insert a record without specifying the primary key value.
-- Expected to fail under strict SQL mode because the ID has no default value.
INSERT INTO employee(FirstName,LastName,Age,Salary) VALUES
('Rajesh','Sharma',28,10000);

-- Remove the table to demonstrate automatic primary key generation.
DROP TABLE employee;


-- Create an employee table with an auto-incrementing primary key.
CREATE TABLE employee(
    id INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(20) NOT NULL,
    MiddleName VARCHAR(20),
    LastName VARCHAR(20) NOT NULL,
    Age INT NOT NULL,
    Salary INT NOT NULL,
    Location VARCHAR(20) NOT NULL DEFAULT 'Bangalore'
    );

-- Verify the primary key and AUTO_INCREMENT attributes.
DESC employee;

-- Insert an employee record without specifying an ID to demonstrate automatic ID generation.
INSERT INTO employee(FirstName,LastName,Age,Salary) VALUES
('Rajesh','Sharma',28,10000);

-- Insert another employee record to demonstrate automatic incrementing of the ID.
INSERT INTO employee(FirstName,LastName,Age,Salary) VALUES
('Kapil','Sharma',28,10000);

-- Retrieve all employee records to verify the automatically generated IDs.
SELECT * FROM employee;

-- Remove the table to demonstrate the UNIQUE KEY constraint.
DROP TABLE employee;


-- Create an employee table with a nullable unique key to prevent duplicate non-NULL IDs.
CREATE TABLE employee(
    id INT UNIQUE KEY,
    FirstName VARCHAR(20),
    LastName VARCHAR(20),
    Age INT NOT NULL
);

-- Verify the unique key constraint in the table structure.
DESC employee;

-- Insert an employee record with a valid unique ID.
INSERT INTO employee VALUES(1,'Kapil','Sharma',20);

-- Attempt to insert a duplicate unique key value (expected to fail).
INSERT INTO employee VALUES(1,'Kapil','Sharma',20);

-- Insert a NULL value to demonstrate that a nullable unique key permits NULL.
INSERT INTO employee VALUES(null,'Kapil','Sharma',20);

-- Insert another NULL value to demonstrate that MySQL permits multiple NULL values in a nullable unique key.
INSERT INTO employee VALUES(NULL,'Rahul','Kumar',25);

-- Retrieve all employee records to verify the behavior of the unique key constraint.
SELECT * FROM employee;