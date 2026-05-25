											-- QUERY OPTIMIZATION
                                            
/*
		1️⃣ What is an Index?
				-> An Index is a special data structure used to speed up data retrieval from a table.
					It works like a book index.

					Example:
							Book index:
								Database → Page 50
								Transaction → Page 80
								SQL → Page 120
					-> Instead of reading the whole book, you jump directly to the page.
					-> Database index works the same way.
		2️⃣ Why We Use Index?

					Without index:
							MySQL scans every row (Full Table Scan)

					With index:
							MySQL jumps directly to required rows

					Example:
							Table rows = 10,000,000

					Query:
							SELECT * FROM orders
							WHERE customer_id = 500;

						=> Without index → MySQL checks all 10 million rows ❌
						=> With index → MySQL finds rows very quickly ✅
                        
		3️⃣ How to Create Index
					Syntax:
							CREATE INDEX index_name
							ON table_name(column_name);

					Example:
							CREATE INDEX idx_customer
							ON orders(customer_id);
*/

-- 4️⃣ Real Interview Example Table

create database if not exists optimiz;
use optimiz;

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product VARCHAR(50),
    amount INT
);
INSERT INTO orders VALUES
(1,101,'Laptop',50000),
(2,102,'Mobile',20000),
(3,101,'Keyboard',2000),
(4,103,'Monitor',15000),
(5,101,'Mouse',1000);

-- Find all orders of customer 101.

		-- Query:
				SELECT *
				FROM orders
				WHERE customer_id = 101;

		-- If the table has millions of rows, this query becomes slow.
        
		-- Optimization Using Index
			-- Create index:
				CREATE INDEX idx_customer
				ON orders(customer_id);
			-- Now MySQL uses the index.
			
-- Check Query Plan
                EXPLAIN
				SELECT *
				FROM orders
				WHERE customer_id = 101;
		-- Output will show:
					-- type = ref
					-- key = idx_customer
		-- This means index is used.
	
/*
	 1. Avoid SELECT *
				=> Fetching all columns increases I/O and memory usage.
			Bad ❌
				SELECT * FROM employees;

			Better ✅
				SELECT name, salary
				FROM employees;

			=> Only required columns are retrieved.
            
	2. Use EXPLAIN
				=> Analyze how MySQL executes queries.

					Example:
						EXPLAIN SELECT * 
						FROM orders
						WHERE customer_id = 10;

					It shows:
						-> index usage
						-> number of rows scanned
						-> join type
                
	3. Use Proper JOINs
				=> Avoid unnecessary joins.

			Bad:
				SELECT *
				FROM orders, customers
				WHERE orders.customer_id = customers.id;
				
			Better:
				SELECT *
				FROM orders
				JOIN customers
				ON orders.customer_id = customers.id;
                
	4. Use Composite Index
				=> If multiple columns are used in WHERE.

			Example:
				SELECT *
				FROM orders
				WHERE customer_id = 10
				AND order_date = '2025-01-01';

			Create index:
				CREATE INDEX idx_customer_date
				ON orders(customer_id, order_date);
                
	5. Avoid Functions on Indexed Columns
			Bad:
					SELECT *
					FROM orders
					WHERE YEAR(order_date) = 2025;

			-> Index cannot be used.

			Better:
					SELECT *
					FROM orders
					WHERE order_date BETWEEN '2025-01-01'
					AND '2025-12-31';
                    
                    
	6. Use EXISTS Instead of IN (for large data)
			Example:
				Better:
					SELECT name
					FROM customers c
					WHERE EXISTS (
						SELECT 1
						FROM orders o
						WHERE o.customer_id = c.id
					);
*/