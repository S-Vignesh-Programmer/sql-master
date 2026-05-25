							-- UNION and UNION ALL
create database if not exists LearnJoin_2;
use LearnJoin_2;

/*
	1️⃣ What is UNION?
			UNION is used to combine the result of two or more SELECT queries.
				-> It removes duplicate rows automatically.
	   Why Use UNION?
			Use UNION when:
				->	You want unique combined result
				->	Duplicate rows must be removed
				->	Reporting queries
		When UNION is NOT Good
			Don’t use UNION when:
				-> You need duplicates
				-> Performance is critical with large data
				-> You actually need JOIN instead
			Important:
				-> UNION combines rows.
				-> JOIN combines columns.
*/

CREATE TABLE permanent_employees (
    employee_id INT,
    employee_name VARCHAR(50)
);

CREATE TABLE contract_employees (
    employee_id INT,
    employee_name VARCHAR(50)
);
INSERT INTO permanent_employees VALUES
(1, 'Ravi'),
(2, 'Priya'),
(3, 'Arjun');

INSERT INTO contract_employees VALUES
(4, 'Meena'),
(5, 'Ravi'),
(6, 'Karthik');

-- You are working in a company that has two types of employees:
		-- => Permanent Employees
		-- => Contract Employees
	-- => A combined list of all employees
	-- => Even if same name appears in both tables, show all records
    
select employee_name from permanent_employees
UNION ALL
select employee_name from contract_employees;


/*
	What is UNION ALL?
			Same as UNION… But does NOT remove duplicates
			It keeps everything.
            
	Why Use UNION ALL?
		Use UNION ALL when:
			-> You want all data
			-> Duplicates are meaningful
			-> Performance matters
			-> Big datasets
            
	Main Difference
			UNION	 					UNION ALL
			  Removes duplicates		  Keeps duplicates
			  Slightly slower			  Faster
			  Uses DISTINCT internally	  No duplicate check
*/

CREATE TABLE domestic_sales (
    sale_id INT,
    customer_name VARCHAR(50),
    amount INT
);

CREATE TABLE international_sales (
    sale_id INT,
    customer_name VARCHAR(50),
    amount INT
);
INSERT INTO domestic_sales VALUES
(1, 'Ravi', 5000),
(2, 'Priya', 7000),
(3, 'Arjun', 4000);

INSERT INTO international_sales VALUES
(4, 'Meena', 10000),
(5, 'Karthik', 6000),
(6, 'Divya', 8000);

-- You are working in a company that has:

		-- domestic_sales
		-- international_sales
-- Manager wants:
		-- => Combined list of all sales
		-- => Show:
			-- sale_id
			-- customer_name
			-- amount
-- Sort the final result by amount (highest to lowest)

select sale_id, customer_name, amount from domestic_sales
UNION ALL
select sale_id, customer_name, amount from international_sales
order by amount desc;