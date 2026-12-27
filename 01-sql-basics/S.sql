
SHOW DATABASES;

DROP DATABASE IF EXISTS practice;

SHOW DATABASES;

CREATE DATABASE demo;

SHOW DATABASES;

USE demo;

CREATE TABLE student(
    student_id INT AUTO_INCREMENT,
    f_name VARCHAR(30) NOT NULL,
    l_name VARCHAR(30) NOT NULL,
    m_name VARCHAR(30),
    email VARCHAR(25) NOT NULL,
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

DESC student;


INSERT INTO student (f_name,l_name,email,phone_num, years_of_exp, student_company, batch_date, source_of_joining, location) VALUES('rohit', 'Sharma', 'rohit@gmail.com', '9191919191', 6, 'walmart', '5-02-2021', 'linkedin', 'bangalore');

SELECT * FROM student;


INSERT INTO student (f_name,l_name,email,phone_num, years_of_exp, student_company, batch_date, source_of_joining, location) VALUES
('virat', 'kohli', 'virat@gmail.com', '9292929292', 3, 'flipkart', '5-02-2021', 'linkedin', 'hyderabad'),
('rahul', 'dravid', 'rahul@gmail.com', '9494949494', 8, 'walmart', '19-02-2021','quora' ,'chennai'),
('kapil', 'dev', 'kapil@gmail.com', '9291292292', 15, 'microsoft', '5-02-2021', 'friend', 'pune'),
('brian', 'lara', 'brian@gmail.com', '9291297292', 18, 'tcs', '5-02-2021', 'youtube', 'pune'),
('carl', 'hooper', 'carl@gmail.com', '9291297392', 20, 'wipro', '19-02-2021', 'youtube', 'pune'),
('saurabh', 'ganguly', 'saurabh@gmail.com', '9291297492', 14, 'wipro', '19-02-2021', 'google', 'chennai');

SELECT * FROM student;

SELECT student_id,enrollment_date,f_name,email,years_of_exp,student_company,batch_date,source_of_joining,location FROM student;

CREATE TABLE courses(
    course_id INT NOT NULL,
    course_name VARCHAR(30) NOT NULL,
    course_duration_months INT NOT NULL,
    course_fee INT NOT NULL,
    PRIMARY KEY(course_id)
);

DESC courses;

INSERT INTO courses VALUES
(1,'big data',6,50000),
(2,'web development',3,20000),
(3,'data science',6,40000),
(4,'devops',1,10000);

SELECT * FROM courses;

DROP TABLE student;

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

