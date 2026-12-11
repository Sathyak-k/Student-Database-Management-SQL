-- SQL PROJECT: STUDENT DATABASE MANAGEMENT SYSTEM
-- Purpose: Demonstrates database creation, table relationships, data entry,
-- filtering, sorting, aggregate functions, joins, subqueries, and a view.
-- SQL dialect: MySQL 8.0+

CREATE DATABASE IF NOT EXISTS student_management;
USE student_management;

-- 1. Create tables
CREATE TABLE IF NOT EXISTS Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS Students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    department_id INT,
    age INT,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

CREATE TABLE IF NOT EXISTS Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

CREATE TABLE IF NOT EXISTS Enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    marks DECIMAL(5,2),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

-- 2. Insert sample records
INSERT INTO Departments VALUES
(1, 'Computer Science'),
(2, 'Artificial Intelligence'),
(3, 'Information Technology');

INSERT INTO Students VALUES
(101, 'Arun Kumar', 'arun@example.com', 1, 20),
(102, 'Priya S', 'priya@example.com', 2, 21),
(103, 'Kavin R', 'kavin@example.com', 1, 20),
(104, 'Meena P', 'meena@example.com', 3, 22),
(105, 'Rahul M', 'rahul@example.com', 2, 21);

INSERT INTO Courses VALUES
(201, 'Database Management Systems', 1),
(202, 'Python Programming', 2),
(203, 'Computer Networks', 1),
(204, 'Data Analytics', 3);

INSERT INTO Enrollments VALUES
(1, 101, 201, 86),
(2, 101, 203, 78),
(3, 102, 202, 92),
(4, 103, 201, 74),
(5, 104, 204, 88),
(6, 105, 202, 81);

-- 3. Basic SELECT and filtering
SELECT * FROM Students;

SELECT student_name, age
FROM Students
WHERE age >= 21;

-- 4. Sorting and removing duplicate values
SELECT * FROM Students
ORDER BY student_name ASC;

SELECT DISTINCT age
FROM Students;

-- 5. Update and delete examples
UPDATE Students
SET age = 22
WHERE student_id = 105;

-- Example DELETE statement (commented to preserve the sample data):
-- DELETE FROM Students WHERE student_id = 105;

-- 6. Aggregate functions
SELECT
    COUNT(*) AS total_students,
    AVG(age) AS average_age,
    MIN(age) AS youngest_age,
    MAX(age) AS oldest_age
FROM Students;

-- 7. GROUP BY and HAVING
SELECT department_id, COUNT(*) AS student_count
FROM Students
GROUP BY department_id
HAVING COUNT(*) >= 1;

-- 8. INNER JOIN: students with their department names
SELECT
    s.student_id,
    s.student_name,
    d.department_name
FROM Students AS s
INNER JOIN Departments AS d
    ON s.department_id = d.department_id;

-- 9. Multiple JOINs: student course details and marks
SELECT
    s.student_name,
    c.course_name,
    e.marks
FROM Enrollments AS e
INNER JOIN Students AS s ON e.student_id = s.student_id
INNER JOIN Courses AS c ON e.course_id = c.course_id
ORDER BY s.student_name;

-- 10. LEFT JOIN: list all students, including those without enrollments
SELECT
    s.student_name,
    e.course_id,
    e.marks
FROM Students AS s
LEFT JOIN Enrollments AS e
    ON s.student_id = e.student_id;

-- 11. Subquery: students scoring above the overall average
SELECT s.student_name, e.marks
FROM Students AS s
INNER JOIN Enrollments AS e
    ON s.student_id = e.student_id
WHERE e.marks > (SELECT AVG(marks) FROM Enrollments);

-- 12. Find the highest mark
SELECT s.student_name, c.course_name, e.marks
FROM Enrollments AS e
INNER JOIN Students AS s ON e.student_id = s.student_id
INNER JOIN Courses AS c ON e.course_id = c.course_id
WHERE e.marks = (SELECT MAX(marks) FROM Enrollments);

-- 13. Create a view for reusable student performance information
CREATE OR REPLACE VIEW Student_Performance AS
SELECT
    s.student_id,
    s.student_name,
    c.course_name,
    e.marks
FROM Enrollments AS e
INNER JOIN Students AS s ON e.student_id = s.student_id
INNER JOIN Courses AS c ON e.course_id = c.course_id;

-- View the result
SELECT * FROM Student_Performance;

-- PROJECT SUMMARY:
-- This project demonstrates how SQL can be used to create and manage a
-- relational database, maintain relationships with primary and foreign keys,
-- retrieve information, analyze marks, and combine data from multiple tables.
