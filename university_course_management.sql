-- University Course Management System
-- MySQL 8.0 or later
-- Run from top to bottom. The reset section drops and recreates this database.

DROP DATABASE IF EXISTS university_course_management;
CREATE DATABASE university_course_management
    CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE university_course_management;

CREATE TABLE Departments (
    DepartmentID INT UNSIGNED NOT NULL AUTO_INCREMENT,
    DepartmentName VARCHAR(120) NOT NULL,
    PRIMARY KEY (DepartmentID),
    UNIQUE KEY uq_departments_name (DepartmentName)
) ENGINE=InnoDB;

CREATE TABLE Students (
    StudentID INT UNSIGNED NOT NULL AUTO_INCREMENT,
    FirstName VARCHAR(100) NOT NULL,
    LastName VARCHAR(100) NOT NULL,
    Email VARCHAR(254) NOT NULL,
    BirthDate DATE NOT NULL,
    EnrollmentDate DATE NOT NULL,
    PRIMARY KEY (StudentID),
    UNIQUE KEY uq_students_email (Email)
) ENGINE=InnoDB;

CREATE TABLE Instructors (
    InstructorID INT UNSIGNED NOT NULL AUTO_INCREMENT,
    FirstName VARCHAR(100) NOT NULL,
    LastName VARCHAR(100) NOT NULL,
    Email VARCHAR(254) NOT NULL,
    DepartmentID INT UNSIGNED NOT NULL,
    Salary DECIMAL(12,2) NOT NULL,
    PRIMARY KEY (InstructorID),
    UNIQUE KEY uq_instructors_email (Email),
    KEY ix_instructors_department (DepartmentID),
    CONSTRAINT fk_instructors_department FOREIGN KEY (DepartmentID)
        REFERENCES Departments (DepartmentID)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT chk_instructor_salary CHECK (Salary >= 0)
) ENGINE=InnoDB;

CREATE TABLE Courses (
    CourseID INT UNSIGNED NOT NULL AUTO_INCREMENT,
    CourseName VARCHAR(160) NOT NULL,
    DepartmentID INT UNSIGNED NOT NULL,
    InstructorID INT UNSIGNED NOT NULL,
    Credits TINYINT UNSIGNED NOT NULL,
    PRIMARY KEY (CourseID),
    KEY ix_courses_department (DepartmentID),
    KEY ix_courses_instructor (InstructorID),
    CONSTRAINT fk_courses_department FOREIGN KEY (DepartmentID)
        REFERENCES Departments (DepartmentID)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_courses_instructor FOREIGN KEY (InstructorID)
        REFERENCES Instructors (InstructorID)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT chk_course_credits CHECK (Credits > 0)
) ENGINE=InnoDB;

CREATE TABLE Enrollments (
    EnrollmentID INT UNSIGNED NOT NULL AUTO_INCREMENT,
    StudentID INT UNSIGNED NOT NULL,
    CourseID INT UNSIGNED NOT NULL,
    EnrollmentDate DATE NOT NULL,
    PRIMARY KEY (EnrollmentID),
    UNIQUE KEY uq_student_course (StudentID, CourseID),
    KEY ix_enrollments_course (CourseID),
    CONSTRAINT fk_enrollments_student FOREIGN KEY (StudentID)
        REFERENCES Students (StudentID)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_enrollments_course FOREIGN KEY (CourseID)
        REFERENCES Courses (CourseID)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Departments. IDs 1 and 2 match the assignment sample.
INSERT INTO Departments (DepartmentID, DepartmentName) VALUES
(1, 'Computer Science'),
(2, 'Mathematics'),
(3, 'Humanities');

-- Students. The first two rows match the assignment sample.
INSERT INTO Students (StudentID, FirstName, LastName, Email, BirthDate, EnrollmentDate) VALUES
(1, 'John', 'Doe', 'john.doe@email.com', '2000-01-15', '2022-08-01'),
(2, 'Jane', 'Smith', 'jane.smith@email.com', '1999-05-25', '2021-08-01'),
(3, 'Ava', 'Patel', 'ava.patel@email.com', '2002-04-10', '2023-01-15'),
(4, 'Liam', 'Chen', 'liam.chen@email.com', '2001-11-03', '2024-08-20'),
(5, 'Mia', 'Garcia', 'mia.garcia@email.com', '2003-02-21', '2025-01-10'),
(6, 'Noah', 'Brown', 'noah.brown@email.com', '2000-07-08', '2020-08-15'),
(7, 'Isla', 'Khan', 'isla.khan@email.com', '2002-09-17', '2023-08-15'),
(8, 'Ethan', 'Wilson', 'ethan.wilson@email.com', '2001-03-02', '2022-01-10'),
(9, 'Zoe', 'Martin', 'zoe.martin@email.com', '2004-06-12', '2025-08-18'),
(10, 'Arjun', 'Rao', 'arjun.rao@email.com', '1999-12-30', '2021-01-05'),
(11, 'Ella', 'Davis', 'ella.davis@email.com', '2003-08-09', '2024-01-12'),
(12, 'Leo', 'Thomas', 'leo.thomas@email.com', '2002-05-19', '2023-01-12');

-- Instructors, including the assignment's sample rows.
INSERT INTO Instructors (InstructorID, FirstName, LastName, Email, DepartmentID, Salary) VALUES
(1, 'Alice', 'Johnson', 'alice.johnson@univ.com', 1, 82000.00),
(2, 'Bob', 'Lee', 'bob.lee@univ.com', 2, 76000.00),
(3, 'Sara', 'Ahmed', 'sara.ahmed@univ.com', 1, 91000.00),
(4, 'David', 'Kim', 'david.kim@univ.com', 2, 73500.00),
(5, 'Nina', 'Roy', 'nina.roy@univ.com', 3, 68000.00);

-- Course IDs 101 and 102 match the assignment sample. Additional courses support reports.
INSERT INTO Courses (CourseID, CourseName, DepartmentID, InstructorID, Credits) VALUES
(101, 'Introduction to SQL', 1, 1, 3),
(102, 'Data Structures', 1, 3, 4),
(103, 'Calculus I', 2, 2, 4),
(104, 'Linear Algebra', 2, 4, 3),
(105, 'Database Systems', 1, 1, 3),
(106, 'Algorithms', 1, 3, 4),
(107, 'Statistics', 2, 2, 3),
(108, 'Academic Writing', 3, 5, 2),
(109, 'Computer Networks', 1, 1, 3),
(110, 'Discrete Mathematics', 2, 4, 3),
(111, 'Operating Systems', 1, 3, 4),
(112, 'Ethics in Technology', 3, 5, 2),
(113, 'Independent Study', 1, 1, 1);

-- Enrollment IDs 1 and 2 match the assignment sample. The larger sample makes
-- the >5 and >10 enrollment reports return useful results. Course 113 stays empty.
INSERT INTO Enrollments (EnrollmentID, StudentID, CourseID, EnrollmentDate) VALUES
(1, 1, 101, '2022-08-01'), (2, 2, 102, '2021-08-01'),
(3, 1, 102, '2022-08-02'), (4, 1, 103, '2022-08-03'),
(5, 1, 105, '2022-08-04'), (6, 1, 106, '2022-08-05'),
(7, 1, 109, '2022-08-06'), (8, 1, 111, '2022-08-07'),
(9, 2, 101, '2021-08-01'), (10, 2, 103, '2021-08-02'),
(11, 2, 104, '2021-08-03'), (12, 2, 105, '2021-08-04'),
(13, 2, 106, '2021-08-05'), (14, 2, 110, '2021-08-06'),
(15, 2, 111, '2021-08-07'), (16, 3, 101, '2023-01-15'),
(17, 3, 102, '2023-01-16'), (18, 3, 105, '2023-01-17'),
(19, 3, 106, '2023-01-18'), (20, 3, 107, '2023-01-19'),
(21, 3, 109, '2023-01-20'), (22, 3, 111, '2023-01-21'),
(23, 4, 101, '2024-08-20'), (24, 4, 103, '2024-08-21'),
(25, 4, 104, '2024-08-22'), (26, 4, 105, '2024-08-23'),
(27, 4, 106, '2024-08-24'), (28, 4, 110, '2024-08-25'),
(29, 4, 112, '2024-08-26'), (30, 5, 101, '2025-01-10'),
(31, 5, 102, '2025-01-11'), (32, 5, 103, '2025-01-12'),
(33, 5, 105, '2025-01-13'), (34, 5, 106, '2025-01-14'),
(35, 5, 109, '2025-01-15'), (36, 6, 102, '2020-08-15'),
(37, 6, 103, '2020-08-16'), (38, 6, 104, '2020-08-17'),
(39, 6, 105, '2020-08-18'), (40, 6, 107, '2020-08-19'),
(41, 6, 110, '2020-08-20'), (42, 6, 111, '2020-08-21'),
(43, 7, 101, '2023-08-15'), (44, 7, 102, '2023-08-16'),
(45, 7, 103, '2023-08-17'), (46, 7, 105, '2023-08-18'),
(47, 7, 106, '2023-08-19'), (48, 7, 109, '2023-08-20'),
(49, 7, 111, '2023-08-21'), (50, 8, 101, '2022-01-10'),
(51, 8, 104, '2022-01-11'), (52, 8, 105, '2022-01-12'),
(53, 8, 106, '2022-01-13'), (54, 8, 110, '2022-01-14'),
(55, 9, 102, '2025-08-18'), (56, 9, 103, '2025-08-19'),
(57, 9, 105, '2025-08-20'), (58, 9, 106, '2025-08-21'),
(59, 9, 108, '2025-08-22'), (60, 10, 101, '2021-01-05'),
(61, 10, 102, '2021-01-06'), (62, 10, 103, '2021-01-07'),
(63, 10, 104, '2021-01-08'), (64, 10, 105, '2021-01-09'),
(65, 10, 106, '2021-01-10'), (66, 10, 107, '2021-01-11'),
(67, 10, 109, '2021-01-12'), (68, 10, 110, '2021-01-13'),
(69, 10, 111, '2021-01-14'), (70, 11, 101, '2024-01-12'),
(71, 11, 102, '2024-01-13'), (72, 11, 103, '2024-01-14'),
(73, 11, 105, '2024-01-15'), (74, 11, 107, '2024-01-16'),
(75, 11, 109, '2024-01-17'), (76, 11, 111, '2024-01-18'),
(77, 12, 101, '2023-01-12'), (78, 12, 103, '2023-01-13'),
(79, 12, 104, '2023-01-14'), (80, 12, 105, '2023-01-15'),
(81, 12, 106, '2023-01-16'), (82, 12, 107, '2023-01-17'),
(83, 12, 110, '2023-01-18'), (84, 12, 111, '2023-01-19');

-- 1. CRUD examples for all five tables.
-- CREATE: examples are commented so the seed data remains unchanged on first run.
-- INSERT INTO Students (FirstName, LastName, Email, BirthDate, EnrollmentDate)
-- VALUES ('Taylor', 'Green', 'taylor.green@email.com', '2002-06-15', CURRENT_DATE);
-- INSERT INTO Departments (DepartmentName) VALUES ('Physics');
-- INSERT INTO Instructors (FirstName, LastName, Email, DepartmentID, Salary)
-- VALUES ('Morgan', 'Reed', 'morgan.reed@univ.com', 1, 70000.00);
-- INSERT INTO Courses (CourseName, DepartmentID, InstructorID, Credits)
-- VALUES ('SQL Lab', 1, 1, 1);
-- INSERT INTO Enrollments (StudentID, CourseID, EnrollmentDate) VALUES (1, 113, CURRENT_DATE);

-- READ all records in each table.
SELECT * FROM Students ORDER BY StudentID;
SELECT * FROM Courses ORDER BY CourseID;
SELECT * FROM Instructors ORDER BY InstructorID;
SELECT * FROM Enrollments ORDER BY EnrollmentID;
SELECT * FROM Departments ORDER BY DepartmentID;

-- UPDATE examples, one per table; run individually as needed.
-- UPDATE Students SET Email = 'john.new@email.com' WHERE StudentID = 1;
-- UPDATE Courses SET Credits = 4 WHERE CourseID = 101;
-- UPDATE Instructors SET Salary = 85000.00 WHERE InstructorID = 1;
-- UPDATE Enrollments SET EnrollmentDate = '2022-08-05' WHERE EnrollmentID = 1;
-- UPDATE Departments SET DepartmentName = 'Computer and Data Science' WHERE DepartmentID = 1;

-- DELETE examples, one per table. Dependencies may require deleting enrollments first.
-- DELETE FROM Enrollments WHERE EnrollmentID = 84;
-- DELETE FROM Courses WHERE CourseID = 113;
-- DELETE FROM Instructors WHERE InstructorID = 5;
-- DELETE FROM Departments WHERE DepartmentID = 3;
-- DELETE FROM Students WHERE StudentID = 12;

-- 2. Students who enrolled after 2022.
SELECT StudentID, FirstName, LastName, Email, EnrollmentDate
FROM Students
WHERE EnrollmentDate >= '2023-01-01'
ORDER BY EnrollmentDate, StudentID;

-- 3. Courses offered by Mathematics, limited to five.
SELECT c.CourseID, c.CourseName, c.Credits, d.DepartmentName
FROM Courses AS c
JOIN Departments AS d ON d.DepartmentID = c.DepartmentID
WHERE d.DepartmentName = 'Mathematics'
ORDER BY c.CourseID
LIMIT 5;

-- 4. Number of students per course, showing only courses with more than five.
SELECT c.CourseID, c.CourseName, COUNT(DISTINCT e.StudentID) AS StudentCount
FROM Courses AS c
JOIN Enrollments AS e ON e.CourseID = c.CourseID
GROUP BY c.CourseID, c.CourseName
HAVING COUNT(DISTINCT e.StudentID) > 5
ORDER BY StudentCount DESC, c.CourseID;

-- 5. Students enrolled in both Introduction to SQL and Data Structures.
SELECT s.StudentID, s.FirstName, s.LastName
FROM Students AS s
JOIN Enrollments AS e1 ON e1.StudentID = s.StudentID
JOIN Courses AS c1 ON c1.CourseID = e1.CourseID AND c1.CourseName = 'Introduction to SQL'
JOIN Enrollments AS e2 ON e2.StudentID = s.StudentID
JOIN Courses AS c2 ON c2.CourseID = e2.CourseID AND c2.CourseName = 'Data Structures'
ORDER BY s.StudentID;

-- 6. Students enrolled in either Introduction to SQL or Data Structures (or both).
SELECT DISTINCT s.StudentID, s.FirstName, s.LastName
FROM Students AS s
JOIN Enrollments AS e ON e.StudentID = s.StudentID
JOIN Courses AS c ON c.CourseID = e.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures')
ORDER BY s.StudentID;

-- 7. Average credit value of all courses.
SELECT ROUND(AVG(Credits), 2) AS AverageCourseCredits FROM Courses;

-- 8. Highest instructor salary in Computer Science.
SELECT MAX(i.Salary) AS MaximumSalary
FROM Instructors AS i
JOIN Departments AS d ON d.DepartmentID = i.DepartmentID
WHERE d.DepartmentName = 'Computer Science';

-- 9. Number of students enrolled in courses offered by each department.
SELECT d.DepartmentID, d.DepartmentName,
       COUNT(DISTINCT e.StudentID) AS StudentCount
FROM Departments AS d
LEFT JOIN Courses AS c ON c.DepartmentID = d.DepartmentID
LEFT JOIN Enrollments AS e ON e.CourseID = c.CourseID
GROUP BY d.DepartmentID, d.DepartmentName
ORDER BY d.DepartmentID;

-- 10. INNER JOIN: students and their corresponding courses.
SELECT s.StudentID, s.FirstName, s.LastName,
       c.CourseID, c.CourseName, e.EnrollmentDate
FROM Students AS s
INNER JOIN Enrollments AS e ON e.StudentID = s.StudentID
INNER JOIN Courses AS c ON c.CourseID = e.CourseID
ORDER BY s.StudentID, c.CourseID;

-- 11. LEFT JOIN: all students and any courses they have.
SELECT s.StudentID, s.FirstName, s.LastName,
       c.CourseID, c.CourseName, e.EnrollmentDate
FROM Students AS s
LEFT JOIN Enrollments AS e ON e.StudentID = s.StudentID
LEFT JOIN Courses AS c ON c.CourseID = e.CourseID
ORDER BY s.StudentID, c.CourseID;

-- 12. Subquery: students taking courses with more than ten enrolled students.
SELECT DISTINCT s.StudentID, s.FirstName, s.LastName
FROM Students AS s
JOIN Enrollments AS e ON e.StudentID = s.StudentID
WHERE e.CourseID IN (
    SELECT CourseID
    FROM Enrollments
    GROUP BY CourseID
    HAVING COUNT(DISTINCT StudentID) > 10
)
ORDER BY s.StudentID;

-- 13. Extract the enrollment year from the student's enrollment date.
SELECT StudentID, FirstName, LastName, EnrollmentDate,
       YEAR(EnrollmentDate) AS EnrollmentYear
FROM Students
ORDER BY StudentID;

-- 14. Concatenate each instructor's first and last name.
SELECT InstructorID,
       CONCAT(FirstName, ' ', LastName) AS InstructorFullName
FROM Instructors
ORDER BY InstructorID;

-- 15. Running total of student-course enrollments by course ID.
SELECT c.CourseID, c.CourseName, COUNT(e.EnrollmentID) AS CourseEnrollments,
       SUM(COUNT(e.EnrollmentID)) OVER (
           ORDER BY c.CourseID
           ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
       ) AS RunningEnrollmentTotal
FROM Courses AS c
LEFT JOIN Enrollments AS e ON e.CourseID = c.CourseID
GROUP BY c.CourseID, c.CourseName
ORDER BY c.CourseID;

-- 16. Label students Senior if their enrollment date is over four years ago;
-- otherwise label them Junior. The comparison uses the current date.
SELECT StudentID, FirstName, LastName, EnrollmentDate,
       CASE
           WHEN EnrollmentDate < DATE_SUB(CURRENT_DATE, INTERVAL 4 YEAR) THEN 'Senior'
           ELSE 'Junior'
       END AS StudentLevel
FROM Students
ORDER BY StudentID;
