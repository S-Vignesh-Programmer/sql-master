							-- EXISTS
create database if not exists builtKeys;
use builtKeys;

/*
	What is EXISTS
		EXISTS checks whether subquery returns at least one row.
			-> If subquery returns 1 or more rows → TRUE
			-> If subquery returns 0 rows → FALSE
        It does NOT care about values.
        It only cares about row existence.
        
	Why We Use EXISTS
		We don’t care about returned value
		We only care if a match exists
        
	NOTES : It stops immediately when it finds first match → faster on large data.
    
    NOT EXISTS
		“No rows are found”
			If subquery returns:
				0 rows → TRUE 
				1 or more rows → FALSE 
*/

-- TASK

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    emp_id INT,
    order_amount INT
);

INSERT INTO employees VALUES
(1, 'Rahul', 'IT'),
(2, 'Anita', 'IT'),
(3, 'Suresh', 'HR'),
(4, 'Meena', 'Finance'),
(5, 'Arjun', 'IT');

INSERT INTO orders VALUES
(101, 1, 5000),
(102, 1, 3000),
(103, 3, 7000),
(104, 5, 2000);

-- Return employees who have placed at least one order.
select *
	from
    employees e
    where exists (
		select 1
        from orders o
        where o.emp_id = e.emp_id
	);
    
    
-- Employees who have at least one order where the order amount is greater than the average order amount of their department.
CREATE TABLE employees_1 (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50)
);

CREATE TABLE orders_1 (
    order_id INT PRIMARY KEY,
    emp_id INT,
    order_amount INT
);

INSERT INTO employees_1 VALUES
(1, 'Rahul', 'IT'),
(2, 'Anita', 'IT'),
(3, 'Suresh', 'HR'),
(4, 'Meena', 'HR'),
(5, 'Arjun', 'IT');

INSERT INTO orders_1 VALUES
(101, 1, 5000),
(102, 1, 7000),
(103, 2, 2000),
(104, 3, 4000),
(105, 5, 9000);

select *
from employees_1 e1
where exists (
    select 1
    from orders_1 o1
    where o1.emp_id = e1.emp_id
    and o1.order_amount > (
        select avg(o2.order_amount)
        from orders_1 o2
        where o2.emp_id in (
            select e2.emp_id
            from employees_1 e2
            where e2.department = e1.department
        )
    )
);


CREATE TABLE employees_2 (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50)
);

CREATE TABLE orders_2 (
    order_id INT PRIMARY KEY,
    emp_id INT,
    order_amount INT
);

INSERT INTO employees_2 VALUES
(1, 'Rahul', 'IT'),
(2, 'Anita', 'IT'),
(3, 'Suresh', 'HR'),
(4, 'Meena', 'HR'),
(5, 'Arjun', 'IT');

INSERT INTO orders_2 VALUES
(101, 1, 5000),
(102, 1, 7000),
(103, 2, 2000),
(104, 3, 4000),
(105, 5, 9000),
(106, 5, 1000);

-- Find employees who: 1️⃣ Have at least one order  2️⃣ Have NO orders where amount < 3000
select * 
from employees_2 e 
where exists (
    select 1
    from orders_2 o
    where o.emp_id = e.emp_id
)
and not exists (
    select 1
    from orders_2 o1
    where o1.emp_id = e.emp_id
    and o1.order_amount < 3000
);


CREATE TABLE employees_3 (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50)
);

CREATE TABLE orders_3 (
    order_id INT PRIMARY KEY,
    emp_id INT,
    order_date date,
    order_amount INT
);

INSERT INTO employees_3 VALUES
(1, 'Rahul', 'IT'),
(2, 'Anita', 'IT'),
(3, 'Suresh', 'HR'),
(4, 'Meena', 'HR');

INSERT INTO orders_3 VALUES
(101, 1, '2024-01-10', 5000),
(102, 1, '2024-02-15', 6000),
(103, 2, '2024-01-20', 4000),
(104, 3, '2024-01-25', 3000),
(105, 3, '2024-02-10', 3500);

-- Employees who have placed orders AND have placed orders in ALL months where their department has at least one order.
select *
	from
    employees_3 e1
    where exists (
		select 1
        from orders_3 o1
        where o1.emp_id = e1.emp_id
    )
    and not exists (
		select distinct month(o2.order_date)
        from orders_3 o2
        where o2.emp_id in (
			select e2.emp_id
            from employees_3 e2
            where e2.department = e1.department
        )
        and not exists (
			select 1
            from orders_3 o3
            where o3.emp_id = e1.emp_id
            and month(o3.order_date) = month(o2.order_date)
        )
    );
    
