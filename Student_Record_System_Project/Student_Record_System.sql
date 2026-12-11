--Design tables to store student details, grades, and attendance.
 
 --CREATE STUDENTS TABLE
 CREATE TABLE students(
 student_id INT PRIMARY KEY,
 student_name VARCHAR(80),
 department VARCHAR(20),
 status VARCHAR(80)
 )
 
 --CREATE GRADE TABLE
 
 CREATE TABLE grade(
 grade_id INT PRIMARY KEY,
 student_id INT,
 subject VARCHAR(50),
 marks INT,
 grade VARCHAR(6),
 FOREIGN KEY (student_id) REFERENCES students (student_id)
 )
 
 --CREATE ATTENDANCE TABLE
 CREATE TABLE attendance (
 attendance_id INT PRIMARY KEY,
 student_id INT,
 total_classes INT,
 attended_classes INT,
 attendance_percentage NUMERIC(5,2),
 FOREIGN KEY (student_id) REFERENCES students (student_id)
 )

 --INSERT STUDENT TABLE VALUES
 
 INSERT INTO public.students VALUES
 (1,'Anju','IT','Active'),
 (2,'Rahul','CSE','Active'),
 (3,'Priya','ECE','Active'),
 (4,'Amit','IT','Inactive'),
 (5,'Sneha','CSE','Active')
 
 --INSERT GRADE TABLE VALUES
 
 INSERT INTO public.grade VALUES
 (101,1,'SQL',85,'A'),
 (102,2,'SQL',72,'B'),
 (103,3,'SQL',68,'C'),
 (104,4,'SQL',55,'D'),
 (105,5,'SQL',90,'A')

--INSERT ATTENDANCE TABLE VALUES

INSERT INTO public.attendance VALUES
(201,1,100,82,82),
(202,2,100,76,76),
(203,3,100,70,70),
(204,4,100,60,60),
(205,5,100,90,90)

--DISPLAY CREATED TABLES

SELECT * FROM public.students

SELECT * FROM public.grade

SELECT * FROM public.attendance

--Update student grades based on exam results.

UPDATE public.grade 
SET marks = 82, grade = 'A'
WHERE student_id = 2

SELECT * FROM public.grade

--Delete records of inactive students.

DELETE FROM public.grade
WHERE student_id = 4

DELETE FROM public.attendance 
WHERE student_id = 4

DELETE FROM public.students
WHERE student_id = 4

--Retrieve students with attendance below 75%

SELECT 
s.student_id,
s.student_name,
s.department,
a.attendance_percentage
FROM students s
JOIN attendance a
ON s.student_id = a.student_id
WHERE attendance_percentage < 75





 attendance_id INT PRIMARY KEY,
 student_id INT,
 total_classes INT,
 attended_classes INT,
 attendance_percentage NUMERIC(5,2),
 FOREIGN KEY (student_id) REFERENCES students (student_id)
 )