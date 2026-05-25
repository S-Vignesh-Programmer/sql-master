									-- WINDOW FUNCTION
create database if not exists windowFunc1;
use windowFunc1;

/*
	What is RANK()
		RANK() is used to give ranking to rows based on a column.
        
	Why Use RANK()?
		We use it when we want:
			-> Top employees
			-> Top salaries
			-> Leaderboard ranking
			-> Competition ranking
	
    When to Use RANK()
		Use when duplicate values should have the same rank.
	
    Problem with RANK()
		It skips numbers.
			Example:
				1
				2
				2
				4
			There is no rank 3.
*/

CREATE TABLE products (
    product_id INT,
    product_name VARCHAR(50),
    category VARCHAR(50),
    price INT
);
INSERT INTO products VALUES
(1,'iPhone','Mobile',90000),
(2,'Samsung Galaxy','Mobile',80000),
(3,'OnePlus','Mobile',75000),
(4,'Realme','Mobile',40000),
(5,'Dell Laptop','Laptop',95000),
(6,'HP Laptop','Laptop',85000),
(7,'Lenovo Laptop','Laptop',85000),
(8,'Asus Laptop','Laptop',60000);

-- find the top 3 most expensive products in each category.

select product_id, product_name, category, price
from (
	select product_id, product_name, category, price,
		   RANk() OVER(
				PARTITION BY category
                ORDER BY price desc
           ) as row_rank
	from products
) t
where row_rank <= 3;

-- find the top 3 most expensive products in each category. using ROW_NUMBER()

SELECT product_id, product_name, category, price
FROM (
    SELECT *,
           ROW_NUMBER() OVER(
               PARTITION BY category
               ORDER BY price DESC
           ) AS rn
    FROM products
) t
WHERE rn <= 3;



CREATE TABLE sales (
    sale_id INT,
    product_name VARCHAR(50),
    category VARCHAR(50),
    amount INT
);

INSERT INTO sales VALUES
(1,'Laptop','Electronics',900),
(2,'Mobile','Electronics',800),
(3,'Tablet','Electronics',800),
(4,'Shirt','Clothing',200),
(5,'Jeans','Clothing',350),
(6,'Jacket','Clothing',350),
(7,'Sofa','Furniture',1000),
(8,'Chair','Furniture',300);

-- Top Selling Products per Category , find the top 2 highest selling products in each category based on total sales amount.

select *
from (
	select *,
    RANK() OVER (
		partition by category
        order by amount desc
    ) as rn 
    from sales
) t
where rn <= 2;


CREATE TABLE employees (
    emp_id INT,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary INT
);

INSERT INTO employees VALUES
(1,'Ravi','IT',90000),
(2,'Priya','IT',85000),
(3,'Arjun','HR',80000),
(4,'Meena','HR',80000),
(5,'Karan','Finance',75000),
(6,'Anita','Finance',70000);

-- Find the 3rd Highest Salary - find the employee who has the 3rd highest salary in the company.
-- Important
		-- If two employees have the same salary, they should get the same rank.
		-- Return employees with rank = 3.
        
select *
from (
	select *,
    RANK() OVER (
        order by salary desc
    ) as rn 
    from employees
) t
where rn = 3;


/*
	What is DENSE_RANK()
		DENSE_RANK() assigns ranking numbers to rows based on ordering, similar to RANK(), but without skipping numbers when there are ties.
    In simple words:
		-> Same values → same rank
		-> Next rank does NOT skip numbers
        
	
*/
-- A company wants to find the top 2 highest salaries among employees.
/*
	Rules:
		-> If two employees have the same salary, they should get the same rank.
		-> Rank numbers should not skip (this is why we use DENSE_RANK()).
		-> Return employees whose rank ≤ 2.
*/

SELECT *
FROM (
    SELECT *,
           DENSE_RANK() OVER(
                ORDER BY salary DESC
           ) AS salary_rank
    FROM employees
) t
WHERE salary_rank <= 2;


-- Find the 2nd Highest Salary in Each Department
CREATE TABLE employees_1(
    emp_id INT,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary INT
);
INSERT INTO employees_1 VALUES
(1,'Ravi','IT',90000),
(2,'Priya','IT',85000),
(3,'Arjun','IT',85000),
(4,'Meena','HR',70000),
(5,'Karthik','HR',65000),
(6,'Anita','HR',65000),
(7,'Rahul','Finance',80000),
(8,'Sita','Finance',75000);

select *
from (
	select *,
    DENSE_RANK() OVER(
		partition by department
        order by salary desc
    ) as rn
    from employees_1
) t
where rn = 2;


/*
	The main difference
    
1️⃣ ROW_NUMBER()
	🔹 Theory
			Assigns a unique number to every row
			Even if values are the same, numbers are different
			No duplicates in ranking
	Example:
		-> First order per customer
		-> Latest login per user
        
2️⃣ RANK()
	🔹 Theory
			Same values get same rank
			But next rank is skipped
	Example:
			Competition ranking
			(1st, 2nd, 2nd, 4th)
            
3️⃣ DENSE_RANK()
	🔹 Theory
			Same values get same rank
			No rank skipping
	Example:
			-> Top 3 salaries
			-> Top 3 products
*/

