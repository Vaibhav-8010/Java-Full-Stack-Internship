# Day 15 — Advanced SQL

## Project
Advanced SQL practice for the existing **Student Management** database created in Day 13/Day 14.

## Topics covered
- Aggregate functions: `COUNT`, `SUM`, `AVG`, `MIN`, `MAX`
- `GROUP BY` and `HAVING`
- `INNER JOIN`, `LEFT JOIN`, and `RIGHT JOIN`
- Subqueries using `IN`, `NOT IN`, and scalar results
- Relationships and foreign keys
- Index basics and `SHOW INDEX`
- Duplicate-data checks and normalization fundamentals (1NF, 2NF, 3NF)

## Folder structure
```text
Day15_Advanced_SQL/
├── sql/
│   └── day15_advanced_sql.sql
└── README.md
```

## Requirements
- MySQL 8.0 or later
- MySQL Workbench or phpMyAdmin
- The `student_management` database from Day 13/Day 14

## How to run
1. Start your MySQL server (for example, through XAMPP if you use its MySQL/MariaDB service).
2. Open MySQL Workbench or phpMyAdmin.
3. First make sure the Day 13/Day 14 database exists and contains the `students`, `courses`, and `enrollments` tables.
4. Open `sql/day15_advanced_sql.sql`.
5. Execute the script section by section. Read each question comment before running its query.
6. Check the result grid after each `SELECT`.

You can also run the script from a MySQL command line:
```bash
mysql -u root -p < sql/day15_advanced_sql.sql
```
Run this command from the folder containing the `sql` directory. If your local MySQL root account has no password, omit `-p` only if your setup permits it.

## Important notes
- This is a practice script; it does not create or delete the main database or its tables.
- It expects the Day 13/Day 14 schema. If your column names differ, adjust the query to match your actual table structure.
- The `CREATE INDEX idx_students_city` statement can only create the index once. If you execute the script again and MySQL says the index already exists, skip that statement. You can check with `SHOW INDEX FROM students;`.
- The duplicate checks should return no rows when there are no duplicates.
- The sample data determines the exact counts, averages, and query results. Your values may differ if you have added or changed records.
- No frontend or backend application is included; this day's expected output is advanced SQL practice queries and better understanding of relational data.

## Important concepts in simple words
- **Aggregate function:** calculates one result from multiple rows. Example: `COUNT(*)` counts rows and `AVG(fees)` calculates an average.
- **GROUP BY:** puts rows with the same value into groups.
- **HAVING:** filters groups, usually using an aggregate result. `WHERE` filters individual rows before grouping.
- **JOIN:** combines related rows from multiple tables using matching columns.
- **Subquery:** a query written inside another query.
- **Primary key:** uniquely identifies a row in its table.
- **Foreign key:** connects a row to a related row in another table.
- **Index:** an additional data structure that can make searches faster, with some storage and write overhead.
- **Normalization:** organizes data to reduce unnecessary duplication and update problems.

## Join types
- `INNER JOIN`: only matching rows from both tables.
- `LEFT JOIN`: all rows from the left table and matching rows from the right table; unmatched right-side values appear as `NULL`.
- `RIGHT JOIN`: all rows from the right table and matching rows from the left table.

## Trainer viva questions
1. What is an aggregate function? Give two examples.
2. What is the difference between `WHERE` and `HAVING`?
3. Why do we use `GROUP BY`?
4. What is the difference between `INNER JOIN` and `LEFT JOIN`?
5. What is a subquery?
6. What is the purpose of a foreign key?
7. What is an index? What is one disadvantage of adding too many indexes?
8. What is normalization?
9. Explain 1NF, 2NF, and 3NF briefly.
10. Why is the `enrollments` table needed between `students` and `courses`?

## Suggested Git commands
Open Command Prompt or terminal in your existing internship repository:
```bash
git status
git add Day15_Advanced_SQL
git commit -m "Completed Day 15 Advanced SQL"
git push origin main
```
If you extracted the ZIP elsewhere, copy the `Day15_Advanced_SQL` folder into your repository before running `git add`.

Do not run `git push` until you have checked `git status` and confirmed the correct folder is staged.
