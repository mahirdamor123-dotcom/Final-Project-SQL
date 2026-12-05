# University Course Management System

A MySQL database project for managing university students, courses, instructors, enrollments, and departments. It demonstrates relational design and common SQL operations, joins, aggregates, subqueries, date functions, and window functions.

## Requirements

- MySQL 8.0 or later
- MySQL Workbench or another MySQL client

## Run

1. Open `university_course_management.sql` in your MySQL client.
2. Run the entire script from top to bottom.
3. The script creates and selects `university_course_management`, creates the five tables, inserts sample data, and runs the example queries.

**Reset warning:** the first statements drop and recreate the `university_course_management` database. Running the script again replaces its contents with the sample data. Back up anything you need before rerunning it.

## Tables

| Table | Purpose |
|---|---|
| `Students` | Student names, unique email, birth date, and enrollment date |
| `Courses` | Course name, department, instructor, and credit value |
| `Instructors` | Instructor contact, department, and salary |
| `Enrollments` | Student-to-course enrollment records and dates |
| `Departments` | Academic department names |

Foreign keys protect relationships. A student may enroll in each course once. Deleting a student removes their enrollment rows; courses, instructors, and departments with dependent records are protected from deletion.

## Included assignment tasks

The SQL file provides CRUD examples for every table and query examples for all listed tasks: students enrolled after 2022; Mathematics courses; course enrollment counts and thresholds; students taking both or either of two named courses; average credits; maximum Computer Science instructor salary; department enrollment counts; inner and left joins; a subquery for courses with more than ten students; enrollment year extraction; instructor full names; a running enrollment total; and Senior/Junior labels.

The sample INSERT, UPDATE, and DELETE statements in the CRUD section are commented out so the first run preserves the demonstration data. Uncomment and execute them individually to try those actions. The READ statements run automatically.

## Assumptions

- The assignment requests SQL but does not specify a database vendor. This project targets MySQL 8.0, which supports the required window functions and date expressions.
- The screenshot supplies two sample rows for students, courses, instructors, enrollments, and departments. Those examples are retained, and additional original sample rows make the aggregate and threshold queries return useful results.
- The assignment lists instructor salary in a query but omits `Salary` from the instructor field list, so a `DECIMAL(12,2)` salary column is added.
- The assignment's sample courses do not specify instructors. Each course is assigned to an instructor in the same department as a practical schema requirement.
- Student count means distinct students enrolled in a course or in courses offered by a department.
- The running total is the cumulative count of enrollment records across courses ordered by `CourseID`.
- A student is `Senior` only when the student's enrollment date is earlier than the date exactly four years before the current date; otherwise the label is `Junior`.
- Salary has no specified currency, so the project stores a decimal amount without assigning a currency.

## Files

- `university_course_management.sql` — schema, sample data, CRUD examples, and assignment queries.
- `README.md` — setup guidance and assumptions.
