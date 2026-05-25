											-- DATE FUNCTION
                                            
create database if not exists dateFun;
use dateFun;

-- select curdate(), now();

CREATE TABLE orders (
    order_id INT,
    order_date DATE,
    delivery_date DATE
);

INSERT INTO orders VALUES
(1, '2025-01-01', '2025-01-03'),
(2, '2025-01-05', NULL),
(3, '2025-01-02', '2025-01-10'),
(4, '2025-01-08', '2025-01-09');

select 
	order_id,
    case
		when DATEDIFF(delivery_date, COALESCE(order_date, 0)) > 3 then 'LATE'
        else 'ON TIME'
	end as delivery_status
from 
	orders;
    
    
CREATE TABLE orders1 (
    order_id INT,
    order_date DATE,
    delivery_date DATE
);

INSERT INTO orders1 VALUES
(1, '2025-01-01', '2025-01-05'),
(2, '2025-01-03', NULL),
(3, '2024-12-20', '2025-01-02'),
(4, '2025-01-10', '2025-01-10'),
(5, '2024-11-15', NULL);

select 
	order_id,
    case
		when delivery_date is null then 0
        else DATEDIFF(CURDATE(), order_date)
	end as delivery_days,
    
    case
		when delivery_date is null then 'PENDING'
        when DATEDIFF(CURDATE(), order_date) > 7 then 'LATE'
        else 'DELIVERED_ON_TIME'
	end as order_status

from orders1;

SELECT
    order_id,

    DATEDIFF(CURDATE(), order_date) AS order_age_days,

    CASE
        WHEN delivery_date IS NULL THEN 0
        ELSE DATEDIFF(delivery_date, order_date)
    END AS delivery_days,

    CASE
        WHEN delivery_date IS NULL THEN 'PENDING'
        WHEN DATEDIFF(delivery_date, order_date) > 7 THEN 'LATE'
        ELSE 'DELIVERED_ON_TIME'
    END AS order_status

FROM orders1;


CREATE TABLE orders2 (
    order_id INT,
    order_date DATE
);

INSERT INTO orders2 VALUES
(1, '2025-01-10'),
(2, '2025-01-05'),
(3, '2024-12-20'),
(4, '2024-11-01'),
(5, '2025-01-15');

select
	order_id,
    DATEDIFF(CURDATE(), order_date) as order_age_days,
    case
		when DATEDIFF(CURDATE(), order_date) <= 7 then 'RECENT'
        when DATEDIFF(CURDATE(), order_date) between 8 and 30 then 'ACTIVE'
        else 'OLD'
	end as order_category
from orders2;
   
