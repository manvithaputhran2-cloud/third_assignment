

SELECT * FROM students;

SELECT student_name, marks
FROM students;


SELECT *
FROM students
WHERE marks > 80;

SELECT *
FROM students
WHERE gender = 'Female';
SELECT *
FROM students
ORDER BY marks DESC;


SELECT COUNT(*) AS total_students
FROM students;

SELECT AVG(marks) AS average_marks
FROM students;


SELECT MAX(marks) AS highest_marks
FROM students;


SELECT MIN(marks) AS lowest_marks
FROM students;


SELECT SUM(marks) AS total_marks
FROM students;

SELECT department_id, COUNT(*) AS student_count
FROM students
GROUP BY department_id;


SELECT department_id, AVG(marks) AS average_marks
FROM students
GROUP BY department_id;


SELECT department_id, MAX(marks) AS highest_marks
FROM students
GROUP BY department_id;


SELECT department_id, SUM(marks) AS total_marks
FROM students
GROUP BY department_id;
SELECT 
    students.student_id,
    students.student_name,
    departments.department_name,
    students.marks
FROM students
JOIN departments
ON students.department_id = departments.department_id;