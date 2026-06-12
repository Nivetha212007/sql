CREATE DATABASE StudentDBs;
USE StudentDBs;


CREATE TABLE Departments (
    dept_id INT AUTO_INCREMENT PRIMARY KEY,
    dept_name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    age INT CHECK(age >= 17),
    gender VARCHAR(10),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15) UNIQUE,
    join_date DATE,
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id)
);

CREATE TABLE Courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    fee DECIMAL(10,2) CHECK(fee > 0),
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id)
);

CREATE TABLE Faculty (
    faculty_id INT AUTO_INCREMENT PRIMARY KEY,
    faculty_name VARCHAR(100) NOT NULL,
    salary DECIMAL(10,2) CHECK(salary >= 0),
    experience INT,
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id)
);

CREATE TABLE Enrollments (
    student_id INT,
    course_id INT,
    enroll_date DATE,
    PRIMARY KEY(student_id, course_id),
    FOREIGN KEY(student_id) REFERENCES Students(student_id),
    FOREIGN KEY(course_id) REFERENCES Courses(course_id)
);

CREATE TABLE Marks (
    student_id INT,
    course_id INT,
    marks INT CHECK(marks BETWEEN 0 AND 100),
    PRIMARY KEY(student_id, course_id),
    FOREIGN KEY(student_id) REFERENCES Students(student_id),
    FOREIGN KEY(course_id) REFERENCES Courses(course_id)
);


CREATE TABLE Attendance (
    student_id INT PRIMARY KEY,
    attendance_percentage DECIMAL(5,2) DEFAULT 75,
    FOREIGN KEY(student_id) REFERENCES Students(student_id)
);

INSERT INTO Departments (dept_name) VALUES
('IT'),
('CSE'),
('ECE'),
('EEE');

INSERT INTO Students
(student_name, age, gender, email, phone, join_date, dept_id)
VALUES
('Arun',21,'Male','arun@gmail.com','9876543210','2024-06-01',1),
('Bala',20,'Male','bala@gmail.com','9876543211','2023-07-15',2),
('Anitha',22,'Female','anitha@gmail.com','9876543212','2024-01-10',1),
('Divya',19,'Female','divya@gmail.com','9876543213','2022-09-05',3),
('Kumar',23,'Male','kumar@gmail.com','9876543214','2024-03-12',4);


INSERT INTO Courses (course_name, fee, dept_id) VALUES
('DBMS',6000,1),
('Python',5500,2),
('Networks',4500,3),
('Power Systems',7000,4);

INSERT INTO Faculty (faculty_name, salary, experience, dept_id) VALUES
('Ravi',55000,6,1),
('Priya',48000,4,2),
('John',60000,8,3),
('Meena',70000,10,4);

INSERT INTO Enrollments VALUES
(1,1,'2024-06-01'),
(2,2,'2024-06-01'),
(3,1,'2024-06-01'),
(4,3,'2024-06-01'),
(5,4,'2024-06-01');

INSERT INTO Marks VALUES
(1,1,95),
(2,2,88),
(3,1,92),
(4,3,75),
(5,4,80);

INSERT INTO Attendance VALUES
(1,95),
(2,90),
(3,88),
(4,92),
(5,85);


SELECT * FROM Students;

SELECT student_name, email FROM Students;

SELECT * FROM Students WHERE age > 20;

SELECT s.*
FROM Students s
JOIN Departments d ON s.dept_id = d.dept_id
WHERE d.dept_name = 'IT';

SELECT * FROM Courses WHERE fee > 5000;

SELECT * FROM Students
WHERE student_name LIKE 'A%';

SELECT * FROM Faculty
WHERE experience > 5;

SELECT s.student_name, m.marks
FROM Students s
JOIN Marks m ON s.student_id = m.student_id
ORDER BY m.marks DESC;

SELECT s.student_name, m.marks
FROM Students s
JOIN Marks m ON s.student_id = m.student_id
ORDER BY m.marks DESC
LIMIT 5;

SELECT *
FROM Students
WHERE YEAR(join_date) > 2023;


SELECT COUNT(*) AS Total_Students FROM Students;

SELECT AVG(marks) AS Average_Marks FROM Marks;

SELECT MAX(marks) AS Highest_Marks FROM Marks;

SELECT MIN(attendance_percentage) AS Lowest_Attendance
FROM Attendance;

SELECT SUM(fee) AS Total_Fees
FROM Courses;

SELECT dept_id, COUNT(*) AS Student_Count
FROM Students
GROUP BY dept_id;

SELECT course_id, AVG(marks) AS Average_Marks
FROM Marks
GROUP BY course_id;

SELECT MAX(salary) AS Maximum_Salary
FROM Faculty;

SELECT MIN(fee) AS Minimum_Fee
FROM Courses;

SELECT COUNT(*) AS Attendance_Records
FROM Attendance;


SELECT dept_id, COUNT(*) AS Student_Count
FROM Students
GROUP BY dept_id;

SELECT s.dept_id, AVG(m.marks) AS Avg_Marks
FROM Students s
JOIN Marks m ON s.student_id = m.student_id
GROUP BY s.dept_id;

SELECT course_id, SUM(fee) AS Total_Fee
FROM Courses
GROUP BY course_id;

SELECT gender, COUNT(*) AS Count
FROM Students
GROUP BY gender;

SELECT course_id, COUNT(student_id) AS Enrolled_Students
FROM Enrollments
GROUP BY course_id;

SELECT s.dept_id, MAX(m.marks) AS Highest_Marks
FROM Students s
JOIN Marks m ON s.student_id = m.student_id
GROUP BY s.dept_id;

SELECT AVG(attendance_percentage) AS Avg_Attendance
FROM Attendance;

SELECT dept_id, COUNT(*) AS Faculty_Count
FROM Faculty
GROUP BY dept_id;

SELECT YEAR(join_date) AS Year_Joined,
COUNT(*) AS Student_Count
FROM Students
GROUP BY YEAR(join_date);

SELECT dept_id, AVG(salary) AS Avg_Salary
FROM Faculty
GROUP BY dept_id;


SELECT s.student_name, d.dept_name
FROM Students s
INNER JOIN Departments d
ON s.dept_id = d.dept_id;

SELECT s.student_name, c.course_name
FROM Students s
INNER JOIN Enrollments e
ON s.student_id = e.student_id
INNER JOIN Courses c
ON e.course_id = c.course_id;

SELECT f.faculty_name, d.dept_name
FROM Faculty f
INNER JOIN Departments d
ON f.dept_id = d.dept_id;

SELECT s.student_name, c.course_name, m.marks
FROM Marks m
JOIN Students s
ON m.student_id = s.student_id
JOIN Courses c
ON m.course_id = c.course_id;

SELECT s.student_name, a.attendance_percentage
FROM Students s
JOIN Attendance a
ON s.student_id = a.student_id;
