-- ==========================================
-- SQL PART PROJECT
-- COLLEGE MANAGEMENT SYSTEM
-- ==========================================

CREATE DATABASE College_Management;
USE College_Management;

-- DEPARTMENTS TABLE

CREATE TABLE Departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL UNIQUE,
    location VARCHAR(100) NOT NULL
);

-- STUDENTS TABLE

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    age INT,
    gender VARCHAR(10),
    city VARCHAR(100),
    marks INT,
    dept_id INT,
    FOREIGN KEY (dept_id)
        REFERENCES Departments(dept_id)
);

-- COURSES TABLE

CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    dept_id INT,
    FOREIGN KEY (dept_id)
        REFERENCES Departments(dept_id)
);

-- ENROLLMENTS TABLE

CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    status VARCHAR(20) DEFAULT 'Active',

    FOREIGN KEY (student_id)
        REFERENCES Students(student_id),

    FOREIGN KEY (course_id)
        REFERENCES Courses(course_id),
        
    UNIQUE (student_id, course_id)
);


-- INSERT DEPARTMENT RECORDS

INSERT INTO Departments
(dept_id, dept_name, location)
VALUES
(1, 'Computer Science', 'Calicut'),
(2, 'Commerce', 'Kannur'),
(3, 'Mathematics', 'Kochi'),
(4, 'Management', 'Thrissur'),
(5, 'Statistics', 'Calicut'),
(6, 'Economics', 'Kozhikode');

-- STUDENT RECORDS

INSERT INTO Students
(student_id, student_name, age, gender, city, marks, dept_id)
VALUES
(101, 'Arjun', 21, 'Male', 'Calicut', 85, 1),
(102, 'Meera', 22, 'Female', 'Kochi', 92, 1),
(103, 'Rahul', 20, 'Male', 'Kannur', 67, 2),
(104, 'Anjali', 21, 'Female', 'Thrissur', 78, 2),
(105, 'Fahad', 23, 'Male', 'Malappuram', 55, 3),
(106, 'Sneha', 22, 'Female', 'Calicut', 88, 1),
(107, 'Nikhil', 20, 'Male', 'Kochi', 73, 4),
(108, 'Diya', 21, 'Female', 'Kannur', 95, 5),
(109, 'Akhil', 22, 'Male', 'Kozhikode', 45, 3),
(110, 'Riya', 20, 'Female', 'Calicut', 81, 2),
(111, 'Vishnu', 23, 'Male', 'Thrissur', 62, 4),
(112, 'Amaya', 21, 'Female', 'Kochi', 89, 5),
(113, 'Kiran', 22, 'Male', 'Kannur', 76, 6),
(114, 'Neha', 20, 'Female', 'Malappuram', 69, 6),
(115, 'Sameer', 23, 'Male', 'Calicut', 91, 1),
(116, 'Isha', 21, 'Female', 'Kochi', 84, 2);


-- INSERT COURSE RECORDS

INSERT INTO Courses
(course_id, course_name, dept_id)
VALUES
(201, 'Python', 1),
(202, 'SQL', 1),
(203, 'Accounting', 2),
(204, 'Business Studies', 2),
(205, 'Statistics', 5),
(206, 'Calculus', 3),
(207, 'Marketing', 4),
(208, 'Data Analytics', 1),
(209, 'Economics', 6),
(210, 'Physics', NULL);

-- ENROLLMENT RECORDS

INSERT INTO Enrollments
(enrollment_id, student_id, course_id, enrollment_date, status)
VALUES
(301, 101, 201, '2026-01-05', 'Active'),
(302, 101, 202, '2026-01-06', 'Active'),
(303, 102, 208, '2026-01-07', 'Active'),
(304, 103, 203, '2026-01-08', 'Active'),
(305, 104, 204, '2026-01-09', 'Active'),
(306, 105, 206, '2026-01-10', 'Completed'),
(307, 106, 201, '2026-01-11', 'Active'),
(308, 106, 202, '2026-01-12', 'Active'),
(309, 107, 207, '2026-01-13', 'Active'),
(310, 108, 205, '2026-01-14', 'Active'),
(311, 109, 206, '2026-01-15', 'Completed'),
(312, 110, 203, '2026-01-16', 'Active'),
(313, 111, 207, '2026-01-17', 'Active'),
(314, 112, 205, '2026-01-18', 'Active'),
(315, 113, 209, '2026-01-19', 'Active'),
(316, 114, 209, '2026-01-20', 'Completed'),
(317, 115, 208, '2026-01-21', 'Active'),
(318, 102, 201, '2026-01-22', 'Active'),
(319, 103, 204, '2026-01-23', 'Active'),
(320, 108, 208, '2026-01-24', 'Active'),
(321, 116, 208, '2026-01-30', 'Active');

SHOW TABLES;
SELECT * FROM Departments;
SELECT * FROM Students;
SELECT * FROM Courses;
SELECT * FROM Enrollments;

# PART 1 – DATA MANIPULATION

# Q1. Change the city of student Arjun from Calicut to Wayanad.
update Students set city = 'Wayanad' where student_id = 101;
# Q2. Update the marks of student Fahad from 55 to 72.
update Students set marks = 72
where student_id = 105;
# Q3. Change the enrollment status of student Rahul for the course Data Analytics to Completed.
update enrollments e join courses c on e.course_id = c.course_id
join students s on e.student_id = s.student_id
set e.status = 'completed' where s.student_id = 103 and c.course_id = 208;
# Q4. Delete the enrollment record with enrollment ID 321.
delete from enrollments
where enrollment_id = 321;
# Q5. Add a new student with the following details:
#     Student ID: 117
#     Name: Adithya
#     Age: 22
#     Gender: Male
#     City: Kannur
#     Marks: 86
#     Department ID: 1
insert into Students (student_id, student_name, age, gender, city, marks, dept_id)
values (117, 'Adithya', 22, 'Male', 'Kannur', 86, 1);
# PART 2 – TABLE STRUCTURE MODIFICATION

# Q6. Add a new column named email to the Students table with the data type VARCHAR(100).
alter table students
add column email varchar(100);
# Q7. Modify the age column in the Students table to use TINYINT as its data type.
alter table students
modify column age tinyint;
# Q8. Rename the location column in the Departments table to campus_location.
alter table departments
rename column location to campus_location;
# Q9. Add a UNIQUE constraint to the email column in the Students table.
alter table students
add constraint unique_email unique (email);
# Q10. Create a backup table named Student_Backup containing all records and columns from the Students table.
create table student_backup like students;
insert into student_backup select * from students;
select*from student_backup;
# PART 3 – DATA RETRIEVAL AND ANALYSIS

# Q11. Display the details of students who scored more than 75 marks.
select * from students
where marks > 75;
# Q12. Display the names and marks of female students who scored more than 80 marks.
select student_name, marks from students
where gender = 'female' and marks > 80;
# Q13. Display each department ID along with the average marks of its students.
select dept_id, avg(marks) as average_marks
from students group by dept_id;
# Q14. Display only departments whose average student marks are greater than 75.
select dept_id, avg(marks) as average_marks from students
group by dept_id having avg(marks) > 75;
# Q15. Display all student records, starting with the student who obtained the highest marks.
select * from students
order by marks desc;
# Q16. Display student names along with their respective department names.
select s.student_name, d.dept_name from students s
inner join departments d on s.dept_id = d.dept_id;
# Q17. Display all department names and their corresponding course names, including departments without courses and courses without an assigned department.
select d.dept_name, c.course_name from departments d 
left join courses c on d.dept_id = c.dept_id union
select d.dept_name, c.course_name from courses c left join departments d on 
c.dept_id = d.dept_id where d.dept_id is null;
# Q18. Using a subquery, find the names and marks of students who scored higher than the overall average marks of all students.
select student_name, marks from students
where marks > (select avg(marks) from students);
# Q19. Using a multi-row subquery, find the names of students who belong to departments offering one or more courses.
select student_name from students
where dept_id in (select dept_id from courses where dept_id is not null);

# PART 4 – DATABASE MAINTENANCE

# Q20. Remove all records from the Student_Backup table while keeping its structure intact.
truncate table student_backup;
# Q21. Delete the Student_Backup table completely from the database.
drop table student_backup;