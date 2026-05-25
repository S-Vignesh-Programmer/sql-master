							-- CASE WHEN PRACTICE

use onlineDB;

CREATE TABLE raw_users (
    user_id INT,
    full_name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(50),
    signup_source VARCHAR(20)
);

INSERT INTO raw_users (user_id, full_name, email, city, signup_source) VALUES
(1, '  rahul kumar ', 'RAHUL@gmail.com ', ' banglore', 'web'),
(2, NULL, 'priya@yahoo.com', 'Chennai', 'mobile'),
(3, 'Ankit', NULL, ' delhi ', 'web'),
(4, '  ', 'sita@GMAIL.com', NULL, 'mobile'),
(5, 'Ramesh', 'ramesh@gmail.com', 'Mumbai', 'web'),
(6, 'Kiran', 'kiran@outlook.com', 'Mumbai', 'partner'),
(7, 'Priya', 'priya@gmail.com', ' banglore', 'web');

 -- MYSELF TO SOLVE THIS
select
	distinct
	case
		when full_name is null or TRIM(full_name) = '' then 'UNKNOWN'
		else CONCAT(
				UPPER(LEFT(SUBSTRING_INDEX(TRIM(REGEXP_REPLACE(full_name, ' +', ' ')),' ', 1), 1)),
				LOWER(SUBSTRING(SUBSTRING_INDEX(TRIM(REGEXP_REPLACE(full_name, ' +', ' ')), ' ', 1), 2)),
				' ',
				UPPER(LEFT(SUBSTRING_INDEX(TRIM(REGEXP_REPLACE(full_name, ' +', ' ')), ' ', -1), 1)),
				LOWER(SUBSTRING(SUBSTRING_INDEX(TRIM(REGEXP_REPLACE(full_name, ' +', ' ')), ' ', -1), 2))
			 ) 
	end as clean_name,
    LOWER(TRIM(email)) as clean_email,
    UPPER(TRIM(COALESCE(city, 'UNKNOWN'))) as clean_city,
    
    case 
		when email is null or TRIM(email) = '' then 'NO_EMAIL'
        when LOWER(SUBSTRING(TRIM(eamil), LOCATE('@', TRIM(email)) + 1)) = 'gmail.com' then 'GMAIL_USER'
        else 'OTHER_EMAIL'
	end as user_type,
    
    COUNT(*) as total_users
from 
	raw_users
    where signup_source = 'web' or signup_source = 'mobile'
    group by clean_city
    order by total_users desc;
	
    -- ANSWER
SELECT
    UPPER(
        CASE
            WHEN city IS NULL OR TRIM(city) = '' THEN 'UNKNOWN'
            WHEN LOWER(TRIM(city)) = 'banglore' THEN 'bangalore'
            ELSE TRIM(city)
        END
    ) AS clean_city,

    COUNT(*) AS total_users
FROM raw_users
WHERE signup_source IN ('web', 'mobile')
GROUP BY
    UPPER(
        CASE
            WHEN city IS NULL OR TRIM(city) = '' THEN 'UNKNOWN'
            WHEN LOWER(TRIM(city)) = 'banglore' THEN 'bangalore'
            ELSE TRIM(city)
        END
    )
ORDER BY total_users DESC;


CREATE TABLE orders12 (
    order_id INT,
    customer_name VARCHAR(50),
    phone VARCHAR(15),
    city VARCHAR(50),
    order_amount INT
);

INSERT INTO orders12 (order_id, customer_name, phone, city, order_amount) VALUES
(1, '  rahul ', '9876543210', ' banglore', 1200),
(2, NULL, NULL, 'Chennai', 500),
(3, 'Ankit', '12345', ' delhi ', 300),
(4, '   ', '98765432101', NULL, 900),
(5, 'Ramesh', '9876543210', 'Mumbai', 1500),
(6, 'Kiran', NULL, 'Mumbai', 700),
(7, 'Priya', '9876543210', ' banglore', 1100);

select
	order_id,
    case
		when customer_name is null or TRIM(customer_name) = '' then 'UNKNOWN'
        else CONCAT(
				UPPER(LEFT(TRIM(customer_name), 1)),
                LOWER(SUBSTRING(TRIM(customer_name), 2))
			 )
	end as clean_name,
    
    case 
		when phone is null or TRIM(phone) = '' then 'NO PHONE'
        when LENGTH(phone) = 10 then 'VALID'
        else 'INVALID'
	end as phone_status,
    
    case 
		when city is null or TRIM(city) = '' then 'UNKNOWN'
        else UPPER(TRIM(city))
	end as clean_city,
    
    case 
		when order_amount >= 1000 then 'HIGH_VALUE'
        else 'LOW_VALUE'
    end as order_category
from 
	orders12;
