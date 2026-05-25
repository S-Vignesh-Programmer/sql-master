														# VIEW
			
create database if not exists worker;

use worker;

drop table if exists worker.empData;

create table if not exists worker.empData (
			employee_id int primary key,
            first_name varchar(30),
            last_name varchar(30),
			email varchar(70),
            hire_date date,
            job_title varchar(90),
            salary decimal (10 , 2) check (salary > 1000)
);

insert into worker.empData
values
    (1, 'Alice', 'Johnson','alicejohnson@email.com', '2020-05-23','Software Engineer', 82000.00),
    (2, 'Bob',   'Smith',  'bobsmith@email.com', '2021-02-23','Data Scientist',95000.00),
    (3, 'Carol', 'Davis',  'CarolDavis@email.com', '2021-05-23','Engineer', 92000.00),
    (4, 'Dave',  'Wilson', 'DaveWilson@email.com', '2021-10-23','Manager',100000.00),
    (5, 'Mark',  'Taylor', 'marktaylor@email.com', '2022-03-23','Data Engineer',960000.00),
    (6, 'peter',  'sb', 'petersb@email.com', '2022-07-23','Data Engineer',100000.00);
    

select employee_id , first_name , last_name , job_title , salary
from empData
where salary >= 90000 and salary <= 100000;

									# using view method
							# it just hide a sensitive data and also hide some querry
create view high_earners as
select  employee_id , first_name , last_name , job_title , salary
from empData
where salary >= 90000 and salary <= 100000;

# it hides the querry and also insert any data laterly it automatically joins the table and give output
select * from high_earners;

insert into worker.empData
values
   (7, 'join', 'newData','join@email.com', '2024-11-11','Software Engineer', 82000.00),
    (8, 'table', 'newData','table@email.com', '2024-12-12','Software Engineer', 92000.00);
    
    
# just run give the output on later data no to add separtely
 