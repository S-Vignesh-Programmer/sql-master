											# AGGREGATION
                                            
								# Set of values are calculate to get one output are called aggregation
                                
create database if not exists agg;

use agg;

drop table if exists agg.CustomerTransactions;

create table if not exists agg.CustomerTransactions (
		id int primary key,
        login_device varchar (40),
        customer_name varchar (70),
        ip_address varchar (16),
		product varchar (100),
        amount decimal (10 , 2) check (amount > 0),
        is_placed boolean,
        is_viewed boolean,
        transaction_status varchar(25)
);

insert into agg.CustomerTransactions 
values
		(1, 'Mobile' , 'Ravi' , '192.168.1.1' , 'Laptop' , 50000.00 , true , false , 'Completed'),
        (2, 'Desktop' , 'Priya' , '192.168.1.2' , 'SmartPhone' , 45000.00 , true , true , 'Completed'),
        (3, 'Mobile' , 'Maran' , '192.168.1.3' , 'HeadPhone' , 1900.00 , false , true , 'Failed'),
        (4, 'Tablet' , 'Meena' , '192.168.1.4' , 'Watch' , 20000.00 , true , false , 'Completed'),
        (5, 'Mobile' , 'Karthi' , '192.168.1.5' , 'Shoes' , 4500.00 , true , true , 'Completed'),
        (6, 'Mobile' , 'Sowmya' , '192.168.1.6' , 'Tablet' , 59999.00 , true , true , 'Completed'),
        (7, 'Tablet' , 'Ramesh' , '192.168.1.7' , 'SmartPhone' , 60000.00 , false , true , 'Failed'),
        (8, 'Desktop' , 'Diviya' , '192.168.1.8' , 'Laptop' , 75000.00 , true , false , 'Completed'),
        (9, 'Mobile' , 'Arun' , '192.168.1.9' , 'SmartWatch' , 1999.00 , true , true , 'Completed'),
        (10, 'Tablet' , 'Deepa' , '192.168.1.10' , 'Laptop' , 120000.00 , false , false , 'Pending');
        
 select * from agg.CustomerTransactions;       
 # count 
 
 select count(*) from agg.CustomerTransactions where transaction_status = 'Failed';
 
 # both two condition using 'AND , OR'
select count(*) from agg.CustomerTransactions where transaction_status = 'Failed' and transaction_status = 'Failed';
select count(*) from agg.CustomerTransactions where transaction_status = 'Failed' and transaction_status = 'Pending';
  # but this method not correct because 'AND' check both condition is true or not

# it just work properly not efficent  
select count(*) from agg.CustomerTransactions where transaction_status = 'Failed' or transaction_status = 'Pending';

# the Efficient Method

  select count(*) from agg.CustomerTransactions where transaction_status in('Failed','Pending'); # it is efficent to use 'in' keyword

# using not to return remaining topics 
  select count(*) from agg.CustomerTransactions where transaction_status not in('Failed','Pending');


# question -> give total revenue , and mention only complete status , and give pending status amount and give failed status amount separately

select sum(amount) from CustomerTransactions;   # This is Total Revenue of Amount

select sum(amount) from CustomerTransactions where transaction_status = 'Completed';   # This is Total Revenue of Completed Amount

select sum(amount) from CustomerTransactions where transaction_status = 'Failed';   # This is Revenue of Failed Amount

select sum(amount) from CustomerTransactions where transaction_status = 'Pending';   # This is Revenue of Pending Amount


# ALAIS NAME it means column name are give alais name that's like set your nickname name and short keyword are "as";
select sum(amount) as Pending_transactions from CustomerTransactions where transaction_status = 'Pending'; 

# MINIMUM TRANSACTIONS

select min(amount) as Minimum_transactions from CustomerTransactions;

#	MAXIMUM 
select max(amount) as Maximum_transactions from CustomerTransactions;

# AVERAGE

select avg(amount) as Average_transactions from CustomerTransactions;


# GROUP BY  you not give 'group by' it cause an error because it is multiple select querry so use group by

# without using group by cause error
select login_device,
sum(amount) as total_revenue
from CustomerTransactions;

#with using group by
select login_device,
sum(amount) as total_revenue
from CustomerTransactions
group by login_device;


 # HAVING -> using only Aggregation it act as a where condition but where is not used in aggregation
 # mainly where are work raw column and before use where condition in group by 
select login_device,
sum(amount) as total_revenue
from CustomerTransactions
group by login_device
having 
	sum(amount) > 150000;