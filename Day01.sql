CREATE DATABASE IF NOT EXISTS edu_pro;
USE edu_pro;

DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS teachers;

CREATE TABLE teachers (
    teacher_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    salary DECIMAL(10,2) NOT NULL CHECK (salary > 0)
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    teacher_id INT,
    credits INT NOT NULL CHECK (credits > 0),
    tuition_fee DECIMAL(10,2) NOT NULL CHECK (tuition_fee > 0),
    FOREIGN KEY (teacher_id) REFERENCES teachers(teacher_id)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);

CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE NOT NULL,
    gender ENUM('Male', 'Female', 'Other') NOT NULL
);

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    date DATE NOT NULL,
    score DECIMAL(4,2) NULL CHECK (score >= 0 AND score <= 10),
    FOREIGN KEY (student_id) REFERENCES students(student_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

INSERT INTO teachers (full_name, salary) VALUES
('Nguyen Van An', 15000000),
('Tran Thi Bich', 18000000),
('Le Quoc Hung', 20000000);

INSERT INTO courses (course_name, teacher_id, credits, tuition_fee) VALUES
('IT Fundamentals', 1, 3, 2500000),
('Advanced IT', 1, 4, 3200000),
('Database Systems', 2, 3, 2800000),
('Web Development', 2, 4, 3500000),
('Business English', 3, 2, 2200000),
('Graphic Design', NULL, 3, 2700000);

INSERT INTO students (full_name, date_of_birth, gender) VALUES
('Pham Minh Tuan', '2003-05-12', 'Male'),
('Nguyen Thu Ha', '2004-08-21', 'Female'),
('Le Hoang Nam', '2002-11-30', 'Male'),
('Tran Ngoc Anh', '2003-03-15', 'Female'),
('Vu Thanh Dat', '2004-07-19', 'Male'),
('Do Mai Linh', '2003-09-25', 'Female'),
('Bui Gia Huy', '2002-12-10', 'Male'),
('Phan Kim Ngan', '2004-04-05', 'Female'),
('Dang Quoc Bao', '2003-06-17', 'Male'),
('Hoang Yen Nhi', '2004-10-28', 'Female');

INSERT INTO enrollments (student_id, course_id, date, score) VALUES
(1, 1, '2026-04-01', 8.5),
(2, 1, '2026-04-02', 7.8),
(3, 2, '2026-04-03', 9.0),
(4, 2, '2026-04-04', 6.5),
(5, 3, '2026-04-05', 8.0),
(6, 3, '2026-04-06', 7.2),
(7, 4, '2026-04-07', 9.3),
(8, 4, '2026-04-08', 8.7),
(9, 5, '2026-04-09', 7.9),
(10, 5, '2026-04-10', 8.1),
(1, 6, '2026-04-11', 6.8),
(2, 6, '2026-04-12', 7.4),
(3, 3, '2026-04-13', 8.9),
(4, 1, '2026-04-14', NULL),
(5, 2, '2026-04-15', NULL);

UPDATE teachers t
JOIN courses c ON t.teacher_id = c.teacher_id
SET t.salary = t.salary * 1.10
WHERE c.course_name LIKE '%IT%';

SELECT
    c.course_id,
    c.course_name,
    c.teacher_id,
    t.teacher_id,
    t.full_name
FROM courses c
LEFT JOIN teachers t ON c.teacher_id = t.teacher_id;

SELECT
    s.student_id,
    s.full_name,
    s.date_of_birth,
    s.gender
FROM students s
WHERE YEAR(s.date_of_birth) = 2005;

SELECT
    s.student_id,
    s.full_name,
    c.course_id,
    c.course_name,
    e.score
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id
WHERE c.course_name = 'Web Development'
ORDER BY e.score DESC;

SELECT
    s.student_id,
    s.full_name,
    c.course_id,
    c.course_name,
    t.teacher_id,
    t.full_name
FROM enrollments e
JOIN students s
ON e.student_id = s.student_id
JOIN courses c
ON e.course_id = c.course_id
LEFT JOIN teachers t
ON c.teacher_id = t.teacher_id;

