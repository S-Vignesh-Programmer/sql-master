										-- SUBQUERY WITH ALL

create database if not exists subqueryPra;
use subqueryPra;

CREATE TABLE employees (
    emp_id INT,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary INT
);

INSERT INTO employees (emp_id, emp_name, department, salary) VALUES
(1, 'Rahul', 'IT', 45000),
(2, 'Anjali', 'HR', 38000),
(3, 'Kiran', 'IT', 60000),
(4, 'Sneha', 'Finance', 52000),
(5, 'Aman', 'HR', 41000);

select
	emp_id,
    emp_name,
    department,
    salary
from
	employees
    where salary > (
		select
			AVG(salary) 
		from employees
    );
    
CREATE TABLE employee_payments (
    emp_id INT,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary INT,
    bonus INT,
    join_date DATE
);

INSERT INTO employee_payments (emp_id, emp_name, department, salary, bonus, join_date) VALUES
(1, 'Rahul',  'IT',      50000, 5000, '2021-01-10'),
(2, 'anjali', 'HR',      40000, NULL, '2020-03-15'),
(3, 'Kiran',  'IT',      70000, 7000, '2019-07-20'),
(4, 'Sneha',  'Finance', 60000, NULL, '2022-06-01'),
(5, 'Aman',   'HR',      45000, 3000, '2021-11-25'),
(6, 'pooja',  'IT',      30000, NULL, '2023-02-10'),
(7, 'Ramesh', 'Finance', 90000, 9000, '2018-09-05');

select distinct
	department,
    case
		when salary >= 60000 then 'HIGH'
        when salary between 40000 and 59999 then 'MEDIUM'
        else 'LOW'
	end as salary_level,
    COUNT(DISTINCT emp_id) as emp_count,
    ROUND(AVG(salary)) as avg_salary,
    SUM(salary + COALESCE(bonus, 0)) as total_compensation
from
	employee_payments 
    where department IN (
		select 
			department
		from
			employee_payments 
		group by department
        having avg(salary) > (
			select AVG(salary)
			from employee_payments
        )
    )
    group by department, salary_level
    having count(*) >= 1
    order by department asc , avg_salary desc;
