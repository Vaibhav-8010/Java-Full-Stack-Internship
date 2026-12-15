# Day 13 – Database Fundamentals

This project contains a beginner-friendly Student Management database design using **MySQL 8.0**.

## Task coverage from the Day 13 sheet
- Introduction to databases and relational databases
- Tables, rows, and columns
- Primary keys and foreign keys
- Relationships between tables
- MySQL database setup and basic design
- ER diagram

## Database design

The database is named `student_management` and contains three tables:

### 1. students
Stores student details: `student_id`, `first_name`, `last_name`, `email`, `mobile_no`, and `admission_date`.

### 2. courses
Stores course details: `course_id`, `course_name`, `course_code`, `duration_months`, and `fees`.

### 3. enrollments
Connects students and courses. It stores `enrollment_id`, `student_id`, `course_id`, `enrollment_date`, and `status`.

The `enrollments` table is a junction table. It resolves the many-to-many relationship between students and courses.

## Keys and relationships
- `students.student_id` is the primary key of students.
- `courses.course_id` is the primary key of courses.
- `enrollments.enrollment_id` is the primary key of enrollments.
- `enrollments.student_id` is a foreign key referencing `students.student_id`.
- `enrollments.course_id` is a foreign key referencing `courses.course_id`.
- One student can have many enrollment records (1-to-many).
- One course can have many enrollment records (1-to-many).
- Therefore, students and courses have a many-to-many relationship through enrollments.
- `UNIQUE(student_id, course_id)` prevents the same student-course pair from being entered twice.

## ER diagram
Open `diagram/student_management_er_diagram.png`.

## How to run using MySQL Workbench
1. Install MySQL Server and MySQL Workbench, or use an existing MySQL installation.
2. Start the MySQL Server service.
3. Open MySQL Workbench and connect to your local MySQL instance.
4. Open `database/student_management.sql`.
5. Execute the script (lightning icon / Execute).
6. Refresh the Schemas panel and expand `student_management` → Tables.
7. Run the sample SELECT queries at the bottom of the script to view the records.

You can also run the SQL file through phpMyAdmin's Import tab if you use XAMPP.

## How to understand basic database terms
- **Database:** An organized collection of related information.
- **Relational database:** Stores data in related tables.
- **Table:** Data arranged in rows and columns.
- **Row/record:** One complete entry, such as one student's details.
- **Column/field:** One attribute, such as email.
- **Primary key (PK):** Uniquely identifies each row; it cannot be NULL or duplicated.
- **Foreign key (FK):** A column that refers to a key in another table, connecting related records.
- **Relationship:** Describes how records in tables are associated.
- **ER diagram:** A visual representation of entities/tables, their attributes, and relationships.

## Practice checks
1. Run `SELECT * FROM students;`
2. Run `SELECT * FROM courses;`
3. Run the JOIN query in the SQL file to view each student and their course.
4. Try inserting an enrollment with a student ID that does not exist; the foreign key should reject it.
5. Try inserting the same student-course pair again; the unique constraint should reject the duplicate.

## Important note
This SQL script is written for MySQL 8.0. It includes sample records. If you execute it again, the sample INSERT statements may produce duplicate-key errors because the tables already contain those sample records. This does not mean the table design is broken. To start fresh, drop the `student_management` database and rerun the script (only do this if you do not need the existing data).

## Git commands
Copy this project folder into your internship repository, then run these commands from the repository root:

```bash
git status
git add .
git commit -m "Completed Day 13 Database Fundamentals"
git push origin main
```
