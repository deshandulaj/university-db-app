USE university_db;

SET SESSION sql_mode = 'STRICT_TRANS_TABLES';

-- Run each experiment separately. All eight should fail.

-- Unknown column
INSERT INTO student (student_code, full_name, email, phone)
VALUES ('S010', 'Test One', 'test1@example.com', '0771234567');

-- Missing required column
INSERT INTO student (student_code, full_name)
VALUES ('S011', 'Test Two');

-- Wrong data type
INSERT INTO course (code, title, credits, lecturer_id)
VALUES ('CS301', 'Test Course', 'three', 1);

-- Duplicate value
INSERT INTO student (student_code, full_name, email)
VALUES ('S001', 'Test Three', 'test3@example.com');

-- Maximum length violation
INSERT INTO department (code, name)
VALUES ('D0000000001', 'Too Long Code');

-- Invalid foreign key
INSERT INTO enrollment (student_id, course_id, grade)
VALUES (1, 999, 'A');

-- Referential integrity
DELETE FROM department WHERE code = 'D01';

-- CHECK constraint
INSERT INTO course (code, title, credits, lecturer_id)
VALUES ('CS302', 'Test Course', 10, 1);

-- Explicit schema modification
ALTER TABLE student ADD COLUMN phone VARCHAR(15);

DESCRIBE student;

SELECT * FROM student;

-- Restore the original schema
ALTER TABLE student DROP COLUMN phone;
