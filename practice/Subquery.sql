								-- SUBQUERIES
create database if not exists subquery;
use subquery;

CREATE TABLE employees (
    emp_id INT,
    emp_name VARCHAR(50),
    salary INT
);


INSERT INTO employees (emp_id, emp_name, salary) VALUES
(1, 'Rahul', 40000),
(2, 'Anita', 60000),
(3, 'Kiran', 55000),
(4, 'Neha', 75000),
(5, 'Amit', 30000);

select 
	emp_id,
    emp_name,
    salary
from 
	employees
    where salary > (select avg(salary) from employees);
    
CREATE TABLE employees_1 (
    emp_id INT,
    emp_name VARCHAR(50),
    salary INT,
    department VARCHAR(30)
);
INSERT INTO employees_1 (emp_id, emp_name, salary, department) VALUES
(1, 'Rahul', 40000, 'HR'),
(2, 'Anita', 60000, 'IT'),
(3, 'Kiran', 55000, 'IT'),
(4, 'Neha', 75000, 'Finance'),
(5, 'Amit', 30000, 'HR'),
(6, 'Suresh', 80000, 'Finance');

select 
	emp_id,
    emp_name,
    salary,
    department
from 
	employees_1 
    where department in (
		select
			department
		from 
			employees_1
            group by department
            having avg(salary) > 50000
    );
    
select 
	emp_id,
    emp_name,
    salary,
    department
from
	employees_1
    where department = (
		select 
			department
		from
			employees_1
			group by department
            having max(salary) >= 75000
    );
    
select
	emp_id,
    emp_name,
    salary,
    department,
    case
		when salary = (
			select max(salary)
            from employees_1
        ) then 'HIGHEST_PAID'
		else 'OTHERS'
	end as maximum_salary
from 
	employees_1;
    
update employees_1
set bonus_flag =
         case
			when salary = (select max(salary) from employees_1) then 'YES'
            else 'NO'
		 end;