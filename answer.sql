-- Week 1 Database Assignment
-- Topic: School Management System
-- Database: school_management_db

CREATE DATABASE IF NOT EXISTS school_management_db;
USE school_management_db;

-- 1. Create tables
CREATE TABLE IF NOT EXISTS teachers (
    teacher_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    date_of_birth DATE NOT NULL
);

CREATE TABLE IF NOT EXISTS courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    course_code VARCHAR(20) NOT NULL UNIQUE,
    teacher_id INT NOT NULL,
    CONSTRAINT fk_courses_teacher
        FOREIGN KEY (teacher_id) REFERENCES teachers(teacher_id)
);

CREATE TABLE IF NOT EXISTS enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date DATE NOT NULL,
    CONSTRAINT fk_enrollments_student
        FOREIGN KEY (student_id) REFERENCES students(student_id),
    CONSTRAINT fk_enrollments_course
        FOREIGN KEY (course_id) REFERENCES courses(course_id),
    CONSTRAINT uq_student_course UNIQUE (student_id, course_id)
);

-- 2. Insert sample data
INSERT INTO teachers (first_name, last_name, email) VALUES
('Grace', 'Achieng', 'grace.achieng@example.com'),
('Peter', 'Mwangi', 'peter.mwangi@example.com'),
('Mary', 'Lagat', 'mary.lagat@example.com');

INSERT INTO students (first_name, last_name, email, date_of_birth) VALUES
('John', 'Kamau', 'john.kamau@example.com', '2005-03-12'),
('Amina', 'Hassan', 'amina.hassan@example.com', '2006-07-24'),
('David', 'Otieno', 'david.otieno@example.com', '2005-11-08'),
('Sarah', 'Njeri', 'sarah.njeri@example.com', '2006-01-16'),
('James', 'Kiptoo', 'james.kiptoo@example.com', '2005-09-30');

INSERT INTO courses (course_name, course_code, teacher_id) VALUES
('Mathematics', 'MATH101', 1),
('English Language', 'ENG101', 2),
('Computer Studies', 'COMP101', 3);

INSERT INTO enrollments (student_id, course_id, enrollment_date) VALUES
(1, 1, '2026-01-12'),
(1, 3, '2026-01-12'),
(2, 1, '2026-01-13'),
(2, 2, '2026-01-13'),
(3, 2, '2026-01-14'),
(3, 3, '2026-01-14'),
(4, 1, '2026-01-15'),
(4, 2, '2026-01-15'),
(5, 3, '2026-01-16');

-- 3. Retrieve and display records
SELECT * FROM teachers;
SELECT * FROM students;
SELECT * FROM courses;
SELECT * FROM enrollments;

-- 4. Display students and the courses they are enrolled in
SELECT
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    c.course_name,
    e.enrollment_date
FROM enrollments AS e
INNER JOIN students AS s ON e.student_id = s.student_id
INNER JOIN courses AS c ON e.course_id = c.course_id
ORDER BY s.student_id, c.course_name;
