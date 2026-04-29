CREATE DATABASE student_records_db;
USE student_records_db;

CREATE TABLE students (
    id INTEGER PRIMARY KEY,
    full_name TEXT NOT NULL,
    email TEXT UNIQUE,
    age INTEGER NOT NULL,
    course TEXT NOT NULL,
    created_at TEXT NOT NULL
);

INSERT INTO students (id, full_name, email, age, course, created_at)
VALUES
    (1, 'John Mwangi', 'john.mwangi@example.com', 22, 'Web Development', '2026-04-28'),
    (2, 'Amina Yusuf', 'amina.yusuf@example.com', 19, 'Data Science', '2026-02-15'),
    (3, 'Peter Otieno', 'peter.otieno@example.com', 24, 'Web Development', '2026-03-10'),
    (4, 'Grace Wanjiku', 'grace.wanjiku@example.com', 21, 'Cyber Security', '2026-01-05'),
    (5, 'Brian Kiptoo', 'brian.kiptoo@example.com', 20, 'Graphic Design', '2025-12-20'),
    (6, 'Lucy Njeri', 'lucy.njeri@example.com', 23, 'Web Development', '2026-04-01'),
    (7, 'David Kimani', 'david.kimani@example.com', 18, 'Networking', '2026-02-22'),
    (8, 'Faith Cherono', 'faith.cherono@example.com', 25, 'Software Engineering', '2026-03-18'),
    (9, 'Kevin Maina', 'kevin.maina@example.com', 22, 'Database Management', '2026-01-30'),
    (10, 'Mercy Atieno', 'mercy.atieno@example.com', 20, 'Web Development', '2026-04-12');

-- Display all students
SELECT * FROM students;

-- Display only full_name, email, and course
SELECT full_name, email, course FROM students;

-- Find students taking Web Development
SELECT * FROM students
WHERE course = 'Web Development';

-- Find students older than 20 years
SELECT * FROM students
WHERE age > 20;

-- Sort students by full_name in ascending order
SELECT * FROM students
ORDER BY full_name ASC;

-- Count the total number of students
SELECT COUNT(*) AS total_students FROM students;

-- Find the youngest student
SELECT * FROM students
ORDER BY age ASC
LIMIT 1;

-- Update one student's course
UPDATE students
SET course = 'Mobile App Development'
WHERE id = 2;

-- Delete one student record
DELETE FROM students
WHERE id = 5;

-- Display students created after 2026-01-01
SELECT * FROM students
WHERE created_at > '2026-01-01';

-- Add a new column called phone_number
ALTER TABLE students
ADD COLUMN phone_number TEXT;

-- Update at least 3 students with phone numbers
UPDATE students
SET phone_number = '0712345678'
WHERE id = 1;

UPDATE students
SET phone_number = '0723456789'
WHERE id = 3;

UPDATE students
SET phone_number = '0734567890'
WHERE id = 6;

-- Display students with phone numbers
SELECT id, full_name, phone_number FROM students
WHERE phone_number IS NOT NULL;
