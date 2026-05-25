									-- Join vs Subquery vs EXISTS
use LearnJoin_1;
/*
		1️⃣ JOIN
			What it does:
					Combines rows from multiple tables.
			Used when:
					You need columns from multiple tables.
			Why JOIN?
					Because we need columns from both tables.
                    
		2️⃣ Subquery (IN)
			What it does:
					Uses result of one query inside another query.
			Used when:
					Filtering based on another table.
			Why Subquery?
					We only need employee columns.
					We are filtering based on department.
                    
		3️⃣ EXISTS
			What it does:
				Checks if matching rows exist.
				Stops checking after first match (very efficient).
		
Difference Table (Very Clear)
	Feature	              JOIN	        IN Subquery	              EXISTS
	Combine tables	       Yes	           No					   No
	Used for filtering	   Sometime        Yes    	     		   Yes
	Performance	           Good	           Slower on large data	   Best for large data
	Stops early	           No	           No	 				   Yes

*/

/*
	Constraints
		NOT NULL 
        UNIQUE 
        PRIMARY KEY 
        FOREIGN KEY 
        CHECK 
        DEFAULT
*/

-- NOT NULL
	-- Column cannot store NULL value.
    
CREATE TABLE employees (
    emp_id INT,
    emp_name VARCHAR(50) NOT NULL
);

-- UNIQUE
	-- All values in column must be different.

CREATE TABLE users (
    user_id INT,
    email VARCHAR(100) UNIQUE
);
	-- UNIQUE allows NULL (only one NULL in some DBs).

-- PRIMARY KEY
	-- UNIQUE , NOT NULL , Identifies each row uniquely
    
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50)
);
		-- Cannot be duplicate, Cannot be NULL
		-- One table → only ONE primary key.
        
-- FOREIGN KEY
		-- Creates relationship between two tables.

CREATE TABLE departments (
    department_id INT PRIMARY KEY
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    department_id INT,
    FOREIGN KEY (department_id)
        REFERENCES departments(department_id)
);

 -- CHECK
	  -- Restricts allowed values.

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    age INT CHECK (age >= 18)
);

  -- DEFAULT
		-- If no value given → default value inserted.

CREATE TABLE users (
    user_id INT PRIMARY KEY,
    status VARCHAR(20) DEFAULT 'ACTIVE'
);

-- If you insert:
INSERT INTO users (user_id) VALUES (1);