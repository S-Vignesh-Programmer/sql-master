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


-- Keys
/*
	1️⃣ Primary Key
			Definition:
				A column (or set of columns) that uniquely identifies each row.
			Rules:
			  ->  Must be UNIQUE
			  ->  Cannot be NULL
              ->  Only ONE per table  
            Examples:  
				CREATE TABLE students (
					student_id INT PRIMARY KEY,
					student_name VARCHAR(50)
				);

	2️⃣ Candidate Key
			Definition:
				Any column that can uniquely identify a row.
					-> A table can have multiple candidate keys.
					-> One of them is chosen as Primary Key.
		    Examples: 
				CREATE TABLE users (
					user_id INT,
					email VARCHAR(100),
					phone VARCHAR(15)
				);
			If:
				-> user_id is unique
				-> email is unique
				Then both are Candidate Keys.
				
                If we choose user_id as PRIMARY KEY →
				email is still a candidate key (but not primary).
                
	3️⃣ Super Key
			Definition:
				Any combination of columns that uniquely identifies a row.
					=> Super Key = Candidate Key + extra columns.
                    
			Example:
			  ->  If user_id is unique:
					These are Super Keys:
						(user_id)
						(user_id, email)
						(user_id, phone)
						(user_id, email, phone)
					But only minimal unique key = Candidate Key.
                    
			  ->  Key Relationship
					Super Key ⊃ Candidate Key ⊃ Primary Key
	
    4️⃣ Composite Key
			Definition:
				Primary key made of more than one column.
			Example:
					CREATE TABLE student_courses (
						student_id INT,
						course_id INT,
						PRIMARY KEY (student_id, course_id)
					);
			Here:
				student_id alone → not unique
				course_id alone → not unique
				Together → unique
		  ->  So this is Composite Primary Key.
          
	 5️⃣ Foreign Key
			Definition:
				Column that references Primary Key of another table.
			Creates relationship.
				CREATE TABLE employees (
					employee_id INT PRIMARY KEY,
					department_id INT,
					FOREIGN KEY (department_id)
					REFERENCES departments(department_id)
				);
	
    6️⃣ Surrogate Key
			Definition:
				-> Artificial key created just to uniquely identify rows.
				-> Usually auto-increment ID.
				-> Not meaningful in real world.

			Example:
				order_id INT AUTO_INCREMENT PRIMARY KEY
			Even if order has:
				-> customer_id
				-> order_date
				-> product_id
			We still create order_id as surrogate key.
*/
