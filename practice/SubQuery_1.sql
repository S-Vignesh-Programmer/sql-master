use DateFunction;
				
                -- SUBQUERY   RULE = Inner query always executes first
					-- A subquery is a query inside another query.
						-- Inner query runs first, Outer query uses the result
					
-- 1️⃣ SCALAR SUBQUERY
	-- Returns ONE VALUE, Inner query returns one number, Used with: =, >, <, >=, <=


CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary INT
);
INSERT INTO employees (emp_id, emp_name, department, salary) VALUES
(1, 'Rahul', 'IT', 50000),
(2, 'Anita', 'HR', 40000),
(3, 'Suresh', 'IT', 70000),
(4, 'Meena', 'Finance', 60000),
(5, 'Vikas', 'HR', 45000),
(6, 'Priya', 'Finance', 80000);

select
	*
from
employees where salary > (
	select avg(salary) from employees
);


-- 2️⃣ COLUMN SUBQUERY
	-- A column subquery is a subquery that returns multiple values in a single column.
    -- It’s sometimes called a multi-row subquery.
	-- Returns MULTIPLE VALUES (one column), Must use: IN,ANY,ALL,NOT IN
    
CREATE TABLE employee_1 (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary INT
);
INSERT INTO employee_1 (emp_id, emp_name, department, salary) VALUES
(1, 'Rahul', 'IT', 50000),
(2, 'Anita', 'IT', 70000),
(3, 'Suresh', 'HR', 40000),
(4, 'Vikas', 'HR', 45000),
(5, 'Meena', 'Finance', 60000),
(6, 'Priya', 'Finance', 90000),
(7, 'Arjun', 'IT', 80000),
(8, 'Kavita', 'HR', 42000);

select *
from
employee_1 where department in (
select
	department
from 
	employee_1 where emp_name = 'Meena'
);

-- 3️⃣ ROW SUBQUERY
	-- A row subquery returns a single row with multiple columns.
	-- Returns ONE ROW with MULTIPLE columns
    -- " Column subquery → returns 1 column, many rows, Row subquery → returns 1 row, multiple columns "

CREATE TABLE employee_2 (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary INT
);
INSERT INTO employee_2 (emp_id, emp_name, department, salary) VALUES
(1, 'Rahul', 'IT', 50000),
(2, 'Anita', 'IT', 70000),
(3, 'Suresh', 'HR', 40000),
(4, 'Vikas', 'HR', 45000),
(5, 'Meena', 'Finance', 60000),
(6, 'Priya', 'Finance', 90000),
(7, 'Arjun', 'IT', 80000),
(8, 'Kavita', 'HR', 42000),
(9, 'Rina', 'Finance', 60000);

select *
	from
    employee_2
    where (department, salary) = (
		select 
			department,
			salary
		from 
			employee_2
			where emp_name = 'Meena'
);

-- 4️⃣ TABLE SUBQUERY
		-- A table subquery is a subquery in the FROM clause that returns a temporary table.
		-- Returns a complete table

select *
from employee_2 e1
where salary = (
	select
		max(salary)
	from employee_2 
	where department = e1.department
);