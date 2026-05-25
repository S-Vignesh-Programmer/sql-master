						-- CTE - [ Common Table Expressions ]

create database if not exists cte;
use cte;

/*
	What is a CTE?
		A CTE is basically a temporary named result set that you can reference inside 
        a SELECT, INSERT, UPDATE, or DELETE query.
	 It makes queries cleaner and more readable than nested subqueries.
        
	Why Use CTEs?
		1️⃣ Readability – easier to break queries into logical parts.
		2️⃣ Reusability – reference the same CTE multiple times in the main query.
		3️⃣ Needed for complex window functions – makes queries less nested.
		4️⃣ Recursive queries – CTEs allow recursion (advanced).
        
	CTE is a temporary table I define once and can call anywhere in my query to simplify logic.
*/

CREATE TABLE employees (
    emp_id INT,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary INT
);

INSERT INTO employees VALUES
(1,'Ravi','IT',90000),
(2,'Priya','IT',80000),
(3,'Arjun','HR',65000),
(4,'Meena','HR',60000),
(5,'Sita','Finance',70000);

-- A company wants to find the highest-paid employee in each department.

WITH rank_employees as (
	select *,
		RANK() OVER(PARTITION BY department ORDER BY salary desc) as dept_rank
		from employees
)
select emp_id, emp_name, department, salary
from rank_employees
where dept_rank = 1;


/*
	What is a Recursive CTE?
	A Recursive CTE is a CTE that refers to itself.
		It’s used when you need to process hierarchical or iterative data, like:
			-> Employee → Manager hierarchy
			-> Categories → Subcategories
			-> Generating sequences or numbers
*/

CREATE TABLE employees_1 (
    emp_id INT,
    emp_name VARCHAR(50),
    manager_id INT
);

INSERT INTO employees_1 VALUES
(1,'Ravi',NULL),
(2,'Priya',1),
(3,'Arjun',1),
(4,'Meena',2),
(5,'Sita',2);

-- Employee Hierarchy

WITH RECURSIVE emp_hierarchy AS (
	-- Anchor Member: Top-Level managers
    select emp_id, emp_name, manager_id, 1 AS level
    from employees_1 
    where manager_id is null
    
    union all
    
    -- Recursive Member: Employees Reporting To Previous Level
    select e.emp_id, e.emp_name, e.manager_id, h.level + 1
    from employees_1 e
    INNER JOIN emp_hierarchy h ON e.manager_id = h.emp_id
)
select *
from emp_hierarchy
order by level, emp_id;


-- Find All Managers for an Employee

WITH RECURSIVE manager_chain AS (
	-- Anchor: Start From The Employee Itself
    select emp_id, emp_name, manager_id, 1 AS level
    from employees_1 
    WHERE emp_id = 4   -- Starting Employee (Meena)
    
    UNION ALL
    
    -- Recursive: Join Employee With Their Manager
    select e.emp_id, e.emp_name, e.manager_id, mc.level + 1
    from employees_1 e
    INNER JOIN manager_chain mc ON e.emp_id = mc.manager_id
)
select *
from manager_chain
ORDER BY level;

-- Employee → Manager Hierarchy Tree

WITH RECURSIVE emp_hierarchy AS (
	-- Anchor Member: Top-Level Managers
    
    select emp_id, emp_name, manager_id, 1 AS level, emp_name AS path
    from employees_1
    where manager_id is null
    
    UNION ALL
    
    -- Recursive Member: Employees Reporting To Previous Level
    select e.emp_id, e.emp_name, e.manager_id, h.level + 1, CONCAT(h.path, ' -> ', e.emp_name)
    from employees_1 e
    INNER JOIN emp_hierarchy h ON e.manager_id = h.emp_id
)
select emp_id, emp_name, manager_id, level, path
from emp_hierarchy
order by level, emp_id;