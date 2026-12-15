-- DAY 14: SQL FUNDAMENTALS
-- Database: student_management
-- Compatible with MySQL 8.0
-- Run this script from top to bottom in MySQL Workbench or phpMyAdmin.

-- =========================================================
-- 1. CREATE DATABASE (DDL)
-- =========================================================
CREATE DATABASE IF NOT EXISTS student_management;
USE student_management;

-- =========================================================
-- 2. CREATE TABLES (CREATE)
-- =========================================================
CREATE TABLE IF NOT EXISTS students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    mobile_no VARCHAR(15),
    admission_date DATE NOT NULL
);

CREATE TABLE IF NOT EXISTS courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    course_code VARCHAR(20) NOT NULL UNIQUE,
    duration_months INT NOT NULL,
    fees DECIMAL(10,2) NOT NULL
);

CREATE TABLE IF NOT EXISTS enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Active',
    CONSTRAINT fk_enrollment_student
        FOREIGN KEY (student_id) REFERENCES students(student_id),
    CONSTRAINT fk_enrollment_course
        FOREIGN KEY (course_id) REFERENCES courses(course_id),
    CONSTRAINT uq_student_course UNIQUE (student_id, course_id)
);

-- =========================================================
-- 3. ALTER TABLE (DDL)
-- Add a column to an existing table.
-- Run only once. If it already exists, MySQL may report a
-- duplicate-column error; the rest of the script is unaffected.
-- =========================================================
ALTER TABLE students
ADD COLUMN city VARCHAR(50);

-- =========================================================
-- 4. INSERT RECORDS (DML)
-- ON DUPLICATE KEY UPDATE keeps this sample section reusable.
-- =========================================================
INSERT INTO students
(first_name, last_name, email, mobile_no, admission_date, city)
VALUES
('Aarav', 'Sharma', 'aarav@example.com', '9876543210', '2026-06-15', 'Pune'),
('Priya', 'Patil', 'priya@example.com', '9876543211', '2026-06-16', 'Mumbai'),
('Rohan', 'Deshmukh', 'rohan@example.com', '9876543212', '2026-06-17', 'Pune'),
('Sneha', 'Kulkarni', 'sneha@example.com', '9876543213', '2026-06-18', 'Nashik')
ON DUPLICATE KEY UPDATE
    first_name = VALUES(first_name),
    last_name = VALUES(last_name),
    mobile_no = VALUES(mobile_no),
    city = VALUES(city);

INSERT INTO courses (course_name, course_code, duration_months, fees)
VALUES
('Java Full Stack Development', 'JFS101', 6, 25000.00),
('Python Programming', 'PY102', 3, 12000.00),
('Web Development', 'WD103', 4, 15000.00)
ON DUPLICATE KEY UPDATE
    course_name = VALUES(course_name),
    duration_months = VALUES(duration_months),
    fees = VALUES(fees);

-- Connect students to courses using their IDs.
-- These sample IDs assume this is the first time these tables
-- have been populated. Check SELECT results if your database
-- already contains other records.
INSERT INTO enrollments (student_id, course_id, enrollment_date, status)
VALUES
(1, 1, '2026-06-20', 'Active'),
(1, 3, '2026-06-21', 'Active'),
(2, 2, '2026-06-22', 'Active'),
(3, 1, '2026-06-23', 'Active')
ON DUPLICATE KEY UPDATE
    enrollment_date = VALUES(enrollment_date),
    status = VALUES(status);

-- =========================================================
-- 5. SELECT: RETRIEVE RECORDS
-- =========================================================
SELECT * FROM students;
SELECT * FROM courses;
SELECT * FROM enrollments;

-- Select only particular columns.
SELECT first_name, last_name, email
FROM students;

-- =========================================================
-- 6. WHERE: FILTER RECORDS
-- =========================================================
SELECT * FROM students
WHERE city = 'Pune';

SELECT * FROM courses
WHERE fees > 14000;

SELECT * FROM students
WHERE first_name LIKE 'A%';

SELECT * FROM students
WHERE city IN ('Pune', 'Mumbai');

-- =========================================================
-- 7. ORDER BY AND LIMIT
-- =========================================================
SELECT * FROM students
ORDER BY first_name ASC;

SELECT * FROM courses
ORDER BY fees DESC;

SELECT * FROM students
ORDER BY admission_date DESC
LIMIT 2;

-- =========================================================
-- 8. UPDATE: MODIFY A SELECTED RECORD
-- =========================================================
UPDATE students
SET mobile_no = '9000011111',
    city = 'Pune'
WHERE student_id = 1;

-- Verify the update.
SELECT * FROM students WHERE student_id = 1;

-- =========================================================
-- 9. DELETE: REMOVE A SELECTED RECORD
-- The example deletes one enrollment only.
-- It does not delete the student or course.
-- =========================================================
DELETE FROM enrollments
WHERE enrollment_id = 4;

-- Verify the delete.
SELECT * FROM enrollments;

-- =========================================================
-- 10. JOIN: VIEW RELATED STUDENT AND COURSE DATA
-- =========================================================
SELECT
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    c.course_name,
    e.enrollment_date,
    e.status
FROM enrollments e
INNER JOIN students s ON e.student_id = s.student_id
INNER JOIN courses c ON e.course_id = c.course_id
ORDER BY student_name;

-- =========================================================
-- 11. DROP: DEMONSTRATION ONLY
-- Create and remove a temporary practice table.
-- The main student_management tables are not dropped.
-- =========================================================
CREATE TABLE IF NOT EXISTS sql_practice_temp (
    temp_id INT PRIMARY KEY,
    note VARCHAR(100)
);

DROP TABLE sql_practice_temp;

-- END OF DAY 14 PRACTICE
