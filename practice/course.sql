create database if not exists course_reg_sys;

use course_reg_sys;

show tables;

desc course;

insert into users(id, username, password, role) values
('1', 'pot', '$2a$12$dFJkyvvvARE.fyzHC3zGXufXdYYKpLEhaip3Rt6/gObGop3rH0fxi', 'ADMIN');

select * from users;

insert into course_reg_sys.course 
value
		("1" , "Core Java", 3 , "Karan"),
        ("2" , "Advanced Java", 5, "Vignesh"),
        ("3" , "Spring Boot" , 4, "Vignesh");
        
select * from course_reg_sys.course;