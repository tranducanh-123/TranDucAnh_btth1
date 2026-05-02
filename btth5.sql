create database edu_pro;
use edu_pro;

create table teachers (
    id int auto_increment primary key,
    full_name varchar(100) not null,
    salary decimal(10,2) not null check (salary > 0)
);

create table courses (
    id int auto_increment primary key,
    course_name varchar(100) not null,
    teacher_id int,
    credits int not null check (credits > 0),
    tuition_fee decimal(10,2) not null check (tuition_fee > 0),
    foreign key (teacher_id) references teachers(id)
);

create table students (
    id int auto_increment primary key,
    full_name varchar(100) not null,
    date_of_birth date not null,
    gender tinyint not null check (gender in (0,1))
);

create table enrollments (
    id int auto_increment primary key,
    student_id int not null,
    course_id int not null,
    date date not null,
    score decimal(4,2),
    foreign key (student_id) references students(id),
    foreign key (course_id) references courses(id)
);

insert into teachers (full_name, salary) values
('nguyen van a', 10000000),
('tran thi b', 12000000),
('le van c', 11000000);

insert into courses (course_name, teacher_id, credits, tuition_fee) values
('it basic', 1, 3, 2000000),
('advanced it', 1, 4, 3000000),
('database systems', 2, 3, 2500000),
('web development', 2, 4, 2800000),
('english communication', 3, 2, 1500000),
('soft skills', null, 2, 1000000);

insert into students (full_name, date_of_birth, gender) values
('nguyen van d', '2003-01-01', 1),
('tran thi e', '2003-02-02', 0),
('le van f', '2002-03-03', 1),
('pham thi g', '2002-04-04', 0),
('hoang van h', '2003-05-05', 1),
('do thi i', '2003-06-06', 0),
('bui van k', '2002-07-07', 1),
('dang thi l', '2003-08-08', 0),
('ngo van m', '2002-09-09', 1),
('vu thi n', '2003-10-10', 0);

insert into enrollments (student_id, course_id, date, score) values
(1,1,'2026-01-01',8.5),
(2,1,'2026-01-01',7.0),
(3,2,'2026-01-02',9.0),
(4,2,'2026-01-02',null),
(5,3,'2026-01-03',6.5),
(6,3,'2026-01-03',7.5),
(7,4,'2026-01-04',8.0),
(8,4,'2026-01-04',null),
(9,5,'2026-01-05',9.5),
(10,5,'2026-01-05',8.0),
(1,2,'2026-01-06',7.0),
(2,3,'2026-01-06',6.0),
(3,4,'2026-01-07',8.5),
(4,5,'2026-01-07',7.5),
(5,6,'2026-01-08',8.0);

select 
    c.id as course_id,
    c.course_name,
    t.full_name as teacher_name
from courses c
left join teachers t on c.teacher_id = t.id;

select 
    id,
    full_name,
    date_of_birth,
    gender
from students
where year(date_of_birth) = 2005;

select 
    s.id as student_id,
    s.full_name,
    e.score
from enrollments e
join students s on e.student_id = s.id
join courses c on e.course_id = c.id
where c.course_name = 'web development'
order by e.score desc;

select 
    s.full_name as student_name,
    c.course_name,
    t.full_name as teacher_name
from enrollments e
join students s on e.student_id = s.id
join courses c on e.course_id = c.id
left join teachers t on c.teacher_id = t.id;