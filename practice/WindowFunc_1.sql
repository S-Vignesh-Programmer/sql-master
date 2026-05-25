										-- WINDOW FUNCTION
                                        
use windowFunc;

CREATE TABLE employees_2 (
    id INT,
    name VARCHAR(50),
    department VARCHAR(50),
    salary INT
);

INSERT INTO employees_2 VALUES
(1,'Ravi','IT',90000),
(2,'Priya','IT',80000),
(3,'Arjun','IT',70000),
(4,'Meena','HR',65000),
(5,'Karthik','HR',60000),
(6,'Anu','HR',55000);

-- Second Highest Salary Per Department
select 
	name, 
    department, 
    salary
from (
	select *,
		ROW_NUMBER() OVER(
			partition by department
            order by salary desc
        ) as row_num
	from employees_2
) t
where row_num = 2;

-- Many interviewers don't want ROW_NUMBER() for this question.
-- They expect the classic SQL solution:
			-- This is one of the most famous SQL interview questions.
SELECT 
MAX(salary)
FROM employees_2
WHERE salary < (
    SELECT MAX(salary)
    FROM employees_2
);


SELECT id, name, department, salary
FROM employees_2
WHERE salary = (
    SELECT MAX(salary)
    FROM employees_2
    WHERE salary < (
        SELECT MAX(salary)
        FROM employees_2
    )
);


-- The third highest salary in the company
SELECT id, name, department, salary
FROM employees_2
WHERE salary = (
	SELECT MAX(salary)
	FROM employees_2
	WHERE salary < (
		SELECT MAX(salary)
		FROM employees_2
		WHERE salary < (
			SELECT MAX(salary)
			FROM employees_2
		)
	)
);

-- Second Highest Salary
SELECT *
FROM employees_2
ORDER BY salary DESC
LIMIT 1 OFFSET 1;

-- Third Highest Salary
SELECT *
FROM employees_2
ORDER BY salary DESC
LIMIT 1 OFFSET 2;


SELECT *
FROM employees
ORDER BY salary DESC
LIMIT 1 OFFSET 1;

-- Query to Find Duplicate Emails
SELECT *,
	COUNT(*) AS count
FROM employees
WHERE email IN (
    SELECT email
    FROM employees
    GROUP BY email
    HAVING COUNT(*) > 1
);

-- What is OFFSET
	-- OFFSET is used to skip a number of rows before returning the result.
    
    
-- get the latest order for each customer.

SELECT order_id, customer_name, order_date, amount
FROM (
    SELECT *,
           ROW_NUMBER() OVER(
               PARTITION BY customer_name
               ORDER BY order_date DESC
           ) AS rn
    FROM orders
) t
WHERE rn = 1;
    
    
CREATE TABLE logins (
    user_id INT,
    login_date DATE
);

INSERT INTO logins VALUES
(1,'2024-01-01'),
(1,'2024-01-02'),
(1,'2024-01-03'),
(2,'2024-01-01'),
(2,'2024-01-03'),
(2,'2024-01-04');

-- Consecutive Login Days
select user_id
from (
	select user_id,
		   login_date,
           login_date - INTERVAL ROW_NUMBER() OVER(
					partition by user_id
                    order by login_date
           ) day as grp
	from logins
) t
group by user_id, grp
having count(*) >= 3;

-- First Order of Each Customer
SELECT order_id, customer_name, order_date, amount
FROM (
    SELECT *,
           ROW_NUMBER() OVER(
               PARTITION BY customer_name
               ORDER BY order_date
           ) AS rn
    FROM orders
) t
WHERE rn = 1;

-- Find Customers Who Placed More Than 1 Order in the Same Day
SELECT customer_name, order_date
FROM (
    SELECT customer_name,
           order_date,
           ROW_NUMBER() OVER(
               PARTITION BY customer_name, order_date
               ORDER BY order_id
           ) AS rn
    FROM orders
) t
WHERE rn > 1;

CREATE TABLE logins_1 (
    user_id INT,
    login_date DATE
);

INSERT INTO logins_1 VALUES
(1,'2024-01-01'),
(1,'2024-01-02'),
(1,'2024-01-03'),
(1,'2024-01-06'),
(2,'2024-02-01'),
(2,'2024-02-03'),
(2,'2024-02-04'),
(2,'2024-02-05');

-- Find the Longest Consecutive Login Streak for Each User
select user_id, MAX(streak) as longest_streak
from (
	select user_id, count(*) as streak
    from (
		select user_id,
			   login_date,
               DATE_SUB(login_date, INTERVAL ROW_NUMBER() OVER(
					partition by user_id
                    order by login_date
               )day) as grp
		from logins_1
    ) t
    group by user_id, grp
) x
group by user_id;
    
