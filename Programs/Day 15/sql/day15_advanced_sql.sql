-- Day 15: Advanced SQL Practice
-- Database: student_management
-- Compatible with MySQL 8.0+
--
-- Prerequisite:
-- Run the Day 13/Day 14 Student Management database setup first.
-- Expected tables:
-- students(student_id, first_name, last_name, email, mobile_no, admission_date, city)
-- courses(course_id, course_name, course_code, duration_months, fees)
-- enrollments(enrollment_id, student_id, course_id, enrollment_date, status)

USE student_management;

-- =========================================================
-- 1. AGGREGATE FUNCTIONS: COUNT, SUM, AVG, MIN, MAX
-- =========================================================

-- Q1. Count all students.
SELECT COUNT(*) AS total_students
FROM students;

-- Q2. Count all available courses.
SELECT COUNT(*) AS total_courses
FROM courses;

-- Q3. Find the total fees of all courses.
SELECT SUM(fees) AS total_course_fees
FROM courses;

-- Q4. Find the average course fee.
SELECT AVG(fees) AS average_course_fee
FROM courses;

-- Q5. Find the lowest and highest course fees.
SELECT MIN(fees) AS minimum_course_fee,
       MAX(fees) AS maximum_course_fee
FROM courses;

-- Q6. Count active enrollments.
SELECT COUNT(*) AS active_enrollments
FROM enrollments
WHERE status = 'Active';


-- =========================================================
-- 2. GROUP BY AND HAVING
-- =========================================================

-- Q7. Count students in each city.
SELECT city, COUNT(*) AS student_count
FROM students
GROUP BY city
ORDER BY student_count DESC;

-- Q8. Find the number of enrollments in each course.
SELECT c.course_name, COUNT(e.enrollment_id) AS enrollment_count
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
ORDER BY enrollment_count DESC;

-- Q9. Show only courses having more than one enrollment.
-- HAVING filters groups after GROUP BY.
SELECT c.course_name, COUNT(e.enrollment_id) AS enrollment_count
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
HAVING COUNT(e.enrollment_id) > 1;

-- Q10. Find average course fee by course duration.
SELECT duration_months, AVG(fees) AS average_fee
FROM courses
GROUP BY duration_months
HAVING AVG(fees) >= 1000;


-- =========================================================
-- 3. JOINS
-- =========================================================

-- Q11. INNER JOIN: students with their enrolled courses.
SELECT s.student_id,
       CONCAT(s.first_name, ' ', s.last_name) AS student_name,
       c.course_name,
       e.enrollment_date,
       e.status
FROM students s
INNER JOIN enrollments e ON s.student_id = e.student_id
INNER JOIN courses c ON e.course_id = c.course_id
ORDER BY s.student_id;

-- Q12. LEFT JOIN: show every student, including students
-- who do not have an enrollment.
SELECT s.student_id,
       CONCAT(s.first_name, ' ', s.last_name) AS student_name,
       c.course_name
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
LEFT JOIN courses c ON e.course_id = c.course_id
ORDER BY s.student_id;

-- Q13. RIGHT JOIN: show every course, including courses
-- that do not have any enrollment.
SELECT c.course_name, e.enrollment_id, e.status
FROM enrollments e
RIGHT JOIN courses c ON e.course_id = c.course_id
ORDER BY c.course_id;

-- Q14. Self-contained relationship view using all three tables.
SELECT s.email, c.course_code, e.status
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id;


-- =========================================================
-- 4. SUBQUERIES
-- =========================================================

-- Q15. Find courses whose fees are above the average course fee.
SELECT course_name, fees
FROM courses
WHERE fees > (SELECT AVG(fees) FROM courses);

-- Q16. Find students who have at least one enrollment.
SELECT student_id, first_name, last_name
FROM students
WHERE student_id IN (
    SELECT student_id
    FROM enrollments
);

-- Q17. Find courses that have no enrollments.
SELECT course_id, course_name
FROM courses
WHERE course_id NOT IN (
    SELECT course_id
    FROM enrollments
    WHERE course_id IS NOT NULL
);

-- Q18. Find the student(s) with the earliest admission date.
SELECT student_id, first_name, last_name, admission_date
FROM students
WHERE admission_date = (
    SELECT MIN(admission_date)
    FROM students
);


-- =========================================================
-- 5. RELATIONSHIPS BETWEEN TABLES
-- =========================================================

-- Inspect table structures and constraints.
DESCRIBE students;
DESCRIBE courses;
DESCRIBE enrollments;

-- View foreign-key relationships declared in this database.
SELECT TABLE_NAME, COLUMN_NAME, CONSTRAINT_NAME,
       REFERENCED_TABLE_NAME, REFERENCED_COLUMN_NAME
FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = DATABASE()
  AND REFERENCED_TABLE_NAME IS NOT NULL
ORDER BY TABLE_NAME, COLUMN_NAME;


-- =========================================================
-- 6. INDEX BASICS
-- =========================================================

-- An index can speed up searches on frequently filtered columns.
-- The email column should already be UNIQUE in the earlier schema,
-- and MySQL creates an index for a UNIQUE constraint.
-- This example adds an index on city for city-based searches.
-- If this script is run again, MySQL may report that the index exists.
CREATE INDEX idx_students_city ON students(city);

-- Query that can benefit from the city index.
SELECT student_id, first_name, last_name, city
FROM students
WHERE city = 'Pune';

-- See indexes on the students table.
SHOW INDEX FROM students;

-- Optional: remove the practice index if you want to repeat this section.
-- DROP INDEX idx_students_city ON students;


-- =========================================================
-- 7. NORMALIZATION FUNDAMENTALS / DUPLICATE DATA CHECK
-- =========================================================

-- Q19. Look for duplicate email addresses.
-- The email column should be UNIQUE, so this query should return no rows
-- if the schema and data were created correctly.
SELECT email, COUNT(*) AS occurrences
FROM students
GROUP BY email
HAVING COUNT(*) > 1;

-- Q20. Look for duplicate course codes.
SELECT course_code, COUNT(*) AS occurrences
FROM courses
GROUP BY course_code
HAVING COUNT(*) > 1;

-- Q21. Look for repeated student-course pairs.
-- A student should normally have only one enrollment row per course.
SELECT student_id, course_id, COUNT(*) AS occurrences
FROM enrollments
GROUP BY student_id, course_id
HAVING COUNT(*) > 1;

-- Normalization review:
-- 1NF: store one value per column; avoid lists in a single field.
-- 2NF: every non-key attribute depends on the whole primary key.
-- 3NF: non-key attributes should not depend on other non-key attributes.
--
-- In this design:
-- students stores student details once.
-- courses stores course details once.
-- enrollments connects students and courses using foreign keys.
-- This avoids repeating student names and course names in every enrollment.


-- =========================================================
-- 8. EXTRA PRACTICE / CHALLENGE QUESTIONS
-- =========================================================

-- Challenge A: Find the number of students enrolled in each city.
SELECT s.city, COUNT(DISTINCT s.student_id) AS enrolled_students
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
GROUP BY s.city
ORDER BY enrolled_students DESC;

-- Challenge B: Find students enrolled in courses costing more than 1000.
SELECT DISTINCT s.student_id, s.first_name, s.last_name
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id
WHERE c.fees > 1000;

-- Challenge C: Show each course with its average enrollment status is not numeric,
-- so count active enrollments instead.
SELECT c.course_name,
       SUM(CASE WHEN e.status = 'Active' THEN 1 ELSE 0 END) AS active_count
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name;
