											-- JOINS
create database if not exists LearnJoin;
use LearnJoin;

/*
	What Is JOIN : Combine rows from two (or more) tables based on a related column.
				   It connects tables using a common key.
	Why Use JOIN : Data is split into separate tables to avoid duplication
    When To Use JOIN : You need columns from multiple tables, Tables are related by foreign key, You want combined information
    When JOIN Is NOT Good : If JOIN creates duplicate rows → be careful
							In that case : Use EXISTS
                            
			TYPES OF JOINS :
				INNER JOIN, LEFT JOIN, RIGHT JOIN, FULL JOIN, SELF JOIN, CROSS JOIN
*/	

-- INNER JOIN : Returns only the rows where there is a match in both tables based on the join condition.
				-- -> Common data between two tables. [short ANSWER]
                
-- A company stores employee data and bonus data.
	-- Show employee name and bonus amount, Only for employees who received bonus greater than 5000.

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50)
);
CREATE TABLE bonus (
    bonus_id INT PRIMARY KEY,
    emp_id INT,
    bonus_amount INT
);
INSERT INTO employees VALUES
(1, 'Rahul', 'IT'),
(2, 'Neha', 'HR'),
(3, 'Aman', 'Finance'),
(4, 'Priya', 'IT'),
(5, 'Karan', 'Sales');
INSERT INTO bonus VALUES
(101, 1, 8000),
(102, 1, 3000),
(103, 2, NULL),
(104, 3, 6000),
(105, 6, 9000);

-- Write query to: 
	-- Show emp_name and bonus_amount, Only bonus_amount > 5000, Only bonus_amount > 5000, Exclude non-matching records
select 
	e.employees,
    b.bonus
from employees e
inner join bonus b
on e.emp_id = b.emp_id
where b.bonus > 5000;
    
    
    
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    city VARCHAR(50)
);
CREATE TABLE marks (
    exam_id INT PRIMARY KEY,
    student_id INT,
    score INT
);
INSERT INTO students VALUES
(1, 'Arjun', 'Chennai'),
(2, 'Meena', 'Delhi'),
(3, 'Karthik', 'Mumbai'),
(4, 'Divya', 'Pune'),
(5, 'Ravi', 'Hyderabad');
INSERT INTO marks VALUES
(101, 1, 75),
(102, 1, 55),
(103, 2, NULL),
(104, 3, 82),
(105, 6, 90);

-- Show student name and marks Only for students who scored 60 or more Ignore NULL marks, 
	-- Exclude students without marks, Exclude marks without matching student

select
	s.student_name,
    m.score
from students s
inner join marks m
on s.student_id = m.student_id
where m.score is not null 
and m.score >= 60;
    
-- A LEFT JOIN returns: All rows from the left table And the matching rows from the right table
-- 	-> If no match exists, NULL values are returned for columns from the right table.

/*
		   INNER JOIN	            LEFT JOIN
		Only matching rows	      All left rows
		Removes unmatched	      Keeps unmatched left rows
*/

CREATE TABLE employees_1 (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50)
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    emp_id INT,
    project_name VARCHAR(50)
);
INSERT INTO employees_1 VALUES
(1, 'Rahul', 'IT'),
(2, 'Neha', 'HR'),
(3, 'Aman', 'Finance'),
(4, 'Priya', 'IT');
INSERT INTO projects VALUES
(101, 1, 'AI System'),
(102, 1, 'Cloud Migration'),
(103, 3, 'Audit System'),
(104, 5, 'Security Project');

-- Show all employees and their project names. If an employee is not assigned to any project, still show them.
select 
	e.emp_name,
    p.project_name
from employees_1 e
left join projects p
	on e.emp_id = p.emp_id
    and p.project_name ='AI System';

-- Condition in ON → controls matching
-- Condition in WHERE → filters final result


-- RIGHT JOIN returns: All rows from the RIGHT table And matching rows from the LEFT table
					-- -> If no match exists, NULL values are returned for columns from the LEFT table.
	-- Important Notes : Many companies prefer LEFT JOIN for readability.
    
CREATE TABLE professors (
    prof_id INT PRIMARY KEY,
    prof_name VARCHAR(50)
);
CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    prof_id INT,
    course_name VARCHAR(50)
);
INSERT INTO professors VALUES
(1, 'Dr. Sharma'),
(2, 'Dr. Mehta'),
(3, 'Dr. Iyer');
INSERT INTO courses VALUES
(101, 1, 'Database Systems'),
(102, 2, 'Operating Systems'),
(103, NULL, 'Data Science'),
(104, 5, 'Cyber Security');

-- Show ALL courses Show professor name if assigned If no professor assigned → show "Not Assigned" Handle NULL properly
select
	coalesce(p.prof_name, 'Not Assigned') as professor_name,
    c.course_name
from 
	professors p
right join courses c
	on p.prof_id = c.prof_id;
    
    


CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50)
);
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    amount INT
);
INSERT INTO customers VALUES
(1, 'Rahul'),
(2, 'Neha'),
(3, 'Aman');
INSERT INTO orders VALUES
(101, 1, 5000),
(102, 1, NULL),
(103, 2, 3000),
(104, 5, 7000),
(105, NULL, 2000);

-- Show ALL orders Show customer name If customer does not exist → show "Guest User"
-- Show total order amount per customer If amount is NULL → treat it as 0

select 
	coalesce(c.customer_name, 'Guest User') as cus_name,
    sum(coalesce(o.amount, 0)) as total_amount
from customers c
right join orders o
	on c.customer_id = o.customer_id
group by coalesce(c.customer_name, 'Guest User');
    

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);
CREATE TABLE employees_2 (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    dept_id INT,
    salary INT
);

INSERT INTO departments VALUES
(1, 'IT'),
(2, 'HR'),
(3, 'Finance');
INSERT INTO employees_2 VALUES
(101, 'Rahul', 1, 50000),
(102, 'Neha', 2, NULL),
(103, 'Aman', 5, 60000),
(104, 'Priya', NULL, 45000),
(105, 'Karan', 3, 35000);

-- Show ALL employees Show department name If department does not exist → show "Unassigned" Show employee salary
-- If salary is NULL → treat it as 0 Show only employees whose final salary ≥ 40000

select
	e.emp_name,
    coalesce(d.dept_name, 'Unassigned') as department_name,
    coalesce(e.salary, 0) as final_salary
from departments d
right join employees_2 e
	on d.dept_id = e.dept_id
where coalesce(e.salary, 0) >= 40000;


CREATE TABLE categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(50)
);
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    category_id INT,
    price INT
);
INSERT INTO categories VALUES
(1, 'Electronics'),
(2, 'Clothing'),
(3, 'Books');
INSERT INTO products VALUES
(101, 'Laptop', 1, 70000),
(102, 'Mobile', 1, 30000),
(103, 'Shirt', 2, 2000),
(104, 'Notebook', NULL, 500),
(105, 'Headphones', 1, NULL),
(106, 'Unknown Item', 5, 1500);

-- Show ALL products Show category name If category does not exist → show "Uncategorized"
-- Count how many products exist per category Treat missing category properly Show only categories having product count ≥ 2


select
    coalesce(c.category_name, 'Uncategorized') as category_name,
    count(p.product_id) as product_count
from categories c
right join products p
	on c.category_id = p.category_id
group by coalesce(c.category_name, 'Uncategorized')
having count(p.product_id) >= 2;


-- Show ALL products Show category name If category missing → show "Uncategorized" If price is NULL → treat as 0
-- Show total revenue per category Show only categories where total revenue > 5000

select
	 coalesce(c.category_name, 'Uncategorized') as category_name,
     sum(coalesce(p.price, 0)) as amount
from categories c
right join products p
	on c.category_id = p.category_id
group by coalesce(c.category_name, 'Uncategorized') 
having sum(COALESCE(p.price, 0)) > 5000;


/*

	1️⃣ RIGHT JOIN
	2️⃣ FULL JOIN
	3️⃣ Multiple JOINs
	4️⃣ Self JOIN
	5️⃣ Aggregation + JOIN (Very important)
*/
    