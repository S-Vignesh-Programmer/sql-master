										-- NUMBER FUNCTION

create database if not exists NumFunction;

use NumFunction;

CREATE TABLE employees_salary (
    emp_id INT,
    emp_name VARCHAR(50),
    salary DECIMAL(10,2)
);
INSERT INTO employees_salary (emp_id, emp_name, salary) VALUES
(1, 'Rahul', 45000.50),
(2, 'Anita', 60000.00),
(3, 'Kiran', 38999.75),
(4, 'Neha', 72000.20);

select 
	emp_id,
    emp_name,
    ROUND(salary) as rounded_salary,
    case
		when ROUND(salary) >= 70000 then 'HIGH'
        when ROUND(salary) between 40000 and 69999 then 'MEDIUM'
        else 'LOW'
	end as salary_category
from 
	employees_salary;
    
    
CREATE TABLE payments (
    payment_id INT,
    amount DECIMAL(10,2),
    refund_amount DECIMAL(10,2)
);

INSERT INTO payments VALUES
(1, 1000.50, 200.25),
(2, 500.00, NULL),
(3, 300.75, 400.00),
(4, 1200.99, 0),
(5, 800.40, 100.80);

select 
	payment_id,
    case
        when ROUND(amount - COALESCE(refund_amount, 0)) < 0 then 0
        else ROUND(amount - COALESCE(refund_amount, 0))
    end as rounded
from 
	payments;
    

CREATE TABLE billing (
    bill_id INT,
    total_amount DECIMAL(10,2),
    tax_percent INT,
    items_count INT
);

INSERT INTO billing VALUES
(1, 999.99, 18, 3),
(2, 500.50, 5, 0),
(3, 1200.75, 12, 4),
(4, 300.00, 18, 2),
(5, 750.40, 0, 5);

SELECT
    bill_id,

    CEIL(
        total_amount + (total_amount * COALESCE(tax_percent, 0) / 100)
    ) AS final_amount,

    CASE
        WHEN items_count = 0 THEN 0
        ELSE CEIL(
            (
                total_amount + (total_amount * COALESCE(tax_percent, 0) / 100)
            ) / items_count
        )
    END AS avg_price_per_item

FROM billing;

	
CREATE TABLE subscriptions (
    sub_id INT,
    base_amount DECIMAL(10,2),
    discount_percent INT,
    months INT
);

INSERT INTO subscriptions VALUES
(1, 1200.75, 10, 12),
(2, 500.00, NULL, 6),
(3, 800.40, 110, 4),
(4, 300.99, 5, 0),
(5, 1000.50, 0, 10);

select 
	sub_id,
		ROUND(base_amount - (base_amount * COALESCE(discount_percent, 0) / 100)) < 0  as final_amount,
    case 
		when months = 0 then 0
        else ROUND(
				(
					base_amount - (base_amount * COALESCE(discount_percent, 0) / 100)
                ) * months
        )
    end as final_montly_amount
from 
	subscriptions;

        