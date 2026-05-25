								-- INDEX
                                
-- TYPES OF INDEX

/*
	What is a Clustered Index?
			A Clustered Index determines the physical order of data in the table.
	That means:
			Table data is stored in the same order as the index.
		So the table itself becomes the index.
            
	Create Clustered Index:
			CREATE CLUSTERED INDEX idx_empid
			ON employees(emp_id);

			Now database physically sorts the table.
            
	Key Characteristics
			Feature	                   Clustered Index
			Physical sorting	            Yes
			Number per table	          Only ONE
			Speed for range queries	      Very fast
			Storage	                      Same as table
            
	Why Only ONE Clustered Index?
			Because table data can only be physically sorted one way.
		Example:
			You cannot sort table both by
				emp_id
				salary
			at the same time.
			So only one clustered index allowed.
            
	Example Query
			SELECT *
			FROM employees
			WHERE emp_id BETWEEN 2 AND 4;

		-> Clustered index makes this very fast because rows are already sorted.
		-> Database reads rows sequentially.
        
	Without index:
		3 → 1 → 4 → 2
	With clustered index:
		1 → 2 → 3 → 4
			Data stored sorted.
*/


/*
	What is a Non-Clustered Index?

		 ->	A Non-Clustered Index is a separate structure from the table that stores:
				Indexed column value + pointer to actual row
		 ->	So it does NOT change the physical order of the table.

			Think:
				Non-Clustered Index = Lookup table
            
	 Create Non-Clustered Index
			CREATE INDEX idx_salary
			ON employees(salary);

			-> Now database creates a separate index structure.

			Example:
				Salary Index
					40000 → row2
					50000 → row1
					60000 → row4
					70000 → row3
			-> Each value points to the row location in table.
            
	        Key Characteristics
				Feature	Non-Clustered     Index
				 Physical sorting	       No
				 Separate structure	       Yes
				 Pointers to rows	       Yes
				 Number per table	       Many allowed
     
     Why Many Non-Clustered Indexes?
			   Because they don't change table order.
			Example:
				You can create indexes on:
					CREATE INDEX idx_salary ON employees(salary);
					CREATE INDEX idx_name ON employees(emp_name);
					CREATE INDEX idx_dept ON employees(department_id);
			Each index is separate.
            
     Interview Comparison
			Feature					Clustered			Non-Clustered
			Physical order of table		Yes					No
			Separate structure			No					Yes
			Number allowed				1					Many
			Speed				Faster for range queries	Good for search
*/


/*
    What is a Composite Index?
			A Composite Index is an index created on two or more columns.
		Example:
			CREATE INDEX idx_customer_date
			ON orders(customer_id, order_date);
			
		Here the index is built on:
			customer_id + order_date
		So the database stores them together.
     
     When to Use Composite Index

			Use when queries filter multiple columns together.
		Example:
			WHERE customer_id AND order_date
			WHERE department_id AND salary
			WHERE product_id AND category_id
	
    What is a Unique Index?

			A Unique Index ensures that all values in the indexed column are unique.
		That means:
			No duplicate values are allowed.
			If you try to insert a duplicate value, the database throws an error.
            
	Create Unique Index
			CREATE UNIQUE INDEX idx_email
			ON users(email);

		-> Now the column email must be unique.
        
	Unique Index vs Normal Index
			Feature	Normal 				Index	Unique Index
			Duplicates allowed			 Yes		No
			Search speed				 Fast	    Fast
			Data integrity				 No	        Yes
            
		-> You can have multiple unique indexes.
        
        
	What is a B-Tree?
		A B-Tree (Balanced Tree) is a tree data structure used to store index values in sorted order.
		It allows the database to search, insert, and delete data very fast.

		Think:
			B-Tree = Fast search structure for indexes
            
	B-Tree Properties
			1️⃣ Data is sorted
			2️⃣ Tree remains balanced
			3️⃣ Every search path is almost same length

			That is why it is called: Balanced Tree
            
	Simple Example:

			-> Suppose we index this column:

			salary Values:

				10000
				20000
				30000
				40000
				50000
				60000
				70000

			B-Tree structure might look like this:

						   40000
						/          \
				   20000            60000
				  /     \          /      \
				10000 30000     50000   70000
			3️⃣ How Search Works
				Query:

					SELECT *
					FROM employees
					WHERE salary = 50000;

				Search steps:

					Step1 → Start at root (40000)
					Step2 → 50000 > 40000 → go right
					Step3 → 50000 < 60000 → go left
					Step4 → Found 50000

				Only few steps needed.
				Time complexity: O(log n)
				Much faster than:  O(n)
						(full table scan)
*/