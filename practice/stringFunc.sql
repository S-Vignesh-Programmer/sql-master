								-- Inbuilt String Functions

use onlineDB;

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    full_name VARCHAR(50),
    email VARCHAR(100),
    city VARCHAR(50)
);
INSERT INTO Customers (customer_id, full_name, email, city) VALUES
(1, '   Arjun Mehta   ', 'ARJUN.MEHTA@GMAIL.COM', 'Delhi'),
(2, 'varun kumar', 'varun_kumar@gmail.com', 'chennai'),
(3, 'KARAN  SINGH', NULL, 'mumbai'),
(4, '  Deepa  Sharma', 'deepa.sharma@outlook.com', NULL),
(5, NULL, 'ravi.patel@gmail.com', 'Kolkata'),
(6, 'sneha  ', '  SNEHA@yahoo.COM', 'Pune');



-- 1️⃣ TRIM() → remove extra spaces

select full_name as original_name,
		trim(full_name) as clean_name
from Customers;

-- 2️⃣ LOWER() → convert to lowercase

select email as original_email,
	lower(email) as lower_email
from Customers;


-- 3️⃣ UPPER() → convert to uppercase

select city as original_city,
	upper(city) as upper_city
from Customers;


-- 4️⃣ COALESCE() → replace NULL values

select city as original_city,
	coalesce(city, 'Unknown') as safe_city
from Customers;


-- 5️⃣ SUBSTRING() → extract part of text
select full_name,
		substring(full_name, 1, 5) as first_5_letters
from Customers;


-- 6️⃣ INSTR() → find position of a character
select email,
		instr(email, '@') as at_position
from Customers;


-- 7️⃣ INITCAP() → capitalize first letter of each word  this fuction not work in mysql instead of 
SELECT CONCAT(
         UPPER(LEFT(TRIM(full_name), 1)),
         LOWER(SUBSTRING(TRIM(full_name), 2))
       ) AS clean_name
FROM Customers;



select 
	coalesce(concat(
		upper(left(trim(full_name), 1)),
        lower(substring(trim(full_name), 2)),
        'Unknown'
	)) as clean_name,
    coalesce(upper(city, 'Unknown')) as city,
    coalesce(email, 'Unknown') as clean_email,
    substring(email, instr(email, '@')+1) as domain
from Customers 
where 
	email is not null 
    and substring(email, instr(email, '@')+1) = 'gmail.com';
    
    

        
    