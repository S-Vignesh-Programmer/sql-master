						-- WINDOW FUNCTION
                        
create database if not exists windowFunc2;
use windowFunc2;

/*
	What is LEAD() ?
		🔹Theory
			LEAD() is a window function used to get the next row value in the result set.
		Simply:
			-> Current Row → See Next Row Value
			-> You do not need JOIN or self join.
            
	 When LEAD() is Used in Interviews
		Very common problems:
			1️⃣ Compare current vs next row
			2️⃣ Stock price increase
			3️⃣ Customer next purchase
			4️⃣ Login gap detection
			5️⃣ Revenue growth
            
	Whenever you see:
		next value
		next order
		next login
		next transaction
	Immediately think LEAD()
*/

CREATE TABLE orders (
    order_id INT,
    customer_name VARCHAR(50),
    order_date DATE
);

INSERT INTO orders VALUES
(1,'Ravi','2024-01-01'),
(2,'Ravi','2024-01-10'),
(3,'Ravi','2024-01-25'),
(4,'Priya','2024-02-01'),
(5,'Priya','2024-02-05'),
(6,'Arjun','2024-03-01');

-- Find the next order date for each customer.
select 
	customer_name,
    order_date,
    LEAD(order_date) OVER(
		PARTITION BY customer_name
        order by order_date
    ) as next_order_date
from orders;

SELECT
    customer_name,
    order_date,
    LEAD(order_date) OVER(
        PARTITION BY customer_name
        ORDER BY order_date
    ) AS next_order,
    DATEDIFF(
        LEAD(order_date) OVER(
            PARTITION BY customer_name
            ORDER BY order_date
        ),
        order_date
    ) AS days_gap
FROM orders;


CREATE TABLE product_prices (
    product_id INT,
    product_name VARCHAR(50),
    price INT,
    update_date DATE
);
INSERT INTO product_prices VALUES
(1,'Laptop',50000,'2024-01-01'),
(1,'Laptop',52000,'2024-01-10'),
(1,'Laptop',51000,'2024-01-20'),
(2,'Mobile',20000,'2024-02-01'),
(2,'Mobile',21000,'2024-02-15'),
(3,'Tablet',15000,'2024-03-01');

-- The company wants to know how the price changed compared to the next update.
/*
	This helps to analyze:
		price increase 📈
		price decrease 📉
		price trends
You must show the next price for the same product.
*/

select product_id, product_name, 
	   price, update_date,
	   LEAD(price) OVER(
			PARTITION BY product_id
            order by update_date
       ) as next_price
from product_prices;


/*
	What is LAG() ?
		LAG() is a window function used to get the previous row value.
Simple meaning
	LEAD() → next row value
	LAG()  → previous row value
    
    Why We Use LAG()
			We use LAG() when we want to compare the current row with the previous row.
		Common real-world uses:
			📈 Compare current price vs previous price
			📅 Compare today sales vs yesterday sales
			👤 Detect customer behaviour changes
			📊 Find difference between transactions
*/

CREATE TABLE sales (
    product_name VARCHAR(50),
    sale_date DATE,
    amount INT
);
INSERT INTO sales VALUES
('Laptop','2024-01-01',50000),
('Laptop','2024-01-05',52000),
('Laptop','2024-01-10',51000),
('Mobile','2024-02-01',20000),
('Mobile','2024-02-05',21000);

-- Find Difference Between Current and Previous Day Sales
/*
	This helps to analyze:
		📈 Sales growth
		📉 Sales drop
		📊 Daily performance
To solve this, we compare today’s sales with the previous day’s sales using LAG().
*/

select
	product_name,
    sale_date,
    amount,
    LAG(amount) OVER (
		PARTITION BY product_name
        ORDER BY sale_date
    ) as previous_day_amount,
    
    amount - LAG(amount) OVER (
		PARTITION BY product_name
        ORDER BY sale_date
    ) as difference_btw_sale
from sales;



CREATE TABLE employee_salary (
    emp_id INT,
    emp_name VARCHAR(50),
    salary INT,
    update_date DATE
);

INSERT INTO employee_salary VALUES
(1,'Ravi',50000,'2023-01-01'),
(1,'Ravi',55000,'2023-06-01'),
(1,'Ravi',53000,'2024-01-01'),
(2,'Priya',60000,'2023-02-01'),
(2,'Priya',65000,'2024-02-01'),
(3,'Arjun',45000,'2023-03-01');

-- HR wants to identify when an employee received a salary increase compared to the previous salary record.

select 
	emp_id,
    emp_name,
    salary,
    update_date,
    LAG(salary) OVER (
		PARTITION BY emp_id
        ORDER BY update_date
    ) as previous_salary,
    salary - LAG(salary) OVER (
		PARTITION BY emp_id
        ORDER BY update_date
    ) as salary_difference
from employee_salary;


/*
	What is SUM() OVER() ?
		SUM() OVER() is a window function used to calculate running totals or cumulative sums without grouping the rows.
		-> Normal SUM() collapses rows.
		-> SUM() OVER() keeps all rows and adds a calculated value.
        
	Why We Use SUM() OVER()
		Companies use it for:
			📊 Daily revenue growth
			📦 Inventory tracking
			💰 Customer spending analysis
			📈 Financial reporting
            
	Important Rule
		If you remove ORDER BY:
			SUM(amount) OVER()
			Then it gives total sum for all rows, repeated in every row.
		Example:
			amount	total
			100		450
			200		450
			150		450
            
	Use PARTITION BY with columns that represent groups:

			Good Columns		Bad Columns
			customer_id	 		order_id
			department			transaction_id
			product_category	primary_key

Because groups contain multiple rows.
*/

SELECT 
    sale_date,
    amount,
    SUM(amount) OVER(
        ORDER BY sale_date
    ) AS running_total
FROM sales;

CREATE TABLE orders_1 (
    order_id INT,
    customer_name VARCHAR(50),
    order_date DATE,
    amount INT
);

INSERT INTO orders_1 VALUES
(1,'Ravi','2024-01-01',1000),
(2,'Ravi','2024-01-05',2000),
(3,'Ravi','2024-01-10',1500),
(4,'Priya','2024-02-01',3000),
(5,'Priya','2024-02-10',1000),
(6,'Arjun','2024-03-01',2000);

-- Running Total of Customer Orders - to track how much money each customer has spent over time.

select
    customer_name,
    order_date,
    amount,
    SUM(amount) OVER(
		PARTITION BY customer_name
        ORDER BY order_date
    ) as running_total_spent
from orders_1;