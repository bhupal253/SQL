use collage_db;

                        -- 1.1 CRTEATING TABLE DEPARTMENTS
create table departments(
dep_id int primary key auto_increment,
dep_name varchar(20)not null unique);

insert into departments(dep_name)values
("CSE"),
("ECE"),
("EEE"),
("CIVIL"),
("MECH");

select * from departments ORDER BY dep_id asc;

                        --  1.2.CRTEATING TABLE STUDENT
create table student(
student_id int primary key auto_increment,
name varchar(30) not null ,
dep_id int not null,
marks int not null,
DOB int not null,
foreign key (dep_id) references departments(dep_id)
);


alter table student MODIFY column dob date not null;

insert into student(name,dep_id,marks,DOB)values
("Raghu",4,89,"2001/04/24"),
("Pja",2,90,"2001/09/20"),
("Dhaya",3,85,"2002/07/14"),
("Linga",1,79,"2001/03/15"),
("Priya",1,96,"2000/08/27");

select * from student inner join departments on student.dep_id=departments.dep_id;

                    --  1.3. CRTEATING TABLE COURSES
create table courses(cros_id int primary key,cors_name varchar(30)not null,dep_id int not null);

alter table courses rename column cros_id to courses_id;
alter table courses rename column cros_name to courses_name;



insert into courses(courses_id,courses_name,dep_id)values
(1,"Python",1),
(2,"Electronics",2),
(3,"Electrical",3),
(4,"Construction",4),
(5,"automobile",5);

select * from courses  inner join departments on courses.dep_id=departments.dep_id;

                   -- 1.4.CRTEATING TABLE ENROLLMENTS
create table enrollment(
enroll_id int primary key auto_increment,
student_id int not null,
courses_id int not null,
enrollment_date date not null,
FOREIGN KEY (student_id) REFERENCES students(student_id),
FOREIGN KEY (courses_id) REFERENCES courses(courses_id)
);

insert into enrollment(student_id,courses_id,enrollment_date)values
(6,1,"2024/06/21"),
(7,2,"2024/06/24"),
(8,3,"2024/07/18"),
(9,4,"2024/06/30"),
(10,5,"2024/07/09");

select * from enrollment;

					-- 	 	2. Data Insertion
insert into student values
(11,"Saithma",2,45,"2000/01/01"),
(12,"Genus",3,79,"2000/08/20"),
(13,"King",4,99,"2001/06/11");

insert into courses values
(6,"onepunch",2),
(7,"mechine",3),
(8,"strongest",4);

update student set marks=100 where student_id=11 ;
delete from departments where dep_id=5;

                          -- 3.QUERIES TO IMPLEMENT

-- --1. Retrieve all students along with their department names (INNER JOIN)
SELECT s.student_id,s.name AS student_name,d.dep_name AS department_name,s.marks,s.dob
FROM student s INNER JOIN departments d ON s.dep_id = d.dep_id;

-- 2. Find the average marks department-wise using GROUP BY and aggregate functions.
SELECT d.dep_name,AVG(s.marks) AS avg_marks
FROM student s JOIN departments d ON s.dep_id = d.dep_id GROUP BY d.dep_name;

-- 3. Get students who scored above the overall average marks (subquery).
SELECT  * FROM student WHERE marks>(select avg(marks)from student);

-- 4. Find all courses in which a specific student (by name) is enrolled (JOIN + WHERE).
SELECT s.name AS student_name,c.courses_name FROM enrollment e JOIN student s ON e.student_id = s.student_id 
JOIN courses c ON e.courses_id = c.courses_id WHERE s.name = 'Dhaya';

-- 5. List students whose names start with ‘A’ and marks greater than 60 (filtering operators).
SELECT * FROM student  WHERE marks>60 order by name asc;

-- 6. Show students along with their age in years (using date functions).
SELECT name ,dob,   TIMESTAMPDIFF(year,dob,curdate())as agelist from student;


-- 7. Display students who scored higher than all students in the Mechanical department (subquery with ALL).
select name,marks from student where marks >all
(select marks from student s join departments d ON s.dep_id = d.dep_id WHERE d.dep_name = 'CSE');

