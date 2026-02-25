use studentsmanagment;

CREATE table courses (
id int primary key,
name varchar(50)
);

create table enrollments (
student_id int,
course_id int,
grade int,
foreign key (student_id) references students(StudentsID),
foreign key (course_id) references courses(id)
);

select s.name, c.name
from enrollments e
join students s on e.student_id = StudentsID
join courses c on e.course_id = c.id;

Select c.name, avg(e.grade) as avg_grade
from enrollments e
join courses c on e.course_id = c.id
group by c.name;

select s.name, avg(e.grade) as avg_grade
from enrollments e
join students s on e.student_id = StudentsID
group by s.name
order by avg_grade desc
limit 3;
 
select *
from enrollments;
	


