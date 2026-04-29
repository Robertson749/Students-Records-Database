USE student_records_db;

ALTER TABLE students
ADD COLUMN phone_number TEXT;

UPDATE students
SET phone_number = '0712345678'
WHERE id = 1;

UPDATE students
SET phone_number = '0723456789'
WHERE id = 3;

UPDATE students
SET phone_number = '0734567890'
WHERE id = 6;

SELECT id, full_name, phone_number FROM students
WHERE phone_number IS NOT NULL;
