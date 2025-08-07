-- =====================================
-- Student Course Registration System
-- =====================================

-- Drop tables if already exist
DROP TABLE IF EXISTS Enrollments;
DROP TABLE IF EXISTS Students;
DROP TABLE IF EXISTS Courses;

-- Create Students Table
CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    age INT
);

-- Create Courses Table
CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    credits INT
);

-- Create Enrollments Table (relationship between students and courses)
CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

-- Insert Sample Students
INSERT INTO Students VALUES (1, 'Alice', 'alice@example.com', 20);
INSERT INTO Students VALUES (2, 'Bob', 'bob@example.com', 21);
INSERT INTO Students VALUES (3, 'Charlie', 'charlie@example.com', 22);

-- Insert Sample Courses
INSERT INTO Courses VALUES (101, 'DBMS', 4);
INSERT INTO Courses VALUES (102, 'OOPs in Java', 3);
INSERT INTO Courses VALUES (103, 'Web Development', 5);

-- Insert Sample Enrollments
INSERT INTO Enrollments (student_id, course_id, enrollment_date) VALUES (1, 101, '2025-08-01');
INSERT INTO Enrollments (student_id, course_id, enrollment_date) VALUES (2, 102, '2025-08-02');
INSERT INTO Enrollments (student_id, course_id, enrollment_date) VALUES (3, 101, '2025-08-03');
INSERT INTO Enrollments (student_id, course_id, enrollment_date) VALUES (1, 103, '2025-08-04');

-- =====================================
-- Useful Queries
-- =====================================

-- 1. Show all students
SELECT * FROM Students;

-- 2. Show all courses
SELECT * FROM Courses;

-- 3. Show all enrollments with student and course names
SELECT e.enrollment_id, s.name AS student_name, c.course_name, e.enrollment_date
FROM Enrollments e
JOIN Students s ON e.student_id = s.student_id
JOIN Courses c ON e.course_id = c.course_id;

-- 4. Show how many students are enrolled in each course
SELECT c.course_name, COUNT(e.student_id) AS total_enrolled
FROM Courses c
LEFT JOIN Enrollments e ON c.course_id = e.course_id
GROUP BY c.course_name;

-- 5. Show all courses a student is enrolled in
SELECT s.name AS student_name, c.course_name
FROM Enrollments e
JOIN Students s ON e.student_id = s.student_id
JOIN Courses c ON e.course_id = c.course_id
WHERE s.name = 'Alice';

-- 6. Show students who are not enrolled in any course
SELECT s.name
FROM Students s
LEFT JOIN Enrollments e ON s.student_id = e.student_id
WHERE e.student_id IS NULL;

-- =====================================
-- Project Write-up (for documentation)
-- =====================================
-- Project Title: Student Course Registration System

-- In this project, I created a relational database using SQL to manage a student-course registration system.
-- The database includes three tables: Students, Courses, and Enrollments.
-- These are normalized to ensure data integrity and prevent redundancy.

-- The Students table stores student information including name, email, and age.
-- The Courses table stores course details like name and credits.
-- The Enrollments table serves as a junction table that connects students with the courses they register for,
-- along with an enrollment date.

-- I used SQL’s DDL commands to design and build these tables with proper keys and constraints.
-- I also used DML statements to insert meaningful sample data into each table.
-- Through SELECT queries and JOIN operations, I extracted valuable insights such as the list of enrolled students,
-- course-wise student count, and students not enrolled in any courses.

-- This project demonstrates core SQL skills including table creation, foreign key relationships,
-- data insertion, and complex queries using joins and aggregate functions.
-- It reflects real-world scenarios where relational database design is crucial for managing entities and their associations efficiently.
