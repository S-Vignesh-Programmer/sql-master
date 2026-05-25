									#JOINS

create database if not exists zomo;

use zomo;

create table if not exists zomo.Restaurants (
	id int primary key,
    name varchar(40),
    location varchar(70)
);


insert into zomo.Restaurants (id , name , location)
values 
		(1 , 'ABC Bistro' , 'New York'),
        (2 , 'The Foodie' , 'Los Angeles'),
        (3 , 'Tasty Treat', 'Chicago');
        
        
create table if not exists zomo.OrderDetials (
	order_id int primary key,
    restaurant_id int not null,
    order_date date
);

insert into zomo.OrderDetials (order_id , restaurant_id , order_date)
values 
		(1 , 1 , '2024-07-09'),
        (2 , 1 , '2024-07-10'),
        (3 , 2 , '2024-07-13'),
        (4 , 4 , '2024-07-16');
        
select * from zomo.Restaurants;
select * from zomo.OrderDetials;

								# joins -> works on venn diagram

# Using Joins to print restaurants name and order date on question is to print both table matchID
select 
R.name as restaurant_name,        # Alais name for resaurant_name 'R' for Restaurants Table
O.order_date					  # Alais name for order_date 'O' for OrderDetials Table 
from zomo.Restaurants R
join zomo.OrderDetials O on R.id = O.restaurant_id;



# Using Left Join -> to left side to give all values and match also give

select 
R.name as restaurant_name,
O.order_date
from zomo.Restaurants R
left join zomo.OrderDetials O on R.id = O.restaurant_id;


# Using Right Join -> to Right side to give all values and match also give

select 
R.name as restaurant_name,
O.order_date
from zomo.Restaurants R
right join zomo.OrderDetials O on R.id = O.restaurant_id;

# Using join to Achieve Multiple condition
select 
R.name as restaurant_name,        
O.order_date					  
from zomo.Restaurants R
join zomo.OrderDetials O on R.id = O.restaurant_id
#multiple conditions
join zomo.customer c on c.cust_id = O.customer_id; # these are used to get customer details



# SELF JOINING 

drop table if exists Employee;

create table Employee (
	id int primary key,
    name varchar (80) not null,
    manager_id int 
);

insert into Employee (id , name , manager_id) 
values 
		(1 , 'Alice' , 3),
        (2 , 'john'  , 3),     # bob is a manager id is 3 then , alice , john , diana manager are bob
        (3 , 'Bob'  , NULL),
        (4 , 'Diana'  , 3);
        
select 
	 e.name as employee_name,
     m.name as manager_name
from Employee e
# use any join or left join
left join Employee m
	on e.manager_id = m.id;