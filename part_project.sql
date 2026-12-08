
-- ==========================================
-- SQL PART PROJECT
-- COLLEGE MANAGEMENT SYSTEM
-- ==========================================

-- STEP 1: CREATE DATABASE

CREATE DATABASE College_Management;

USE College_Management;


-- ==========================================
-- STEP 2: CREATE DEPARTMENTS TABLE
-- ==========================================

CREATE TABLE Departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL UNIQUE,
    location VARCHAR(100) NOT NULL
);


-- ==========================================
-- STEP 3: CREATE STUDENTS TABLE
-- ==========================================

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    age INT,
    gender VARCHAR(10),
    city VARCHAR(100),
    marks INT,
    dept_id INT,
    FOREIGN KEY (dept_id)
        REFERENCES Departments(dept_id)
);


-- ==========================================
-- STEP 4: CREATE COURSES TABLE
-- ==========================================

CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    dept_id INT,
    FOREIGN KEY (dept_id)
        REFERENCES Departments(dept_id)
);


-- ==========================================
-- STEP 5: CREATE ENROLLMENTS TABLE
-- ==========================================

CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    status VARCHAR(20) DEFAULT 'Active',

    FOREIGN KEY (student_id)
        REFERENCES Students(student_id),

    FOREIGN KEY (course_id)
        REFERENCES Courses(course_id),

    UNIQUE (student_id, course_id)
);


-- ==========================================
-- STEP 6: INSERT DEPARTMENT RECORDS
-- ==========================================

INSERT INTO Departments
(dept_id, dept_name, location)
VALUES
(1, 'Computer Science', 'Calicut'),
(2, 'Commerce', 'Kannur'),
(3, 'Mathematics', 'Kochi'),
(4, 'Management', 'Thrissur'),
(5, 'Statistics', 'Calicut'),
(6, 'Economics', 'Kozhikode');


-- ==========================================
-- STEP 7: INSERT STUDENT RECORDS
-- ==========================================

INSERT INTO Students
(student_id, student_name, age, gender, city, marks, dept_id)
VALUES
(101, 'Arjun', 21, 'Male', 'Calicut', 85, 1),
(102, 'Meera', 22, 'Female', 'Kochi', 92, 1),
(103, 'Rahul', 20, 'Male', 'Kannur', 67, 2),
(104, 'Anjali', 21, 'Female', 'Thrissur', 78, 2),
(105, 'Fahad', 23, 'Male', 'Malappuram', 55, 3),
(106, 'Sneha', 22, 'Female', 'Calicut', 88, 1),
(107, 'Nikhil', 20, 'Male', 'Kochi', 73, 4),
(108, 'Diya', 21, 'Female', 'Kannur', 95, 5),
(109, 'Akhil', 22, 'Male', 'Kozhikode', 45, 3),
(110, 'Riya', 20, 'Female', 'Calicut', 81, 2),
(111, 'Vishnu', 23, 'Male', 'Thrissur', 62, 4),
(112, 'Amaya', 21, 'Female', 'Kochi', 89, 5),
(113, 'Kiran', 22, 'Male', 'Kannur', 76, 6),
(114, 'Neha', 20, 'Female', 'Malappuram', 69, 6),
(115, 'Sameer', 23, 'Male', 'Calicut', 91, 1),
(116, 'Isha', 21, 'Female', 'Kochi', 84, 2);


-- ==========================================
-- STEP 8: INSERT COURSE RECORDS
-- ==========================================

INSERT INTO Courses
(course_id, course_name, dept_id)
VALUES
(201, 'Python', 1),
(202, 'SQL', 1),
(203, 'Accounting', 2),
(204, 'Business Studies', 2),
(205, 'Statistics', 5),
(206, 'Calculus', 3),
(207, 'Marketing', 4),
(208, 'Data Analytics', 1),
(209, 'Economics', 6),
(210, 'Physics', NULL);


-- ==========================================
-- STEP 9: INSERT ENROLLMENT RECORDS
-- ==========================================

INSERT INTO Enrollments
(enrollment_id, student_id, course_id, enrollment_date, status)
VALUES
(301, 101, 201, '2026-01-05', 'Active'),
(302, 101, 202, '2026-01-06', 'Active'),
(303, 102, 208, '2026-01-07', 'Active'),
(304, 103, 203, '2026-01-08', 'Active'),
(305, 104, 204, '2026-01-09', 'Active'),
(306, 105, 206, '2026-01-10', 'Completed'),
(307, 106, 201, '2026-01-11', 'Active'),
(308, 106, 202, '2026-01-12', 'Active'),
(309, 107, 207, '2026-01-13', 'Active'),
(310, 108, 205, '2026-01-14', 'Active'),
(311, 109, 206, '2026-01-15', 'Completed'),
(312, 110, 203, '2026-01-16', 'Active'),
(313, 111, 207, '2026-01-17', 'Active'),
(314, 112, 205, '2026-01-18', 'Active'),
(315, 113, 209, '2026-01-19', 'Active'),
(316, 114, 209, '2026-01-20', 'Completed'),
(317, 115, 208, '2026-01-21', 'Active'),
(318, 102, 201, '2026-01-22', 'Active'),
(319, 103, 204, '2026-01-23', 'Active'),
(320, 108, 208, '2026-01-24', 'Active'),
(321, 116, 208, '2026-01-30', 'Active');


-- ==========================================
-- STEP 10: VERIFY THE DATABASE
-- ==========================================

SHOW TABLES;

SELECT * FROM Departments;

SELECT * FROM Students;

SELECT * FROM Courses;

SELECT * FROM Enrollments;
update students set city="wayanad" where student_name="arjun";
set sql_safe_updates=0;
update students set marks=72 where student_name="fahad";
update enrollments set status="completed" where student_id=103;
delete from enrollments where enrollment_id=321;
insert into students (student_id,student_name,age,gender,city,marks,dept_id) values(117,"Adithya",22,"female","kannur",86,1);
alter table students add column email varchar(100);
alter table students modify column age tinyint;
alter table departments rename column location to campus_location;
alter table students modify column email varchar (100) unique;
create table student_backup as select* from students;
select * from student_backup;
select * from students where marks>75;
select student_name,marks from students where marks>80 and gender="female";
select dept_id, avg(marks) from students group by dept_id;
select dept_id ,avg(marks) from students where  marks>75 group by dept_id;
select * from students order by marks desc;
select student_name,dept_id from students;
select students.student_name,departments. dept_name from students join departments on students. dept_id=departments.dept_id;
SELECT Departments.Dept_Name, Courses.Course_Name
FROM Departments
LEFT JOIN Courses
ON Departments.Dept_ID = Courses.Dept_ID
UNION
SELECT Departments.Dept_Name, Courses.Course_Name
FROM Departments
RIGHT JOIN Courses
ON Departments.Dept_ID = Courses.Dept_ID;
select * from students where marks>(select avg(marks) from students);
truncate table student_backup;
drop table student_backup;
select * from student_backup;





