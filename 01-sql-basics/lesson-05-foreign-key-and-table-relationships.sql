-- Display all available databases in the MySQL server.
SHOW DATABASES;

-- Demonstrate how to remove an existing database.
-- Warning: DROP DATABASE removes the database and all its contents.
DROP DATABASE IF EXISTS practice;

-- Display the available databases.
SHOW DATABASES;

-- Create the demo database if it does not already exist.
CREATE DATABASE IF NOT EXISTS demo;

-- Verify that the demo database exists.
SHOW DATABASES;

-- Select the demo database for subsequent SQL operations.
USE demo;

-- Create a student table with appropriate data types,
-- primary key, unique key, NOT NULL and DEFAULT constraints.
-- CURRENT_TIMESTAMP automatically records enrollment time.
CREATE TABLE student(
    student_id INT AUTO_INCREMENT,
    f_name VARCHAR(30) NOT NULL,
    l_name VARCHAR(30) NOT NULL,
    m_name VARCHAR(30),
    email VARCHAR(254) NOT NULL,
    phone_num VARCHAR(15) NOT NULL,
    alternate_phone VARCHAR(15),
    enrollment_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    years_of_exp INT NOT NULL,
    student_company VARCHAR(30),
    batch_date VARCHAR(30) NOT NULL,
    source_of_joining VARCHAR(30) NOT NULL,
    location VARCHAR(30) NOT NULL,
    PRIMARY KEY (student_id),
    UNIQUE KEY (email)
);

-- Display the student table structure and column constraints.
DESC student;

-- Insert a single student record.
-- Student ID and enrollment timestamp are generated automatically.
INSERT INTO student (f_name,l_name,email,phone_num, years_of_exp, student_company, batch_date, source_of_joining, location) VALUES('rohit', 'Sharma', 'rohit@gmail.com', '9191919191', 6, 'walmart', '5-02-2021', 'linkedin', 'bangalore');

-- Verify the inserted student record.
SELECT * FROM student;

-- Insert multiple student records using a single INSERT statement.
INSERT INTO student (f_name,l_name,email,phone_num, years_of_exp, student_company, batch_date, source_of_joining, location) VALUES
('virat', 'kohli', 'virat@gmail.com', '9292929292', 3, 'flipkart', '5-02-2021', 'linkedin', 'hyderabad'),
('rahul', 'dravid', 'rahul@gmail.com', '9494949494', 8, 'walmart', '19-02-2021','quora' ,'chennai'),
('kapil', 'dev', 'kapil@gmail.com', '9291292292', 15, 'microsoft', '5-02-2021', 'friend', 'pune'),
('brian', 'lara', 'brian@gmail.com', '9291297292', 18, 'tcs', '5-02-2021', 'youtube', 'pune'),
('carl', 'hooper', 'carl@gmail.com', '9291297392', 20, 'wipro', '19-02-2021', 'youtube', 'pune'),
('saurabh', 'ganguly', 'saurabh@gmail.com', '9291297492', 14, 'wipro', '19-02-2021', 'google', 'chennai');

-- Retrieve all student records and their associated information.
SELECT * FROM student;

-- Retrieve selected columns containing student enrollment,
-- professional experience and location information.
SELECT student_id,enrollment_date,f_name,email,years_of_exp,student_company,batch_date,source_of_joining,location FROM student;

-- Create a courses table to store available course information.
-- The course_id column uniquely identifies each course.
CREATE TABLE courses(
    course_id INT NOT NULL,
    course_name VARCHAR(30) NOT NULL,
    course_duration_months INT NOT NULL,
    course_fee INT NOT NULL,
    PRIMARY KEY(course_id)
);

-- Display the courses table structure and column definitions.
DESC courses;

-- Insert multiple course records into the courses table.
INSERT INTO courses VALUES
(1,'big data',6,50000),
(2,'web development',3,20000),
(3,'data science',6,40000),
(4,'devops',1,10000);

-- Retrieve all available courses and their details.
SELECT * FROM courses;

-- Remove the existing student table and its records
-- to demonstrate a modified table structure.
DROP TABLE student;

-- Recreate the student table with a selected_course column.
-- Assign course ID 1 as the default selected course.
-- No foreign key constraint is defined at this stage.
CREATE TABLE student(
    student_id INT AUTO_INCREMENT,
    f_name VARCHAR(30) NOT NULL,
    l_name VARCHAR(30) NOT NULL,
    m_name VARCHAR(30),
    email VARCHAR(25) NOT NULL,
    phone_num VARCHAR(15) NOT NULL,
    alternate_phone VARCHAR(15),
    enrollment_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    selected_course INT NOT NULL DEFAULT 1,
    years_of_exp INT NOT NULL,
    student_company VARCHAR(30),
    batch_date VARCHAR(30) NOT NULL,
    source_of_joining VARCHAR(30) NOT NULL,
    location VARCHAR(30) NOT NULL,
    PRIMARY KEY (student_id),
    UNIQUE KEY (email)
);

-- Verify the newly added selected_course column.
DESC student;

-- Insert a student with an existing course ID.
-- Course ID 2 represents web development.
INSERT INTO student (f_name,l_name,email,phone_num, selected_course, years_of_exp, student_company, batch_date, source_of_joining, location) VALUES('rohit', 'Sharma', 'rohit@gmail.com', '9191919191',2, 6, 'walmart', '5-02-2021', 'linkedin', 'bangalore');

-- Verify the inserted student and selected course.
SELECT * FROM student;

-- Insert multiple students with existing course IDs.
-- Multiple students can select the same course.
INSERT INTO student (f_name,l_name,email,phone_num,selected_course, years_of_exp, student_company, batch_date, source_of_joining, location) VALUES
('virat', 'kohli', 'virat@gmail.com', '9292929292',1, 3, 'flipkart', '5-02-2021', 'linkedin', 'hyderabad'),
('rahul', 'dravid', 'rahul@gmail.com', '9494949494',3, 8, 'walmart', '19-02-2021','quora' ,'chennai'),
('kapil', 'dev', 'kapil@gmail.com', '9291292292', 1,15, 'microsoft', '5-02-2021', 'friend', 'pune'),
('brian', 'lara', 'brian@gmail.com', '9291297292', 1,18, 'tcs', '5-02-2021', 'youtube', 'pune'),
('carl', 'hooper', 'carl@gmail.com', '9291297392', 1,20, 'wipro', '19-02-2021', 'youtube', 'pune'),
('saurabh', 'ganguly', 'saurabh@gmail.com', '9291297492',1, 14, 'wipro', '19-02-2021', 'google', 'chennai');

-- Retrieve student IDs, names, enrollment dates
-- and selected course IDs.
SELECT student_id,f_name,enrollment_date,selected_course FROM student;

-- Insert a student with a nonexistent course ID.
-- Course ID 5 does not exist in the courses table.
-- Expected result: Insertion succeeds because no foreign key
INSERT INTO student (f_name,l_name,email,phone_num, selected_course, years_of_exp, student_company, batch_date, source_of_joining, location) VALUES('jasprit', 'bumrah', 'bum@gmail.com', '9191913191',5, 16, 'walmart', '10-02-2021', 'quora', 'chennai');

-- Verify that the student with the invalid course ID was inserted.
SELECT * FROM student;

-- Retrieve all available courses to confirm that course ID 5
-- does not exist in the courses table.
SELECT * FROM courses;

-- Remove the student table containing potentially invalid
-- course references before implementing the foreign key.
DROP TABLE student;

-- Recreate the student table with a named foreign key constraint.
-- The selected_course column references the course_id column
-- in the courses table.
--
-- Parent table: courses
-- Child table: student
--
-- This establishes a one-to-many relationship and enforces
-- referential integrity between the two tables.
CREATE TABLE student(
    student_id INT AUTO_INCREMENT,
    f_name VARCHAR(30) NOT NULL,
    l_name VARCHAR(30) NOT NULL,
    m_name VARCHAR(30),
    email VARCHAR(25) NOT NULL,
    phone_num VARCHAR(15) NOT NULL,
    alternate_phone VARCHAR(15),
    enrollment_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    selected_course INT NOT NULL DEFAULT 1,
    years_of_exp INT NOT NULL,
    student_company VARCHAR(30),
    batch_date VARCHAR(30) NOT NULL,
    source_of_joining VARCHAR(30) NOT NULL,
    location VARCHAR(30) NOT NULL,
    PRIMARY KEY (student_id),
    UNIQUE KEY (email),
    FOREIGN KEY(selected_course) REFERENCES courses(course_id)
);

-- Display the student table structure and key indicators.
DESC student;

-- Attempt to insert a student with a nonexistent course ID.
-- Unlike the previous experiment, this insertion is rejected
-- because the foreign key enforces referential integrity.
INSERT INTO student (f_name,l_name,email,phone_num, selected_course, years_of_exp, student_company, batch_date, source_of_joining, location) VALUES('jasprit', 'bumrah', 'bum@gmail.com', '9191913191',5, 16, 'walmart', '10-02-2021', 'quora', 'chennai');


-- Verify that the student table contains no records at this stage.
SELECT * FROM student;

-- Insert multiple students with valid course IDs.
-- Each selected_course value must reference an existing
-- course_id in the parent table.
INSERT INTO student (f_name,l_name,email,phone_num,selected_course, years_of_exp, student_company, batch_date, source_of_joining, location) VALUES
('virat', 'kohli', 'virat@gmail.com', '9292929292',1, 3, 'flipkart', '5-02-2021', 'linkedin', 'hyderabad'),
('rahul', 'dravid', 'rahul@gmail.com', '9494949494',3, 8, 'walmart', '19-02-2021','quora' ,'chennai'),
('kapil', 'dev', 'kapil@gmail.com', '9291292292', 1,15, 'microsoft', '5-02-2021', 'friend', 'pune'),
('brian', 'lara', 'brian@gmail.com', '9291297292', 1,18, 'tcs', '5-02-2021', 'youtube', 'pune'),
('carl', 'hooper', 'carl@gmail.com', '9291297392', 1,20, 'wipro', '19-02-2021', 'youtube', 'pune'),
('saurabh', 'ganguly', 'saurabh@gmail.com', '9291297492',1, 14, 'wipro', '19-02-2021', 'google', 'chennai');


-- Retrieve student enrollment details and valid course references.
SELECT student_id,enrollment_date,f_name,selected_course,email,years_of_exp,student_company,batch_date,source_of_joining,location FROM student;

-- Attempt to delete course ID 3 from the parent table.
-- Rahul is currently enrolled in this course.
-- Expected result:
-- Error 1451: Cannot delete or update a parent row.
DELETE FROM courses WHERE course_id = 3;

-- Delete course ID 4 from the parent table.
-- This operation succeeds because no student references it.
DELETE FROM courses WHERE course_id = 4;

-- Verify the remaining courses after deletion.
SELECT * FROM courses;

-- Verify that the student records remain unchanged.
SELECT * FROM student;