					-- WINDOW FUNCTION
create database if not exists windowFunc;
use windowFunc;

/*
	What is a Window Function
			A Window Function = Aggregate or ranking function that works on a "window" (set of rows)
			and returns result for each row.
				=> It keeps all original rows
				=> But adds calculated values
	
    Why Do We Need Window Functions?
			Because GROUP BY has limitation:
				GROUP BY Problem
			When you use:
				SELECT department, SUM(salary)
				FROM employees
				GROUP BY department;

		=> You lose individual employee rows.
		=> You only get department summary.
	
    Window Function Solution
			If you want:
				-> Employee name
				-> Salary
				-> Total department salary
			  At the same time
			You use:
				=> SUM(salary) OVER (PARTITION BY department)
			This keeps all rows.
            
	When to Use Window Functions?
		Use when you need:
			✔ Ranking (Top N per group)
			✔ Running total
			✔ Compare current row with previous row
			✔ Department-wise calculation without grouping
			✔ Finding duplicates
			✔ Percentages within group
            
	What is PARTITION BY
		PARTITION BY splits the dataset into groups, and the window function is applied within each group.

*/


-- 1. ROW_NUMBER()
/*
	 What is ROW_NUMBER()?
		ROW_NUMBER() is a window function that:
			-> Assigns a unique number to each row
			-> Based on the order you define
			-> Can reset numbering using PARTITION BY
            
	Why Use ROW_NUMBER()?
		Use when you need:
			✔ Top N per group
			✔ Remove duplicates
			✔ Pagination
			✔ Assign serial numbers
			✔ Find nth highest salary
*/

CREATE TABLE employees (
    employee_id INT,
    employee_name VARCHAR(50),
    department VARCHAR(50),
    salary INT
);
INSERT INTO employees VALUES
(1, 'Ravi', 'IT', 90000),
(2, 'Priya', 'IT', 80000),
(3, 'Arjun', 'HR', 60000),
(4, 'Meena', 'HR', 65000);

-- Give row numbers to employees based on salary (highest first).

select
	employee_name,
    salary,
    ROW_NUMBER() OVER (ORDER BY salary desc) as row_num
from employees;


-- Assign row numbers inside each department based on salary highest first.

select *
	from (
		select *,
        ROW_NUMBER() OVER(
			partition by department
            order by salary desc
        ) as row_num
        from employees
    ) t
	where row_num = 1;
    

CREATE TABLE orders (
    order_id INT,
    customer_name VARCHAR(50),
    order_date DATE,
    amount INT
);

INSERT INTO orders VALUES
(101, 'Ravi', '2024-01-10', 500),
(102, 'Ravi', '2024-02-15', 800),
(103, 'Priya', '2024-01-20', 600),
(104, 'Priya', '2024-03-05', 900),
(105, 'Arjun', '2024-02-01', 400);

-- You are working for an e-commerce company. Customers can place multiple orders. 
-- Manager wants: Show only the latest order for each customer.

select
	order_id, customer_name,
    order_date, amount
    from (
		select 
			order_id, customer_name,
			order_date, amount,
            ROW_NUMBER() OVER(
				partition by customer_name
                order by order_date desc
            ) as row_num
            from orders
    ) t
    where row_num = 1;
    
-- A company wants to find the top 2 highest paid employees in each department.
	-- mean show two highest paid employee per department
SELECT 
    employee_id,
    employee_name,
    department,
    salary
FROM (
    SELECT 
        employee_id,
        employee_name,
        department,
        salary,
        ROW_NUMBER() OVER(
            PARTITION BY department
            ORDER BY salary DESC
        ) AS rn
    FROM employees
) t
WHERE rn <= 2;


-- Remove Duplicate Rows using ROW_NUMBER()
	-- In real databases, sometimes duplicate records exist due to:
			-- system bugs, data migration, multiple inserts
		-- ROW_NUMBER() helps us identify duplicates.
	
CREATE TABLE employees_1 (
    id INT,
    name VARCHAR(50),
    department VARCHAR(50),
    salary INT
);
INSERT INTO employees_1 VALUES
(1,'Ravi','IT',90000),
(2,'Ravi','IT',90000),
(3,'Priya','HR',70000),
(4,'Priya','HR',70000),
(5,'Arjun','Finance',60000);

-- STEP 1: INDENTIFY DUPLICATES

select *,
	ROW_NUMBER() OVER(
		partition by name, department, salary
    ) as row_num
from employees_1;

-- STEP 2: REMOVE DUPLICATES

delete from employees_1
where id IN (
	select id 
    from (
		select id,
        ROW_NUMBER() OVER(
			PARTITION BY name, department, salary
        ) as row_num
        from employees_1
    ) t
    where row_num > 1
); 

-- How do you find duplicates?
SELECT employee_name, department, salary, COUNT(*)
FROM employees
GROUP BY employee_name, department, salary
HAVING COUNT(*) > 1;