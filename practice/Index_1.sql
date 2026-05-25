												-- INDEX

create database if not exists Advanced;
use Advanced;

/*
	What is an INDEX?
		An INDEX is a database object that improves the speed of SELECT queries.
        
	Without index → you read every page.
	With index → you go to the index page and directly find the topic

	Example: 
		CREATE TABLE employees (
			emp_id INT,
			emp_name VARCHAR(50),
			salary INT
		);
	Data example:
		emp_id	  emp_name	  salary
		  1			Ravi	  40000
		  2			Priya	  60000
		  3			Arjun	  50000
		  4			Meena	  70000
          
 ️ Query Without Index
		SELECT * 
		FROM employees
		WHERE salary = 50000;
	Database must check every row.
	Process:
	Row1 → Row2 → Row3 → Row4
		This is called: Full Table Scan

Time complexity: O(n)
	Slow when table has millions of rows.

*/

/*
	Creating an INDEX
			CREATE INDEX idx_salary
			ON employees(salary);

			Now database creates a B-Tree structure internally.

		Example idea:
			Salary Index
					40000 → row1
					50000 → row3
					60000 → row2
					70000 → row4
			Now query becomes faster.
	
		-> Query With Index
				Same query:
					SELECT * 
					FROM employees
					WHERE salary = 50000;

		-> Database jumps directly to:  50000 → row3
		-> Time complexity: O(log n)
			Much faster 
			
	Why Index Slows INSERT / UPDATE

		Example:
			INSERT INTO employees VALUES (5,'Sita',65000);
		Database must:
				1️⃣ Insert row in table
				2️⃣ Insert row in index structure
			So extra work.
				Table update
				+ Index update
		That’s why:
				Operation	  Effect
				 SELECT	 		Fast
				 INSERT			Slightly slow
				 UPDATE			Slightly slow
				 DELETE			Slightly slow
                 
	When to Use Index
			Good for columns used in:
				WHERE
				JOIN
				ORDER BY
				GROUP BY

			Example:
				SELECT * FROM orders WHERE customer_id = 10;
			Index on:
				customer_id
                
	When NOT to Use Index

			Avoid index on:
				1️⃣ Small tables
				2️⃣ Columns with few unique values

			Example:
				gender
				status
			3️⃣ Columns frequently updated
*/
