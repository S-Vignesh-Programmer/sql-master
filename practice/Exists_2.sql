						-- CORRELATED EXISTS
use builtKeys;                     

/*
	What is Correlated EXISTS
		A subquery that uses a column from the outer query.
        If subquery depends on outer row → it is correlated.
        
        select *
		from employees e
		where exists (
			select 1
			from orders o
			where o.emp_id = e.emp_id
		);
        
        See this:
			e.emp_id
				This comes from outer query. So subquery depends on outer row. That makes it correlated.
*/

-- An e-commerce company wants to find: 
	-- Customers who have placed an order AND have at least one order that was delivered late.
    
create table if not exists builtKeys.customer(
	customer_id int primary key,
    customer_name varchar(50),
    city varchar(50)
);

INSERT INTO customer VALUES
(1, 'Rahul', 'Delhi'),
(2, 'Anita', 'Mumbai'),
(3, 'Suresh', 'Chennai'),
(4, 'Meena', 'Pune');

create table if not exists builtKeys.orderss(
	order_id int primary key,
	customer_id int,
    order_date date,
    delivery_date date
);
INSERT INTO orderss VALUES
(101, 1, '2024-01-01', '2024-01-05'), -- On time
(102, 1, '2024-02-01', '2024-02-10'), -- Late
(103, 2, '2024-03-01', '2024-03-03'), -- On time
(104, 3, '2024-04-01', '2024-04-15'); -- Late

-- Find customers who: 1️⃣ Have at least one order  2️⃣ Have at least one late delivery
select *
	from customer c
    where exists (
		select 1
        from orderss o
        where o.customer_id = c.customer_id
        and delivery_date > DATE_ADD(o.order_date, INTERVAL 5 DAY)
    )

