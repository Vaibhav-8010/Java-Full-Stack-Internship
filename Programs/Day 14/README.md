# Day 14 – SQL Fundamentals

A beginner-friendly MySQL practice project for the Student Management database.

## Task sheet coverage

This project covers the Day 14 topics and tasks:
- Introduction to SQL
- `CREATE`, `ALTER`, and `DROP`
- `INSERT`, `UPDATE`, and `DELETE`
- `SELECT`
- `WHERE`, `ORDER BY`, and `LIMIT`
- Filtering records
- Constraints
- Primary and foreign keys
- Creating tables, inserting student/course records, retrieving/filtering records, updating information, and deleting selected records.

## Files

```text
Day14_SQL_Fundamentals/
├── sql/
│   └── day14_student_management.sql
└── README.md
```

## Database tables

The SQL script creates a database named `student_management` with three related tables.

### 1. students
| Column | Purpose |
|---|---|
| student_id | Primary key; unique student number |
| first_name | Student first name |
| last_name | Student last name |
| email | Unique email address |
| mobile_no | Contact number |
| admission_date | Admission date |
| city | Student city; added using ALTER TABLE |

### 2. courses
| Column | Purpose |
|---|---|
| course_id | Primary key |
| course_name | Course title |
| course_code | Unique course code |
| duration_months | Course duration |
| fees | Course fees |

### 3. enrollments
| Column | Purpose |
|---|---|
| enrollment_id | Primary key |
| student_id | Foreign key referencing students |
| course_id | Foreign key referencing courses |
| enrollment_date | Date of enrollment |
| status | Enrollment status |

A student can enroll in more than one course, and a course can have many students. The `enrollments` table connects the two.

## How to run in MySQL Workbench

1. Install/start MySQL Server and open MySQL Workbench.
2. Connect to your local MySQL server.
3. Open `sql/day14_student_management.sql`.
4. Execute the script from top to bottom using the lightning-bolt Execute button.
5. Refresh the Schemas panel and expand `student_management` → Tables.
6. Run the SELECT statements to view the records.

You can also use phpMyAdmin: open the Import tab and import the `.sql` file.

## SQL commands explained

### DDL – Data Definition Language
DDL changes the database structure.
- `CREATE DATABASE` creates a database.
- `CREATE TABLE` creates a table.
- `ALTER TABLE` changes an existing table structure. This script adds the `city` column to `students`.
- `DROP TABLE` removes a table. The script demonstrates this only on a temporary practice table.

### DML – Data Manipulation Language
DML works with table records.
- `INSERT` adds records.
- `UPDATE` changes existing records.
- `DELETE` removes selected records.

### DQL – Data Query Language
- `SELECT` retrieves records.
- `WHERE` filters rows based on a condition.
- `ORDER BY` sorts the result.
- `LIMIT` restricts the number of returned rows.

## Important SQL examples

```sql
-- View all students
SELECT * FROM students;

-- Filter students from Pune
SELECT * FROM students WHERE city = 'Pune';

-- Sort courses from highest fee to lowest
SELECT * FROM courses ORDER BY fees DESC;

-- Show only the first two students after sorting
SELECT * FROM students ORDER BY admission_date DESC LIMIT 2;

-- Update one student's mobile number
UPDATE students
SET mobile_no = '9000011111'
WHERE student_id = 1;

-- Delete one selected enrollment
DELETE FROM enrollments
WHERE enrollment_id = 4;
```

## Constraints used
- `PRIMARY KEY`: uniquely identifies each row.
- `FOREIGN KEY`: ensures an enrollment refers to an existing student and course.
- `NOT NULL`: requires a value.
- `UNIQUE`: prevents duplicate email addresses/course codes/student-course pairs.
- `DEFAULT`: supplies `Active` when an enrollment status is not provided.

## Important notes before execution

- This script is written for MySQL 8.0.
- The `ALTER TABLE ... ADD COLUMN city` statement is intended to be run once. If you execute the full script again after the column has been added, MySQL may report that `city` already exists. If so, skip only that ALTER statement.
- The sample UPDATE changes student ID 1. The sample DELETE removes enrollment ID 4. These are deliberate demonstrations of UPDATE and DELETE.
- The sample enrollment IDs assume the sample data is being inserted into a clean database. If your database already contains other data, inspect the IDs before running the DELETE.
- Always use a `WHERE` condition with UPDATE and DELETE when you intend to change or remove only selected records.

## Practice / trainer demonstration

1. Execute the script and show the three tables.
2. Run `SELECT * FROM students;`.
3. Filter students by city using `WHERE`.
4. Sort courses by fees using `ORDER BY`.
5. Display only two records using `LIMIT`.
6. Show the updated mobile number for student ID 1.
7. Show that enrollment ID 4 has been deleted.
8. Explain the primary key and foreign key relationship.

## Git commands

Copy this project folder into your internship Git repository, then run these commands from the repository root:

```bash
git status
git add .
git commit -m "Completed Day 14 SQL Fundamentals"
git push origin main
```
