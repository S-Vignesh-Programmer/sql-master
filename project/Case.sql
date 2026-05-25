									# CASE - CONDITIONAL STATEMENTS

use agg;

# and main method are used to 'LIMIT' method
select * from agg.userData limit 2; # the limit is very efficient approach for every cloud related concepts

								# USING HOTCODE 
                    # to find condition value without using table so it is called hotcode.

# basic to check the process.

select        # => these are basic conditions to check on all condition let's try
case
	when 9 > 1 then 'true'
    else  'false'
end as NormalTest;

# Algin change to try
select case when 7 < 5 then 'true' else 'false' end as AlignTest;

# using multiple condition's 

select
case
	when 9 > 1 then 'true'
    when 10 > 5 then 'yes'
    else  'false'
end as NormalTest;

select
case
	when 9 > 1 and 10 < 2 then 'true'
    else  'false'
end as NormalTest;

select
case
	when 9 > 1 or 10 < 2 then 'true'
    else  'false'
end as NormalTest;

select
case
	when 9 > 1 and not 10 < 2 then 'true'
    else  'false'
end as NormalTest;

# Check a Conditions using to table


create table if not exists agg.userData(
		id int not null primary key auto_increment,
        customer_name varchar(50),
        email varchar (60),
        phone_number varchar (60),
		address varchar (100),
        amount decimal (10 , 2) check (amount > 100)
);

drop table if exists agg.userData;

describe agg.userData;

insert into agg.userData 
values 
		(1 , 'Ravi' , 'ravi@example.com' , 9483294232 , 'Chennai' , '4500.00'),
        (2 ,'Priya' , null , 9587194292 , 'Bangalore' , null),
        (3 ,'Arjun' , 'arjun@example.com' , null , 'Hyderabad' , '5500.00'),
        (4 ,'Meena' , null , null , 'Mubai' , '1400.00'),
        (5 ,'Karthi' , 'karthi@example.com' , 9483094232 , null , '3000.00');
        
select * from agg.userData; 

# check conditions
select 
	customer_name,
    amount,
    case 
		when amount > 4000 then 'High Spender'
        when amount between 2000 and 3000 then 'Medium Spender'
        when amount <= 2000 then 'Low Spender'
	else  'No Data'
    end as spending
from userData;

# then check a condition based work

select 
	customer_name,
    case
		when phone_number is null then email
	end as contact
    from agg.userData;
    

select 
	customer_name,
    case
		when phone_number is null then email or customer_name
	end as contact
    from agg.userData;
    

select 
	customer_name,
    case
		#when phone_number is null then email
        when phone_number and email is null then customer_name
        else 'No Data'
	end as contact
    from agg.userData;

# this is a efficient method
select 
	customer_name,
    case
		when phone_number is null and email is null then '9999999' # this method are used to 'null handling' 
		when phone_number is null then email
        else phone_number
	end as contact
    from agg.userData;
    
