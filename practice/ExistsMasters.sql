											-- EXISTS In ALL In ONE 
use builtKeys;    

/*
	If question says:
			"who have", "who don’t have", "at least one", "no records", "exists", "has related record"
				-> Immediately think EXISTS / NOT EXISTS
	When question says:
			ALL, EVERY, ALWAYS, ONLY
				-> You must think: NOT EXISTS (bad condition)
*/

CREATE TABLE customers_1 (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50)
);
CREATE TABLE orders__1 (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    amount INT
);
INSERT INTO customers_1 VALUES
(1, 'Rahul', 'Mumbai'),
(2, 'Neha', 'Delhi'),
(3, 'Aman', 'Chennai'),
(4, 'Priya', 'Pune'),
(5, 'Rohit', 'Hyderabad');
INSERT INTO orders__1 VALUES
(101, 1, '2024-01-10', 5000),
(102, 1, '2023-12-25', 2000),
(103, 3, '2024-03-15', 7000),
(104, 4, '2022-05-20', 1000);

/*
	A company wants to find:
		Customers who have placed at least one order in 2024.
*/

select *
	from customers_1 c1
    where exists (
		select 1
        from orders__1 o1
        where o1.customer_id = c1.customer_id
        and YEAR(o1.order_date) = 2024
    );

CREATE TABLE customers__1 (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50)
);
CREATE TABLE orders__2 (
    order_id INT PRIMARY KEY,
    customer_id INT,
    amount INT
);
INSERT INTO customers__1 VALUES
(1, 'Rahul'),
(2, 'Neha'),
(3, 'Aman'),
(4, 'Priya');
INSERT INTO orders__2 VALUES
(101, 1, 5000),
(102, 1, 2000),
(103, 2, 800),
(104, 2, 1200),
(105, 3, 3000);

-- Find customers who have placed at least one order, Have NEVER placed an order below 1000
select * 
	from customers__1 c1
    where exists(
		select 1
        from orders__2 o1
        where o1.customer_id = c1.customer_id
    )
    and not exists (
		select 1 
        from orders__2 o3
        where o3.customer_id = c1.customer_id
        and o3.amount < 1000
    );
    
-- Hard : A company wants: Customers who have orders AND every order they placed is strictly 
            -- greater than the average order amount of ALL customers.
            
select * 
from customers__1 c1
where exists (
	select 1
    from orders__2 o1
    where o1.customer_id = c1.customer_id
    and o1.amount > (
		select AVG(o2.amount) from orders__2 o2
    )
);


CREATE TABLE customers__2 (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50)
);
CREATE TABLE categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(50)
);
CREATE TABLE orders__3 (
    order_id INT PRIMARY KEY,
    customer_id INT,
    category_id INT,
    amount INT
);
INSERT INTO customers__2 VALUES
(1, 'Rahul'),
(2, 'Neha'),
(3, 'Aman');
INSERT INTO categories VALUES
(10, 'Electronics'),
(20, 'Clothing'),
(30, 'Groceries');
INSERT INTO orders__3 VALUES
(101, 1, 10, 5000),
(102, 1, 20, 2000),
(103, 1, 30, 1000),
(104, 2, 10, 3000),
(105, 2, 20, 1500),
(106, 3, 10, 4000);

-- Find customers who have ordered from EVERY category. 
select * 
from customers__2 c1
where exists (
	select 1
    from orders__3 o1
    where o1.customer_id = c1.customer_id
)
and not exists (
	select 1
    from orders__3 o2
    where o2.customer_id = c1.customer_id
    and o2.category_id = (
		select category_id
        from categories
    )
);

-- correct one
SELECT *
FROM customers__2 c1
WHERE NOT EXISTS (
    SELECT 1
    FROM categories cat
    WHERE NOT EXISTS (
        SELECT 1
        FROM orders__3 o
        WHERE o.customer_id = c1.customer_id
        AND o.category_id = cat.category_id
    )
);

-- Find customers who ordered from at least 2 different categories.
SELECT *
FROM customers__2 c
WHERE (
    SELECT COUNT(DISTINCT o.category_id)
    FROM orders__3 o
    WHERE o.customer_id = c.customer_id
) >= 2;


CREATE TABLE employees__1 (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50)
);
CREATE TABLE bonuses (
    bonus_id INT PRIMARY KEY,
    emp_id INT,
    bonus_amount INT
);
INSERT INTO employees__1 VALUES
(1, 'Rahul'),
(2, 'Neha'),
(3, 'Aman'),
(4, 'Priya');
INSERT INTO bonuses VALUES
(101, 1, 5000),
(102, NULL, 2000);

-- Find employees who never received any bonus.
select *
	from employees__1 e
	where not exists (
		select 1
        from bonuses b
        where b.emp_id = e.emp_id
    );
    
