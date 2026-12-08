create database universitydb;
use universitydb;

create table departments (
    departmentid int primary key auto_increment,
    departmentname varchar(100) not null
);

insert into departments (departmentid, departmentname) values 
(1, 'computer science'),
(2, 'mathematics'),
(3, 'physics');

create table students (
    studentid int primary key auto_increment,
    firstname varchar(50) not null,
    lastname varchar(50) not null,
    email varchar(100) unique not null,
    birthdate date,
    enrollmentdate date
);

insert into students (studentid, firstname, lastname, email, birthdate, enrollmentdate) values 
(1, 'john', 'doe', 'john.doe@email.com', '2000-01-15', '2022-08-01'),
(2, 'jane', 'smith', 'jane.smith@email.com', '1999-05-25', '2021-08-01'),
(3, 'om', 'jani', 'om1012@email.com', '2001-03-10', '2023-01-15'),
(4, 'shlok', 'shah', 'shlok.s@email.com', '2000-11-20', '2022-09-01'),
(5, 'parth', 'dholakia', 'parth.d@email.com', '1998-07-05', '2019-08-01');

create table courses (
    courseid int primary key auto_increment,
    coursename varchar(100) not null,
    departmentid int,
    credits int,
    foreign key (departmentid) references departments(departmentid)
);

insert into courses (courseid, coursename, departmentid, credits) values 
(101, 'introduction to sql', 1, 3),
(102, 'data structures', 2, 4),
(103, 'FOC', 2, 4),
(104, 'python', 3, 3);


create table instructors (
    instructorid int primary key auto_increment,
    firstname varchar(50) not null,
    lastname varchar(50) not null,
    email varchar(100) unique not null,
    departmentid int,
    salary decimal(10,2),
    foreign key (departmentid) references departments(departmentid)
);
insert into instructors (instructorid, firstname, lastname, email, departmentid, salary) values 
(1, 'alice', 'johnson', 'alice.johnson@univ.com', 1, 85000.00),
(2, 'bob', 'lee', 'bob.lee@univ.com', 2, 78000.00),
(3, 'rishit', 'pandya', 'rishit.p@univ.com', 1, 92000.00);

create table enrollments (
    enrollmentid int primary key auto_increment,
    studentid int,
    courseid int,
    enrollmentdate date,
    foreign key (studentid) references students(studentid),
    foreign key (courseid) references courses(courseid)
);

insert into enrollments (enrollmentid, studentid, courseid, enrollmentdate) values 
(1, 1, 101, '2022-08-01'),
(2, 2, 102, '2021-08-01'),
(3, 1, 102, '2022-08-01'),
(4, 3, 101, '2023-01-15'),
(5, 4, 101, '2022-09-01'),
(6, 5, 101, '2019-08-01'),
(7, 2, 101, '2021-08-01'),
(8, 3, 102, '2023-01-15'),
(9, 4, 103, '2022-09-01'),
(10, 5, 104, '2019-08-01');

select * from students;
update students set email = 'om.j@email.com' where studentid = 3;

select * from students 
where enrollmentdate > '2022-12-31';

select c.coursename, c.credits 
from courses c join departments d 
on c.departmentid = d.departmentid
where d.departmentname = 'mathematics' limit 5;

select courseid, count(studentid) as total_students
from enrollments group by courseid
having count(studentid) > 1;

select s.firstname, s.lastname
from students s
join enrollments e1 on s.studentid = e1.studentid
join courses c1 on e1.courseid = c1.courseid
join enrollments e2 on s.studentid = e2.studentid
join courses c2 on e2.courseid = c2.courseid
where c1.coursename = 'introduction to sql' and c2.coursename = 'data structures';

select distinct s.firstname, s.lastname
from students s
join enrollments e on s.studentid = e.studentid
join courses c on e.courseid = c.courseid
where c.coursename in ('introduction to sql', 'data structures');

select avg(credits) as average_credits from courses;

select max(i.salary) as max_cs_salary
from instructors i
join departments d on i.departmentid = d.departmentid
where d.departmentname = 'computer science';

select d.departmentname, count(distinct e.studentid) as students_enrolled
from departments d
join courses c on d.departmentid = c.departmentid
join enrollments e on c.courseid = e.courseid
group by d.departmentname;

select s.firstname, s.lastname, c.coursename
from students s
inner join enrollments e on s.studentid = e.studentid
inner join courses c on e.courseid = c.courseid;

select s.firstname, s.lastname, c.coursename
from students s
left join enrollments e on s.studentid = e.studentid
left join courses c on e.courseid = c.courseid;

select firstname, lastname 
from students 
where studentid in (
    select studentid 
    from enrollments 
    where courseid in (
        select courseid 
        from enrollments 
        group by courseid 
        having count(studentid) > 10
    )
);

select studentid, firstname, enrollmentdate, year(enrollmentdate) as enrollment_year
from students;

select concat(firstname, ' ', lastname) as instructor_full_name
from instructors;

select enrollmentid, enrollmentdate, studentid,
       sum(1) over (order by enrollmentdate, enrollmentid) as running_total_enrollments
from enrollments;

select studentid, firstname, lastname, enrollmentdate,
case 
    when enrollmentdate < date_sub(curdate(), interval 4 year) then 'senior'
    else 'junior'
end as student_label
from students;