-- =========================================================
-- FINAL PROJECT
-- =========================================================

-- Creating database
CREATE DATABASE Final_project;

-- Using database
USE Final_project;


-- =========================================================
-- 1. DEPARTMENTS TABLE
-- =========================================================

CREATE TABLE Departments (
    Department_ID INT PRIMARY KEY,
    Department_name VARCHAR(50) NOT NULL
);


-- Inserting data
INSERT INTO Departments (Department_ID, Department_name)
VALUES
(1, 'Computer Science'),
(2, 'Information Technology'),
(3, 'Electronics'),
(4, 'Mechanical Engineering'),
(5, 'Civil Engineering'),
(6, 'Mathematics');


-- Reading Departments
SELECT * FROM Departments LIMIT 5;


-- Updating the data
UPDATE Departments SET Department_name = 'Computer Engineering' WHERE Department_ID = 1;


-- =========================================================
-- 2. STUDENTS TABLE
-- =========================================================

CREATE TABLE Students (
    Student_ID INT PRIMARY KEY AUTO_INCREMENT,
    First_name VARCHAR(50) NOT NULL,
    Last_name VARCHAR(50) NOT NULL,
    Email VARCHAR(50) UNIQUE,
    BirthDate DATE,
    EnrollmentDate DATE
);


-- Inserting data
INSERT INTO Students
(Student_ID, First_name, Last_name, Email, BirthDate, EnrollmentDate)
VALUES
(1, 'Rahul', 'Shah', 'rahul.shah@univ.com', '2005-03-15', '2022-07-01'),
(2, 'Priya', 'Patel', 'priya.patel@univ.com', '2004-08-22', '2021-07-15'),
(3, 'Aarav', 'Mehta', 'aarav.mehta@univ.com', '2005-01-10', '2022-07-05'),
(4, 'Diya', 'Desai', 'diya.desai@univ.com', '2004-11-30', '2021-07-20'),
(5, 'Krish', 'Joshi', 'krish.joshi@univ.com', '2005-06-18', '2022-07-10'),
(6, 'Ananya', 'Patel', 'ananya.patel@univ.com', '2005-09-25', '2022-07-12'),
(7, 'Rohan', 'Shah', 'rohan.shah@univ.com', '2004-04-12', '2021-07-25'),
(8, 'Isha', 'Mehta', 'isha.mehta@univ.com', '2005-12-05', '2022-07-18'),
(9, 'Dev', 'Trivedi', 'dev.trivedi@univ.com', '2004-07-19', '2021-07-30'),
(10, 'Mira', 'Joshi', 'mira.joshi@univ.com', '2005-02-28', '2022-07-22');


-- Reading Students table
SELECT * FROM Students LIMIT 5;


-- Updating the data
UPDATE Students SET Last_name = 'Sharma' WHERE Student_ID = 1;


-- =========================================================
-- 3. COURSES TABLE
-- =========================================================

CREATE TABLE Courses (
    Course_ID INT PRIMARY KEY AUTO_INCREMENT,
    Course_name VARCHAR(50) NOT NULL,
    Department_ID INT,
    Credits INT,

    FOREIGN KEY (Department_ID)
        REFERENCES Departments(Department_ID)
);


-- Inserting data
INSERT INTO Courses
(Course_ID, Course_name, Department_ID, Credits)
VALUES
(101, 'Introduction to SQL', 1, 3),
(102, 'Data Structures', 1, 4),
(103, 'Python Programming', 2, 3),
(104, 'Web Development', 2, 4),
(105, 'Digital Electronics', 3, 3),
(106, 'Circuit Theory', 3, 4),
(107, 'Thermodynamics', 4, 4),
(108, 'Engineering Mechanics', 4, 3),
(109, 'Structural Engineering', 5, 4),
(110, 'Environmental Engineering', 5, 3),
(111, 'Calculus', 6, 4),
(112, 'Linear Algebra', 6, 3);


-- Reading Courses table
SELECT * FROM Courses LIMIT 5;


-- Updating the data
UPDATE Courses SET Course_name = 'Advanced SQL' WHERE Course_ID = 101;


-- =========================================================
-- 4. INSTRUCTORS TABLE
-- =========================================================

CREATE TABLE Instructors (
    Instructor_ID INT PRIMARY KEY AUTO_INCREMENT,
    First_name VARCHAR(50) NOT NULL,
    Last_name VARCHAR(50) NOT NULL,
    Email VARCHAR(50) UNIQUE,
    Department_ID INT,
    Salary DECIMAL(10,2),

    FOREIGN KEY (Department_ID)
        REFERENCES Departments(Department_ID)
);


-- Inserting data
INSERT INTO Instructors
(Instructor_ID, First_name, Last_name, Email, Department_ID, Salary)
VALUES
(1, 'Alice', 'Johnson', 'alice.johnson@univ.com', 1, 65000),
(2, 'Bob', 'Lee', 'bob.lee@univ.com', 2, 62000),
(3, 'Michael', 'Brown', 'michael.brown@univ.com', 3, 60000),
(4, 'Sarah', 'Wilson', 'sarah.wilson@univ.com', 4, 68000),
(5, 'David', 'Taylor', 'david.taylor@univ.com', 5, 64000),
(6, 'Emily', 'Davis', 'emily.davis@univ.com', 1, 70000),
(7, 'James', 'Anderson', 'james.anderson@univ.com', 2, 61000),
(8, 'Sophia', 'Martin', 'sophia.martin@univ.com', 3, 63000),
(9, 'Daniel', 'Thomas', 'daniel.thomas@univ.com', 4, 67000),
(10, 'Olivia', 'Moore', 'olivia.moore@univ.com', 5, 66000),
(11, 'Robert', 'Clark', 'robert.clark@univ.com', 6, 72000);


-- Reading Instructors table
SELECT * FROM Instructors LIMIT 5;


-- Updating the data
UPDATE Instructors SET Last_name = 'Smith' WHERE Instructor_ID = 1;


-- =========================================================
-- 5. ENROLLMENTS TABLE
-- =========================================================

CREATE TABLE Enrollments (
    Enrollment_ID INT PRIMARY KEY,
    Student_ID INT,
    Course_ID INT,
    EnrollmentDate DATE,

    FOREIGN KEY (Student_ID)
        REFERENCES Students(Student_ID),

    FOREIGN KEY (Course_ID)
        REFERENCES Courses(Course_ID)
);


-- Inserting data
INSERT INTO Enrollments 
(Enrollment_ID, Student_ID, Course_ID, EnrollmentDate)
VALUES
(1, 1, 101, '2022-08-01'),
(2, 2, 102, '2021-08-01'),
(3, 3, 103, '2022-08-05'),
(4, 4, 104, '2021-08-05'),
(5, 5, 105, '2022-08-10'),
(6, 6, 106, '2022-08-12'),
(7, 7, 107, '2021-08-15'),
(8, 8, 108, '2022-08-18'),
(9, 9, 109, '2021-08-20'),
(10, 10, 110, '2022-08-22'),
(11, 1, 102, '2022-08-25'),
(12, 2, 103, '2021-08-25'),
(13, 3, 104, '2022-08-28'),
(14, 4, 105, '2021-08-28'),
(15, 5, 101, '2022-09-01');


-- Reading Enrollments table
SELECT * FROM Enrollments LIMIT 5;


-- Updating the data
UPDATE Enrollments SET Course_ID = 103 WHERE Enrollment_ID = 1;


-- Deleting data

DELETE FROM Enrollments WHERE Enrollment_ID = 15;


-- =========================================================
-- Q2. Retrieve students who enrolled after the year 2022.
-- =========================================================

SELECT *
FROM Students
WHERE EnrollmentDate >= '2023-01-01';


-- =========================================================
-- Q3. Retrieve courses offered by the Mathematics department with a limit of 5 courses.
-- =========================================================

SELECT c.*
FROM Courses c
JOIN Departments d
    ON c.Department_ID = d.Department_ID
WHERE d.Department_name = 'Mathematics'
LIMIT 5;


-- =========================================================
-- Q4. Get the number of students enrolled in each course,filtering for courses with more than 5 students.
-- =========================================================

SELECT
    c.Course_ID,
    c.Course_name,
    COUNT(e.Student_ID) AS StudentCount
FROM Courses c
JOIN Enrollments e
    ON c.Course_ID = e.Course_ID
GROUP BY c.Course_ID, c.Course_name
HAVING COUNT(e.Student_ID) > 5;


-- =========================================================
-- Q5. Find students who are enrolled in both Introduction to SQL and Data Structures.
-- =========================================================

SELECT
    s.Student_ID,
    s.First_name,
    s.Last_name
FROM Students s
JOIN Enrollments e
    ON s.Student_ID = e.Student_ID
JOIN Courses c
    ON e.Course_ID = c.Course_ID
WHERE c.Course_name IN ('Introduction to SQL', 'Data Structures')
GROUP BY
    s.Student_ID,
    s.First_name,
    s.Last_name
HAVING COUNT(DISTINCT c.Course_name) = 2;


-- =========================================================
-- Q6. Find students who are either enrolled in Introduction to SQL or Data Structures.
-- =========================================================

SELECT DISTINCT
    s.Student_ID,
    s.First_name,
    s.Last_name
FROM Students s
JOIN Enrollments e
    ON s.Student_ID = e.Student_ID
JOIN Courses c
    ON e.Course_ID = c.Course_ID
WHERE c.Course_name IN ('Introduction to SQL', 'Data Structures');


-- =========================================================
-- Q7. Calculate the average number of credits for all courses.
-- =========================================================

SELECT AVG(Credits) AS AverageCredits
FROM Courses;


-- =========================================================
-- Q8. Find the maximum salary of instructorsin the Computer Science department.
-- =========================================================

SELECT MAX(i.Salary) AS MaximumSalary
FROM Instructors i
JOIN Departments d
    ON i.Department_ID = d.Department_ID
WHERE d.Department_name = 'Computer Engineering';


-- =========================================================
-- Q9. Count the number of students enrolled in each department.
-- =========================================================

SELECT
    d.Department_ID,
    d.Department_name,
    COUNT(DISTINCT e.Student_ID) AS StudentCount
FROM Departments d
JOIN Courses c
    ON d.Department_ID = c.Department_ID
JOIN Enrollments e
    ON c.Course_ID = e.Course_ID
GROUP BY
    d.Department_ID,
    d.Department_name;


-- =========================================================
-- Q10. INNER JOIN: Retrieve students and their corresponding courses.
-- =========================================================

SELECT
    s.Student_ID,
    s.First_name,
    s.Last_name,
    c.Course_ID,
    c.Course_name
FROM Students s
INNER JOIN Enrollments e
    ON s.Student_ID = e.Student_ID
INNER JOIN Courses c
    ON e.Course_ID = c.Course_ID;


-- =========================================================
-- Q11. LEFT JOIN: Retrieve all students and their
-- corresponding courses, if any.
-- =========================================================

SELECT
    s.Student_ID,
    s.First_name,
    s.Last_name,
    c.Course_ID,
    c.Course_name
FROM Students s
LEFT JOIN Enrollments e
    ON s.Student_ID = e.Student_ID
LEFT JOIN Courses c
    ON e.Course_ID = c.Course_ID;


-- =========================================================
-- Q12. Subquery: Find students enrolled in courses
-- that have more than 10 students.
-- =========================================================

SELECT DISTINCT
    s.Student_ID,
    s.First_name,
    s.Last_name
FROM Students s
JOIN Enrollments e
    ON s.Student_ID = e.Student_ID
WHERE e.Course_ID IN (
    SELECT Course_ID
    FROM Enrollments
    GROUP BY Course_ID
    HAVING COUNT(Student_ID) > 10
);


-- =========================================================
-- Q13. Extract the year from the EnrollmentDate of students.
-- =========================================================

SELECT
    Student_ID,
    EnrollmentDate,
    YEAR(EnrollmentDate) AS EnrollmentYear
FROM Students;


-- =========================================================
-- Q14. Concatenate the instructor's first and last name.
-- =========================================================

SELECT
    Instructor_ID,
    CONCAT(First_name, ' ', Last_name) AS InstructorName
FROM Instructors;


-- =========================================================
-- Q15. Calculate the running total of students enrolled in courses.
-- =========================================================

SELECT
    e.Enrollment_ID,
    e.Student_ID,
    e.Course_ID,
    e.EnrollmentDate,
    COUNT(*) OVER (
        ORDER BY e.EnrollmentDate, e.Enrollment_ID
    ) AS RunningTotal
FROM Enrollments e
ORDER BY e.EnrollmentDate, e.Enrollment_ID;


-- =========================================================
-- Q16. Label students as 'Senior' or 'Junior' based on their year of enrollment.If enrollment is more than 4 years ago = Senior, otherwise = Junior.
-- =========================================================

SELECT
    Student_ID,
    First_name,
    Last_name,
    EnrollmentDate,
    CASE
        WHEN EnrollmentDate < DATE_SUB(CURDATE(), INTERVAL 4 YEAR)
            THEN 'Senior'
        ELSE 'Junior'
    END AS StudentStatus
FROM Students;