									-- JOINS - II
create database if not exists LearnJoin_1;
use LearnJoin_1;

-- FULL JOIN or FULL OUTER JOIN
-- FULL JOIN returns: All rows from LEFT table, All rows from RIGHT table Matched rows combined
			        --  -> Unmatched rows filled with NULL. " LEFT JOIN + RIGHT JOIN combined "
                    
-- MySQL does NOT support FULL OUTER JOIN directly. Instead of use " UNION "


-- SELF JOIN is when a table joins with itself Same table Two different aliases 
	-- Used to compare rows within the same table
    
-- when to use self join : 1. Parent–Child Relationship,  2. Row-to-Row Comparison,  3.Find Duplicates,  4. Pairs or Matching Problems
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    manager_id INT,
    salary INT
);
INSERT INTO employees VALUES
(1, 'Ravi', NULL, 90000),
(2, 'Arun', 1, 60000),
(3, 'Kiran', 1, 50000),
(4, 'Meena', 2, 40000),
(5, 'Suresh', 2, 70000),
(6, 'Divya', 3, 45000);

-- Find employees who earn MORE than their manager.
select
	e.emp_name as employee_name,
    m.emp_name as manager_name,
    e.salary as employee_salary,
    m.salary as manager_salary
from employees e
join employees m
	on e.manager_id = m.emp_id
where e.salary > m.salary;


-- Find managers who manage more than 1 employee.
select
	m.emp_name as manager_name,
    count(e.emp_id) as total_employees
from employees e
join employees m
	on e.manager_id = m.emp_id
group by m.emp_id, m.emp_name
having count(e.emp_id) > 1;


-- Find employees who work under the same manager
-- (Show employee pairs under same manager)

select
	a.emp_name as employee1,
    b.emp_name as employee2,
    a.manager_id as manager_id
from employees a
join employees b
	on a.manager_id = b.manager_id
	and a.emp_id < b.emp_id;
    
-- Find employees who do NOT have any team member under same manager
select
	e.emp_name
from employees e
where e.manager_id is not null 
and not exists (
	select 1
    from employees other 
    where other.manager_id = e.manager_id
		and other.emp_id <> e.emp_id
);

-- Another Way
SELECT emp_name
FROM employees
WHERE manager_id IN (
    SELECT manager_id
    FROM employees
    GROUP BY manager_id
    HAVING COUNT(*) = 1
);

-- Find managers who manage exactly 1 employee
select 
	m.emp_name as manager_name
from employees e
join employees m
	on e.manager_id = m.emp_id
group by m.emp_id, m.emp_name
having count(e.emp_id) = 1;

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    product_name VARCHAR(50),
    amount INT
);
INSERT INTO orders VALUES
(1, 'Ravi', 'Laptop', 70000),
(2, 'Ravi', 'Mouse', 1000),
(3, 'Arun', 'Mobile', 30000),
(4, 'Arun', 'Charger', 1500),
(5, 'Kiran', 'Keyboard', 2000),
(6, 'Meena', 'Tablet', 25000);

-- Find customers who purchased more than one product.

select
	customer_name,
    count(customer_name) as total_products,
    sum(amount) as total_amount_spent
from orders
group by customer_name
having count(customer_name) > 1;

-- CROSS JOIN
-- A CROSS JOIN returns the Cartesian product of two tables. 
		-- Every row from Table A is combined with Every row from Table B
        -- " No condition required "
/*
Simple Formula
		If:
			Table A has 3 rows
			Table B has 4 rows

			Result = 3 × 4 = 12 rows  
            
	-> CROSS JOIN does NOT use:
			" ON condition "
					Because it matches everything with everything
*/

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50)
);
CREATE TABLE subjects (
    subject_id INT PRIMARY KEY,
    subject_name VARCHAR(50)
);

INSERT INTO students VALUES
(1, 'Ravi'),
(2, 'Arun'),
(3, 'Meena');

INSERT INTO subjects VALUES
(101, 'Math'),
(102, 'Science');

-- Generate all possible student–subject combinations.
--  Show: student_name , subject_name

select
	st.student_name,
    su.subject_name
from students st
cross join subjects su
order by st.student_name, su.subject_name;


select
	st.student_name,
    su.subject_name
from students st
cross join subjects su
order by st.student_name, su.subject_name;

-- Multiple JOINs: When you join more than two tables in a single query.
		-- Table A joins Table B , Then result joins Table C , Then maybe Table D

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50)
);

CREATE TABLE orders_1 (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE
);

CREATE TABLE order_items (
    item_id INT PRIMARY KEY,
    order_id INT,
    product_name VARCHAR(50),
    amount INT
);

INSERT INTO customers VALUES
(1, 'Ravi'),
(2, 'Arun');

INSERT INTO orders_1 VALUES
(101, 1, '2025-01-10'),
(102, 1, '2025-01-12'),
(103, 2, '2025-01-15');

INSERT INTO order_items VALUES
(1, 101, 'Laptop', 70000),
(2, 101, 'Mouse', 1000),
(3, 102, 'Keyboard', 2000),
(4, 103, 'Mobile', 30000);

-- Show: customer_name , order_id , product_name , amount

select
	c.customer_name,
    o.order_id,
    oi.product_name,
    oi.amount
from customers c
join orders_1 o
	on c.customer_id = o.customer_id
join order_items oi
	on o.order_id = oi.order_id;
    
    
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50)
);
CREATE TABLE employees_1 (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    department_id INT
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(50)
);
CREATE TABLE employee_projects (
    employee_id INT,
    project_id INT
);

INSERT INTO departments VALUES
(1, 'IT'),
(2, 'HR');

INSERT INTO employees_1 VALUES
(101, 'Ravi', 1),
(102, 'Arun', 1),
(103, 'Meena', 2);

INSERT INTO projects VALUES
(1001, 'Website'),
(1002, 'App'),
(1003, 'Recruitment System');

INSERT INTO employee_projects VALUES
(101, 1001),
(101, 1002),
(102, 1002),
(103, 1003);

-- employee_name , department_name , project_name -> Order by employee_name.
select
	e.employee_name,
    d.department_name,
    p.project_name
from departments d
join employees_1 e
	on d.department_id = e.department_id
join employee_projects ep 
	on e.employee_id = ep.employee_id
join projects p
	on ep.project_id = p.project_id;