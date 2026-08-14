-- ================================================
-- database creation & setup
-- ================================================
create database if not exists practical;
use practical;

-- 1. departments table
create table departments (
    department_id int primary key,
    department_name varchar(50) not null
);

insert into departments (department_id, department_name) values
(1, 'Computer Science'), (2, 'Information Technology'), (3, 'Electronics'), (4, 'Mechanical'), (5, 'Civil Engineering');

select * from departments;
update departments set department_name = 'Computer Engineering' where department_id = 1;
delete from departments where department_id = 5;

-- 2. faculty table
create table faculty (
    faculty_id int primary key,
    name varchar(50) not null,
    email varchar(50) not null,
    phone_number varchar(10) not null,
    department_id int not null,
    experience_years int not null default 0,
    foreign key (department_id) references departments(department_id)
);

insert into faculty (faculty_id, name, email, phone_number, department_id, experience_years) values
(1, 'Alice Johnson', 'alice@gmail.com', '9876500001', 1, 6), (2, 'Bob Smith', 'bob@gmail.com', '9876500002', 2, 4),
(3, 'Carol Brown', 'carol@gmail.com', '9876500003', 3, 8), (4, 'David Wilson', 'david@gmail.com', '9876500004', 4, 3),
(5, 'Emma Davis', 'emma@gmail.com', '9876500005', 5, 2);

select * from faculty;
update faculty set phone_number = '9999999999', email = 'alice.johnson@college.com' where faculty_id = 1;
delete from faculty where faculty_id = 5;

-- 3. courses table
create table courses (
    course_id int primary key,
    course_name varchar(50) not null,
    faculty_id int not null,
    foreign key (faculty_id) references faculty(faculty_id)
);

insert into courses (course_id, course_name, faculty_id) values
(101, 'Database Management', 1), (102, 'Web Development', 2),
(103, 'Digital Electronics', 3), (104, 'Engineering Mechanics', 4);

select * from courses;
update courses set course_name = 'Advanced Database Management' where course_id = 101;

-- 4. students table
create table students (
    student_id int primary key,
    name varchar(50) not null,
    dob date not null,
    gender varchar(10) not null,
    email varchar(50) not null,
    phone_number varchar(10) not null,
    address varchar(100) not null,
    admission_date date not null,
    department_id int not null,
    foreign key (department_id) references departments(department_id)
);

insert into students (student_id, name, dob, gender, email, phone_number, address, admission_date, department_id) values
(1, 'Rahul Shah', '2005-03-15', 'Male', 'rahul@gmail.com', '9876500001', 'Ahmedabad', '2023-07-01', 1),
(2, 'Priya Patel', '2005-06-20', 'Female', 'priya@gmail.com', '9876500002', 'Surat', '2023-07-01', 2),
(3, 'Aarav Mehta', '2004-11-10', 'Male', 'aarav@gmail.com', '9876500003', 'Vadodara', '2022-07-01', 1),
(4, 'Diya Desai', '2005-01-25', 'Female', 'diya@gmail.com', '9876500004', 'Rajkot', '2023-07-01', 3),
(5, 'Krish Joshi', '2004-09-18', 'Male', 'krish@gmail.com', '9876500005', 'Ahmedabad', '2022-07-01', 4);

select * from students;
update students set email = 'rahul.shah@college.com', phone_number = '9999999999', address = 'Surat' where student_id = 1;
delete from students where student_id = 5;

-- 5. enrollments table
create table enrollments (
    enrollment_id int primary key,
    student_id int not null,
    course_id int not null,
    enrollment_date date not null,
    foreign key (student_id) references students(student_id),
    foreign key (course_id) references courses(course_id)
);

insert into enrollments (enrollment_id, student_id, course_id, enrollment_date) values
(1, 1, 101, '2023-07-10'), (2, 1, 102, '2023-07-10'), (3, 2, 102, '2023-07-11'), (4, 3, 101, '2022-07-10');

select * from enrollments;
update enrollments set enrollment_date = '2023-08-01' where enrollment_id = 1;

-- 6. attendance table
create table attendance (
    attendance_id int primary key,
    student_id int not null,
    course_id int not null,
    attendance_date date not null,
    status varchar(10) not null,
    foreign key (student_id) references students(student_id),
    foreign key (course_id) references courses(course_id)
);

insert into attendance (attendance_id, student_id, course_id, attendance_date, status) values
(1, 1, 101, '2023-08-01', 'Present'), (2, 1, 102, '2023-08-01', 'Absent'),
(3, 2, 102, '2023-08-01', 'Present'), (4, 3, 101, '2023-08-01', 'Present');

select * from attendance;
update attendance set status = 'Present' where attendance_id = 2;

-- 7. grades table
create table grades (
    grade_id int primary key,
    student_id int not null,
    course_id int not null,
    marks_obtained int not null,
    grade varchar(2) not null,
    foreign key (student_id) references students(student_id),
    foreign key (course_id) references courses(course_id)
);

insert into grades (grade_id, student_id, course_id, marks_obtained, grade) values
(1, 1, 101, 85, 'A'), (2, 1, 102, 72, 'B'), (3, 2, 102, 91, 'A+'), (4, 3, 101, 68, 'B');

select * from grades;
update grades set marks_obtained = 88, grade = 'A' where grade_id = 1;

-- ================================================
-- practical queries & tasks
-- ================================================

-- 2.1 Get students enrolled in the Computer Science Department.
select s.* from students s join departments d on s.department_id = d.department_id 
where d.department_name = 'Computer Science';

-- 2.2 Retrieve the top 10 highest-scoring students.
select s.student_id, s.name, g.marks_obtained from students s
join grades g on s.student_id = g.student_id order by g.marks_obtained desc limit 10;

-- 2.3 Find students with attendance below 75%.
select s.student_id, s.name, round(avg(a.status = 'Present') * 100, 2) as attendance_pct
from students s join attendance a on s.student_id = a.student_id
group by s.student_id, s.name having attendance_pct < 75;

-- 4.1 List students alphabetically by name.
select * from students order by name;

-- 4.2 Count the number of students enrolled in each department.
select d.department_id, d.department_name, count(s.student_id) as student_count
from departments d left join students s on d.department_id = s.department_id
group by d.department_id, d.department_name;

-- 4.3 Show the average marks per course.
select c.course_id, c.course_name, avg(g.marks_obtained) as avg_marks
from courses c join grades g on c.course_id = g.course_id group by c.course_id, c.course_name;

-- 5.1 Find the average attendance percentage of students.
select round(avg(status = 'Present') * 100, 2) as avg_attendance from attendance;

-- 5.2 Identify the highest and lowest marks obtained in each course.
select course_id, max(marks_obtained) as max_marks, min(marks_obtained) as min_marks
from grades group by course_id;

-- 5.3 Calculate the total number of students per department.
select d.department_name, count(s.student_id) as total_students
from departments d left join students s on d.department_id = s.department_id group by d.department_name;

-- 6.1 Ensure students cannot enroll in the same course multiple times.
alter table enrollments add constraint unique_student_course unique (student_id, course_id);

-- 6.2 Link faculty members to the courses they teach.
select f.name as faculty_name, c.course_name from faculty f join courses c on f.faculty_id = c.faculty_id;

-- 7.1 Retrieve student details along with their department using INNER JOIN.
select s.*, d.department_name from students s inner join departments d on s.department_id = d.department_id;

-- 7.2 Get students who have not enrolled in any course using LEFT JOIN.
select s.* from students s left join enrollments e on s.student_id = e.student_id where e.enrollment_id is null;

-- 7.3 List courses that have no faculty assigned using RIGHT JOIN.
select c.* from faculty f right join courses c on f.faculty_id = c.faculty_id where f.faculty_id is null;

-- 7.4 Show students without grades using FULL OUTER JOIN.
select s.student_id, s.name, g.grade_id, g.marks_obtained from students s left join grades g on s.student_id = g.student_id
union
select s.student_id, s.name, g.grade_id, g.marks_obtained from grades g left join students s on s.student_id = g.student_id;

-- 8.1 Find students with marks above the average score.
select s.student_id, s.name, g.marks_obtained from students s join grades g on s.student_id = g.student_id
where g.marks_obtained > (select avg(marks_obtained) from grades);

-- 8.2 Retrieve courses taught by faculty members with at least 5 years of experience.
select c.* from courses c join faculty f on c.faculty_id = f.faculty_id where f.experience_years >= 5;

-- 8.3 Identify students who have missed more than 10 classes.
select s.student_id, s.name, count(*) as missed_classes from students s join attendance a on s.student_id = a.student_id
where a.status = 'Absent' group by s.student_id, s.name having missed_classes > 10;

-- 9.1 Extract the month from attendance_date.
select attendance_id, month(attendance_date) as attendance_month from attendance;

-- 9.2 Calculate the number of years since a student's admission.
select student_id, name, timestampdiff(year, admission_date, curdate()) as years from students;

-- 9.3 Format attendance_date as DD-MM-YYYY.
select attendance_id, date_format(attendance_date, '%d-%m-%Y') as attendance_date from attendance;

-- 10.1 Convert all faculty names to uppercase.
select faculty_id, upper(name) as name from faculty;

-- 10.2 Trim unnecessary spaces from student names.
select student_id, trim(name) as name from students;

-- 10.3 Replace NULL email fields with "Email Not Provided".
select student_id, coalesce(email, 'Email Not Provided') as email from students;

-- 11.1 Rank students based on their overall marks.
select s.student_id, s.name, sum(g.marks_obtained) as total_marks,
       rank() over(order by sum(g.marks_obtained) desc) as student_rank
from students s join grades g on s.student_id = g.student_id group by s.student_id, s.name;

-- 11.2 Show the cumulative attendance percentage per course.
select course_id, attendance_date,
       round(avg(status = 'Present') over(partition by course_id order by attendance_date) * 100, 2) as cumulative_attendance
from attendance;

-- 11.3 Display the running total of students enrolled per month.
select month(enrollment_date) as month, count(distinct student_id) as monthly_students,
       sum(count(distinct student_id)) over(order by month(enrollment_date)) as running_total
from enrollments group by month(enrollment_date);

-- 12.1 Assign student performance levels based on marks_obtained.
select student_id, marks_obtained,
       case when marks_obtained > 90 then 'Excellent'
            when marks_obtained >= 75 then 'Good' else 'Needs Improvement' end as performance_level
from grades;

-- 12.2 Categorize attendance records.
select s.student_id, s.name, round(avg(a.status = 'Present') * 100, 2) as attendance_pct,
       case when avg(a.status = 'Present') * 100 > 80 then 'Regular'
            when avg(a.status = 'Present') * 100 >= 50 then 'Irregular' else 'Defaulter' end as category
from students s join attendance a on s.student_id = a.student_id group by s.student_id, s.name;