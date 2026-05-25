use agg;

create table if not exists agg.orderId(

		order_id int not null primary key,
        customer_id int not null,
        order_amount decimal (10 , 2) check (order_amount > 100),
        order_date date
);

create table if not exists agg.customerData(
		customer_id int not null primary key,
        customer_name varchar(50),
        city varchar(55)
);

insert into agg.orderId 
values	
		(101  ,  1  ,   5000.00  , '2025-01-11'),
        (102  ,  2  ,   10000.00 , '2025-01-12'),
        (103  ,  3  ,   3300.00  , '2025-01-13'),
        (104  ,  4  ,   1500.00  , '2025-01-14'),
        (105  ,  1  ,   7000.00  , '2025-01-15'),
        (106  ,  5  ,   8000.00  , '2025-01-16');
        
insert into agg.customerData 
values
		(1  ,  'Ravi Kumar'   , 'Chennai'),
		(2  ,  'Priya Sharma' , 'Bangalore'),
        (3  ,  'Arjun Mehta ' , 'Hyderabad'),
        (4  ,  'Meena Gupta ' , 'Mumbai'),
        (5  ,  'Karthi Raj'   , 'Chennai');
        
select * from agg.orderId;
select * from agg.customerData;

select 
	replace(city , 'Mumbai' , 'Delhi') as change_city
from
	agg.customerData;
    
update agg.customerData set city = 'Delhi' where customer_id = 4;

select 
	customer_name,
    (select max(order_amount) from orderId) as max_of_order_amount
from
	agg.customerData;
    
    
										# SUB QUERRY IN WHERE CONDITIONS

# 'in' keyword usage are simpliy. the table are contains the data to use 'in' 
select 
		customer_name
        from customerData
        where customer_id in (
			select distinct customer_id
            from orderId
            where order_amount >= 5000
        );
        
select distinct customer_id
            from orderId
            where order_amount >= 5000;
            
							
												# IN  and  EXISTS
                              # EXISTS - are check a data on table suppose it contains top of the table then it find break;                 
                                         # main notes if any to use on where condition to must after use column name
                                         # alternatively , to use where keyword after 'exists' keyword
										#	-> exists keyword are used to check data or contains or not . suppose it contains it return total box like true or false.

# with contain data on table it return all content of table
select customer_name from customerData
where exists ( 			# it returns the total box of the content but it works only contains the data 
	select * from customerData where city = 'Chennai' 
);

# with not contain data on tabe it return empty box
select customer_name from customerData;

												# USING IN KEYWORD
# it return only given input of the date to check the table it contains and it returns only on the data.

select 
		order_date
from 
		agg.orderId
where customer_id in ( 			# it returns the total box of the content but it works only contains the data 
	select customer_id from customerData where city = 'Bangalore' 
);

select 
		order_amount
from 
		agg.orderId
where customer_id in (
select customer_id from customerData where city = 'Delhi' 
);
														
													# 	NOT EXISTS and NOT IN
select 
		order_amount
from 
		agg.orderId
where customer_id not in (
select customer_id from customerData where city = 'Delhi' 
);

select 
		order_amount
from 
		agg.orderId
where not exists (
select customer_id from customerData where city = 'Delhi' 
);


													# MINI VERSION OF JOINS TO ACHIEVE BY SUBQUERRY
select 
	customer_name,
    city,
    (select sum(order_amount)
    from orderId o
    where o.customer_id = c.customer_id ) as total_orders
from customerData c;
