create database college;
use college;
create table student(
student_id int primary key auto_increment ,
student_name varchar(100),
gender enum("f" , "m" ));

create table course(
course_id int   ,
course_name varchar(100),
date_of_joining date,
student_id int ,
foreign key(student_id) references student(student_id));

create table entrolment(
course_id int,
student_id int,
entrolment_id int );

insert into student (student_id,student_name,gender) values
(1001,"malar" , "f"),(1002,"abi" , "f"),(1003,"varun" , "m") , (1004, "kalai" , "m"),(1005 , "selvi" , "f");
select * from student;

insert  into course( course_id , course_name, date_of_joining, student_id) VALUES
(11, "finance" ,'2025-07-12' , 1001),
(12,"marketing" ,'2025-12-23' , 1002),
(13,"HR" , '2025-04-18', 1003),
(14,"accounts" , '2025-06-23',1004),
(15,"IT",'2025-09-10', 1005);

select * from course;

insert into entrolment( course_id,student_id,entrolment_id) values
(11,1001,10), (12,1002,20),(13,1003,30),(14,1004,40),(15,1005,50);


select * from entrolment;


select * from student inner join course on student.student_id = course.student_id 
inner join entrolment on course.course_id = entrolment.course_id;


select  student.student_name, course.course_name from student left join course on student.student_id = course.student_id;

select  student.student_name, course.course_name from student right join course on student.student_id = course.student_id;


create table present( pupil_id int primary key auto_increment,
pupil_name varchar(50),
department varchar(50));

insert into present (pupil_id,pupil_name,department) values
(11, "veni" , "electrical"),
(12, "soniya","mechanical"),
(13,"madan","civil"),
(14,"ajay","electronics"),
(15,"vijay","auto_mobiles");

create table  absent ( pupil_id int primary key auto_increment,
pupil_name varchar(50),
department varchar(50));
insert into present (pupil_id,pupil_name,department) values
(11, "veni" , "electrical"),
(12,"malar","data_science"),
(13,"manju" , "beautician"),
(14,"ajay","electronics"),
(15,"vijay","auto_mobiles");
  select pupil_id, pupil_name,department from present  union  select pupil_id ,pupil_name,department from absent ;
  select pupil_id ,pupil_name , department from present where department ="electrical" 
  union all select  pupil_id,pupil_name,department from absent where department = "electrical";
  
  




              
 



