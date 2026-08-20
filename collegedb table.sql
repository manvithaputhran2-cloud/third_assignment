CREATE DATABASE collegedb;
USE collegedb;
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL
);

INSERT INTO departments VALUES
(1, 'Information Technology'),
(2, 'Computer Science'),
(3, 'Electronics'),
(4, 'Mechanical');


CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    department_id INT,
    credits INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

INSERT INTO courses VALUES
(101, 'Database Management System', 1, 4),
(102, 'Python Programming', 1, 4),
(103, 'Data Structures', 2, 4),
(104, 'Digital Electronics', 3, 3),
(105, 'Thermodynamics', 4, 3);


CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    age INT,
    gender VARCHAR(10),
    department_id INT,
    marks DECIMAL(5,2),
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

INSERT INTO students VALUES
(1, 'Aarav', 19, 'Male', 1, 85),
(2, 'Ananya', 20, 'Female', 1, 92),
(3, 'Rahul', 19, 'Male', 2, 78),
(4, 'Sneha', 20, 'Female', 2, 88),
(5, 'Rohan', 21, 'Male', 3, 75),
(6, 'Priya', 19, 'Female', 3, 90),
(7, 'Arjun', 20, 'Male', 4, 82),
(8, 'Kavya', 21, 'Female', 4, 95),
(9, 'Vivek', 19, 'Male', 1, 76),
(10, 'Meera', 20, 'Female', 2, 89);
