										-- CASE WHEN

-- CASE WHEN + GROUP BY + HAVING

use onlineDB;

CREATE TABLE orders9 (
    order_id INT,
    customer_name VARCHAR(50),
    phone VARCHAR(15),
    city VARCHAR(50),
    order_amount INT
);

INSERT INTO orders9 (order_id, customer_name, phone, city, order_amount) VALUES
(1, '  rahul ', '9876543210', ' banglore', 1200),
(2, NULL, NULL, 'Chennai', 500),
(3, 'Ankit', '12345', ' delhi ', 300),
(4, '   ', '98765432101', NULL, 900),
(5, 'Ramesh', '9876543210', 'Mumbai', 1500),
(6, 'Kiran', NULL, 'Mumbai', 700),
(7, 'Priya', '9876543210', ' banglore', 1100),
(8, 'Asha', '9876543210', 'Delhi', 1300),
(9, 'Manoj', NULL, 'Chennai', 1600),
(10, 'Sita', '9876543210', 'Mumbai', 400);


select 
	UPPER(TRIM(COALESCE(city, 'Unknown'))) as city,
    COUNT(*) as total_orders
from 
	orders9
    group by UPPER(TRIM(COALESCE(city, 'Unknown'))) 
    having
		SUM(
			case 
				when order_amount >= 1000 then 1
                else 0
			end
        ) >= 2;
        
        
-- UPDATE + CASE WHEN + WHERE (very tricky)

CREATE TABLE ordersPrac (
    order_id INT,
    city VARCHAR(50),
    order_amount INT,
    delivery_status VARCHAR(20)
);

INSERT INTO ordersPrac VALUES
(1, ' banglore', 1200, NULL),
(2, NULL, 500, 'delivered'),
(3, ' delhi ', 300, NULL),
(4, 'Mumbai', 1600, NULL),
(5, 'banglore', 800, 'cancelled');

update ordersPrac
set
	delivery_status = case
						when delivery_status is null and order_amount >= 1000 then 'PRIORITY'
                        when delivery_status is null and order_amount < 1000 then 'NORMAL'
                        when delivery_status is not null then delivery_status
					   end; 
	
select 
	UPPER(TRIM(COALESCE(city, 'UNKNOWN'))) as city
from 
	ordersPrac;
    
select * from ordersPrac


