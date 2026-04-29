# Student Records Database Assignment

This repository contains SQL scripts for creating and managing a simple student records database.

## Repository Structure

- `sql_files/create_table.sql`
- `sql_files/insert_data.sql`
- `sql_files/queries.sql`
- `sql_files/alter_table.sql`
- `screenshots/` (add your query output screenshots here)

## How to Run

Run the files in this order:

1. `sql_files/create_table.sql`
2. `sql_files/insert_data.sql`
3. `sql_files/queries.sql`
4. `sql_files/alter_table.sql`

## Notes

- Database name: `student_records_db`
- Table name: `students`
- At least 10 student records are included.
- Table is altered to add `phone_number`, and 3 students are updated with phone numbers.

## Screenshots

Add these files inside `screenshots/`:

- `table_data.png`
- `query1_all_students.png`
- `query2_selected_columns.png`
- `query3_filter_course.png`
- `query4_age_filter.png`

Use these queries for each screenshot:

- `table_data.png`
  - `SELECT * FROM students;`
- `query1_all_students.png`
  - `SELECT * FROM students;`
- `query2_selected_columns.png`
  - `SELECT full_name, email, course FROM students;`
- `query3_filter_course.png`
  - `SELECT * FROM students WHERE course = 'Web Development';`
- `query4_age_filter.png`
  - `SELECT * FROM students WHERE age > 20;`
