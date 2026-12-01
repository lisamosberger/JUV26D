drop database if exists norm;
create database if not exists norm;
use norm;

create table if not exists student (
    student_id int primary key auto_increment,
    first_name varchar(50),
    last_name varchar(50)
);

create table if not exists teacher (
    teacher_id int primary key auto_increment,
    first_name varchar(50),
    last_name varchar(50)
);

create table if not exists kurs (
    kurs_id int primary key auto_increment,
    kurs_name varchar(100),
    teacher_id int,
    foreign key (teacher_id) references teacher(teacher_id)
);

create table if not exists student_kurs (
    student_id int,
    kurs_id int,
    primary key (student_id, kurs_id),
    foreign key (student_id) references student(student_id),
    foreign key (kurs_id) references kurs(kurs_id)
);

insert into student (first_name, last_name)
values ('Fred','Larsson'),
       ('Tom', 'Petersson'),
       ('Kalle','Anka'),
       ('Mary', 'Johnsson');

insert into teacher (first_name, last_name)
values ('Max','Nilsson'),
       ('Lisa', 'Müller'),
       ('Max','Musterman');

insert into kurs (kurs_name, teacher_id)
values ('Development', 1),
       ('Database',1),
       ('It security', 3),
       ('Web development', 2),
       ('Network Engineering', 3),
       ('Operating System', 2);

insert into student_kurs (student_id, kurs_id)
values (1,1),(1,3), (1,4),
       (2,1),(2,2),(2,4),
       (3,1),(3,5),
       (4,1),(4,5);

select s.first_name, s.last_name, k.kurs_name from student s
join student_kurs sk on s.student_id = sk.student_id
join kurs k on sk.kurs_id = k.kurs_id where last_name = 'Larsson';

select t.first_name, t.last_name, k.kurs_name from teacher t
join kurs k on t.teacher_id = k.teacher_id where last_name = 'Musterman';

-- Anomalies when not properly normalized
create table if not exists student_course (
    studentId int,
    name varchar(50),
    course varchar(50)
);

insert into student_course (studentId, name, course) value (1, 'Anna', 'Database');
insert into student_course (studentId, name, course) value (1, 'Anna', 'Java');

-- Anomaly update, multiple rows need to be updated but we might miss some
update student_course
set name = 'Anna Svensson'
where studentId = 1;

-- Insert anomaly no course name saved with the students
insert into student_course (studentId, name)
value (2, 'Tom');

-- one more anomaly, which one is there?

