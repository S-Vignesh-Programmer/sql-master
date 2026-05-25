						-- Correlated Subquery
							-- A correlated subquery is a subquery that depends on the outer query
                            -- Correlated subquery runs once for EACH ROW of outer query
                            
use DateFunction;

CREATE TABLE employees_1 (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary INT
);
INSERT INTO employees_1 (emp_id, emp_name, department, salary) VALUES
(1, 'Rahul', 'IT', 50000),
(2, 'Anita', 'IT', 70000),
(3, 'Suresh', 'HR', 40000),
(4, 'Vikas', 'HR', 45000),
(5, 'Meena', 'Finance', 60000),
(6, 'Priya', 'Finance', 90000),
(7, 'Arjun', 'IT', 80000);

-- Find employees who earn more than the average salary of their own department
select *
	from 
    employees_1 e1
    where salary > (
		select avg(salary)
        from employees_1 e2
        where e2.department = e1.department
    );
    
CREATE TABLE employees_2 (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary INT
);
INSERT INTO employees_2 (emp_id, emp_name, department, salary) VALUES
(1, 'Rahul', 'IT', 50000),
(2, 'Anita', 'IT', 70000),
(3, 'Suresh', 'HR', 40000),
(4, 'Vikas', 'HR', 45000),
(5, 'Meena', 'Finance', 60000),
(6, 'Priya', 'Finance', 90000),
(7, 'Arjun', 'IT', 80000),
(8, 'Kavita', 'HR', 42000);

-- A company wants to find employees who earn more than the average salary of the HR department.
select *
	from 
    employees_1 
    where department = 'HR' and salary > (
		select avg(salary)
        from employees_1 
        where department = 'HR'
    );
		