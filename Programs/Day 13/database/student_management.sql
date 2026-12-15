-- Day 13: Student Management Database
-- MySQL 8.0 compatible. Run this script in MySQL Workbench or phpMyAdmin.

CREATE DATABASE IF NOT EXISTS student_management;
USE student_management;

-- One student can have multiple enrollments.
CREATE TABLE IF NOT EXISTS students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    mobile_no VARCHAR(15),
    admission_date DATE NOT NULL
);

-- One course can have multiple enrollments.
CREATE TABLE IF NOT EXISTS courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    course_code VARCHAR(20) NOT NULL UNIQUE,
    duration_months INT NOT NULL,
    fees DECIMAL(10,2) NOT NULL
);

-- Junction table: resolves the many-to-many relationship.
-- A student can enroll in many courses and a course can have many students.
CREATE TABLE IF NOT EXISTS enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Active',
    CONSTRAINT fk_enrollments_student
        FOREIGN KEY (student_id) REFERENCES students(student_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_enrollments_course
        FOREIGN KEY (course_id) REFERENCES courses(course_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT uq_student_course UNIQUE (student_id, course_id)
);

-- Sample records
INSERT INTO students (first_name, last_name, email, mobile_no, admission_date)
VALUES
('Aarav', 'Sharma', 'aarav@example.com', '9876543210', '2026-06-15'),
('Priya', 'Patil', 'priya@example.com', '9876543211', '2026-06-16'),
('Rohan', 'Deshmukh', 'rohan@example.com', '9876543212', '2026-06-17');

INSERT INTO courses (course_name, course_code, duration_months, fees)
VALUES
('Java Full Stack Development', 'JFS101', 6, 25000.00),
('Python Programming', 'PY102', 3, 12000.00),
('Web Development', 'WD103', 4, 15000.00);

INSERT INTO enrollments (student_id, course_id, enrollment_date, status)
VALUES
(1, 1, '2026-06-20', 'Active'),
(1, 3, '2026-06-21', 'Active'),
(2, 2, '2026-06-22', 'Active'),
(3, 1, '2026-06-23', 'Active');

-- Useful practice queries
SELECT * FROM students;
SELECT * FROM courses;
SELECT * FROM enrollments;

-- Show each student with the courses they are enrolled in.
SELECT
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    c.course_name,
    e.enrollment_date,
    e.status
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id
ORDER BY s.student_id;

-- Count enrolled students for each course.
SELECT
    c.course_name,
    COUNT(e.student_id) AS total_students
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name;
