										-- CORRELATED SUBQUERY

use subqueryPra;

CREATE TABLE employee_records_1 (
    emp_id INT,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary INT,
    incentive INT,
    hire_date DATE
);

INSERT INTO employee_records_1 (emp_id, emp_name, department, salary, incentive, hire_date) VALUES
(1, 'Rahul',  'IT',        55000, 5000,  '2020-01-15'),
(2, 'Anjali', 'HR',        42000, NULL,  '2019-03-10'),
(3, 'Kiran',  'IT',        75000, 8000,  '2018-07-22'),
(4, 'Sneha',  'Finance',   62000, NULL,  '2021-06-01'),
(5, 'Aman',   'HR',        48000, 3000,  '2020-11-18'),
(6, 'Pooja',  'IT',        35000, NULL,  '2022-02-12'),
(7, 'Ramesh', 'Finance',   90000, 10000, '2017-09-05'),
(8, 'Neha',   'Finance',   58000, NULL,  '2021-12-20'),
(9, 'Arjun',  'IT',        65000, 6000,  '2019-05-30'),
(10,'Meena',  'HR',        39000, NULL,  '2023-01-10');

select
	 emp_id,
     emp_name,
     department,
     hire_date
from 
	employee_records_1 e
    where salary > (
		select
			AVG(salary)
		from employee_records_1
        where department = e.department
    );
    
select 
	 emp_id,
     emp_name,
     department,
     hire_date
from
	employee_records_1 e
    where hire_date < (
		select 
			AVG(hire_date)
		from employee_records_1
        where department = e.department
	) and
    salary > (
		select 
			AVG(salary)
		from employee_records_1
        where department = e.department
    );
    
    