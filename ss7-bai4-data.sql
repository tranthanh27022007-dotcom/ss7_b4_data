CREATE DATABASE IF NOT EXISTS BlackFridaySale;
USE BlackFridaySale;

CREATE TABLE Courses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100),
    price DECIMAL(15, 2)
);

CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    course_id INT NULL,
    student_name VARCHAR(100)
);

INSERT INTO Courses (id, course_name, price) VALUES
(1, 'Lập trình Java', 500000),
(2, 'Thiết kế Web', 400000),
(3, 'Data Science', 600000), 
(4, 'Marketing Online', 300000);

INSERT INTO Enrollments (course_id, student_name) VALUES
(1, 'Nguyen Van A'),
(2, 'Tran Thi B'),
(NULL, 'Rác dữ liệu 1'), 
(NULL, 'Rác dữ liệu 2');

SELECT 
    c.id, 
    c.course_name, 
    c.price
FROM 
    Courses AS c
WHERE 
    NOT EXISTS (
        SELECT 1 
        FROM Enrollments AS e 
        WHERE e.course_id = c.id
    );

SELECT 
    * FROM 
    Courses
WHERE 
    id NOT IN (
        SELECT course_id 
        FROM Enrollments 
        WHERE course_id IS NOT NULL
    );
