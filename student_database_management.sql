-- Student Database Management System
-- SQL practice project for beginners
-- Compatible with SQLite (https://sqliteonline.com/)

-- 1. Create tables
DROP TABLE IF EXISTS Enrollments;
DROP TABLE IF EXISTS Students;
DROP TABLE IF EXISTS Courses;

CREATE TABLE Students (
    student_id INTEGER PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    city VARCHAR(50)
);

CREATE TABLE Courses (
    course_id INTEGER PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    fee DECIMAL(10, 2) NOT NULL
);

CREATE TABLE Enrollments (
    enrollment_id INTEGER PRIMARY KEY,
    student_id INTEGER NOT NULL,
    course_id INTEGER NOT NULL,
    marks INTEGER,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

-- 2. Insert sample records
INSERT INTO Students VALUES
(1, 'Aarav Sharma', 'aarav@example.com', 'Hyderabad'),
(2, 'Meera Reddy', 'meera@example.com', 'Bengaluru'),
(3, 'Rahul Kumar', 'rahul@example.com', 'Hyderabad'),
(4, 'Ananya Rao', 'ananya@example.com', 'Chennai'),
(5, 'Vikram Singh', 'vikram@example.com', 'Pune');

INSERT INTO Courses VALUES
(101, 'Java Programming', 5000.00),
(102, 'SQL Fundamentals', 3500.00),
(103, 'Python Basics', 4000.00);

INSERT INTO Enrollments VALUES
(1, 1, 101, 88),
(2, 1, 102, 92),
(3, 2, 102, 85),
(4, 3, 101, 76),
(5, 4, 103, 90),
(6, 5, 102, 79);

-- 3. SELECT: display all students
SELECT * FROM Students;

-- 4. WHERE: find students from Hyderabad
SELECT * FROM Students
WHERE city = 'Hyderabad';

-- 5. ORDER BY: display students alphabetically
SELECT * FROM Students
ORDER BY student_name ASC;

-- 6. Aggregate functions: average marks in each course
SELECT c.course_name, AVG(e.marks) AS average_marks
FROM Enrollments e
JOIN Courses c ON e.course_id = c.course_id
GROUP BY c.course_name;

-- 7. HAVING: courses with average marks of at least 80
SELECT c.course_name, AVG(e.marks) AS average_marks
FROM Enrollments e
JOIN Courses c ON e.course_id = c.course_id
GROUP BY c.course_name
HAVING AVG(e.marks) >= 80;

-- 8. JOIN: show student names, courses, and marks
SELECT s.student_name, c.course_name, e.marks
FROM Enrollments e
JOIN Students s ON e.student_id = s.student_id
JOIN Courses c ON e.course_id = c.course_id
ORDER BY s.student_name;

-- 9. UPDATE: change a student's city
UPDATE Students
SET city = 'Mumbai'
WHERE student_id = 5;

-- Verify the update
SELECT * FROM Students
WHERE student_id = 5;

-- 10. DELETE: remove one enrollment record
DELETE FROM Enrollments
WHERE enrollment_id = 6;

-- Verify the deletion
SELECT * FROM Enrollments;

-- 11. DISTINCT: list cities without duplicates
SELECT DISTINCT city
FROM Students;

-- 12. COUNT: count students in each city
SELECT city, COUNT(*) AS total_students
FROM Students
GROUP BY city;
