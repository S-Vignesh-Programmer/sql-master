
								 -- CASE WHEN practice
use onlineDB;

CREATE TABLE customers (
    customer_id INT,
    customer_name VARCHAR(50),
    email VARCHAR(100)
);

INSERT INTO customers (customer_id, customer_name, email) VALUES
(1, 'Ramesh', 'ramesh@gmail.com'),
(2, 'Priya', NULL),
(3, 'Kumar', ''),
(4, 'Sita', '     '),
(5, 'Thomas', 'thomas@yahoo.com'),
(6, 'Ankit', 'ankit@gmail.com');

select
	customer_id,
    customer_name,
    email,
    case 
		when email is null or TRIM(email) = '' then 'NO EMAIL'
        when SUBSTRING(TRIM(email), LOCATE('@' , TRIM(email))) = '@gmail.com' then 'GMAIL USER'
        else 'OTHER EMAIL'
	end as email_status
from 
	customers;
    
CREATE TABLE students1 (
    student_id INT,
    student_name VARCHAR(50),
    marks INT
);
INSERT INTO students1 (student_id, student_name, marks) VALUES
(1, 'Arun', 92),
(2, 'Beena', 78),
(3, 'Charan', 65),
(4, 'Divya', 55),
(5, 'Ezhil', 89),
(6, 'Farah', 74);

select 
	student_id,
	student_name,
    marks,
    case 
		when marks >= 90 then 'A'
        when marks between 75 and 89 then 'B'
        when marks between 60 and 74 then 'C'
        else 'Fail'
	end as grade
from 
	students1
    order by marks desc;

    
        
CREATE TABLE employees1 (
    emp_id INT,
    emp_name VARCHAR(50),
    phone VARCHAR(15)
);

INSERT INTO employees1 (emp_id, emp_name, phone) VALUES
(1, 'Ravi', '9876543210'),
(2, 'Meena', NULL),
(3, 'Arun', ''),
(4, 'Karthik', '   '),
(5, 'Divya', '12345'),
(6, 'Suresh', '98765432101');

select 
	emp_id,
    emp_name,
    phone,
    case 
		when phone is null or TRIM(phone) = '' or TRIM(phone) = ' '  then 'NOT PROVIDED'
        when LENGTH(phone) = 10 then 'VALID'
        else 'INVALID'
	end as phone_status
from 
	employees1;
    

CREATE TABLE employees_salary1 (
    emp_id INT,
    emp_name VARCHAR(50),
    salary INT
);

INSERT INTO employees_salary1 (emp_id, emp_name, salary) VALUES
(1, 'Ajay', 90000),
(2, 'Bhavya', 65000),
(3, 'Chitra', 48000),
(4, 'Deepak', NULL),
(5, 'Esha', 80000),
(6, 'Farhan', 52000);

select
	 emp_id,
     emp_name,
     salary,
     case 
		when salary is null or salary = '' then 0
		when salary >= 80000 then round(salary * 0.20)
        when salary between 50000 and 79999 then round(salary *0.10)
        else round(salary * 0.05)
	 end as bonus
from 
	employees_salary1;


CREATE TABLE employees_salary12 (
    emp_id INT,
    emp_name VARCHAR(50),
    salary INT
);

INSERT INTO employees_salary12 (emp_id, emp_name, salary) VALUES
(1, 'Ajay', 90000),
(2, 'Bhavya', 65000),
(3, 'Chitra', 48000),
(4, 'Deepak', NULL),
(5, 'Esha', 80000),
(6, 'Farhan', 52000),
(7, 'Gopal', NULL);

select 
	case 
		when salary is null then 'NOT DISCLOSED'
		when salary >= 80000 then 'HIGH'
        when salary between 50000 and 79999 then 'MEDIUM'
        else 'LOW'
	end as salary_category,
	count(*) as total_employees
from 
	employees_salary12
    group by salary_category;
	
SELECT 
    CASE 
        WHEN salary IS NULL THEN 'NOT DISCLOSED'
        WHEN salary >= 80000 THEN 'HIGH'
        WHEN salary BETWEEN 50000 AND 79999 THEN 'MEDIUM'
        ELSE 'LOW'
    END AS salary_category,
    COUNT(*) AS total_employees
FROM employees_salary12
GROUP BY
    CASE 
        WHEN salary IS NULL THEN 'NOT DISCLOSED'
        WHEN salary >= 80000 THEN 'HIGH'
        WHEN salary BETWEEN 50000 AND 79999 THEN 'MEDIUM'
        ELSE 'LOW'
    END;

    