												# STRING HANDLING
										
                                        
use agg;
create table if not exists agg.customerDetials (
		id int primary key,
        customer_name varchar (35),
        email varchar (50),
		city varchar (40),
        phoneNo int unique
);

insert into agg.customerDetials 
values
		(1  , 'Ravi Kumar'  , 'ravi.kumar@example.com'  , 'Chennai'   , 98983434),
        (2  , 'Priya Sharma', 'priya.sharma@example.com', 'Banglore'  , 98955434),
        (3  , 'Arjun Kumar' , 'arjun.kumar@example.com' , 'Hyderabad' , 98900434),
        (4  ,     'Raj'     , 'raj@example.com'         , 'Mumbai'    , 98911434),
        (5  ,   'praveen'   , 'praveen@example.com'     , 'Kochi'     , 98966434);
        
select * from agg.customerDetials;


												# STRING BUILTIN METHODS OR FUNCTIONS

# -> LENGTH

select length(customer_name) as customer_Length
from 
	agg.customerDetials;

    
# -> UPPER

select upper(customer_name) as customer_UpperCase
from 
	agg.customerDetials;

    
# -> LOWER

select lower(customer_name) as customer_LowerCase
from 
	agg.customerDetials;
   
   
# -> CONCAT

select concat(customer_name , ' - ' , city  , ' - ' , 'TN') as customer_name_city_state     # TN means tamil nadu that it act as a hotcoding  
from  
	agg.customerDetials;


    
# -> SUBSTRING

select substring(customer_name , 1 , 7) as customer_name_prefix
from 
	agg.customerDetials;
    



# -> TRIM => LTRIM , RTRIM  L - LEFT , R - RIGHT

select trim('  mac  ') as testing
from 
	agg.customerDetials;
    

    
# -> PADDING => LPAD , RPAD 

# just like to add some content use padding
select rpad(customer_name , 15 , '*') as customer_name_padding
from 
	agg.customerDetials; 

    
# -> REPLACE

select replace(customer_name , ' ' , '_') as customer_name_replace
from 
	agg.customerDetials;
    


# -> INSTR

select instr(customer_name , 'a') as customer_name_of_find_position_of_givenInput
from 
	agg.customerDetials;
    

    
# -> LEFT AND RIGHT

select left(customer_name , 6) as customer_name_of_printLeftSide_name
from 
	agg.customerDetials;
    
    
# -> REVERSE

select reverse(customer_name) as customer_name_print_reverse
from 
	agg.customerDetials;
   
   
   
# -> FORMAT

select format(amount , 2) as amount_mention_comma_separately
from 
	agg.customerDetials;


# AND MAINLY ONE FUNCTION INSIDE TO USE ANOTHER FUNCTION