										# NULL HANDLING
                                        
create table if not exists agg.userData(
		id int not null primary key auto_increment,
        customer_name varchar(50),
        email varchar (60),
        phone_number varchar (60),
		address varchar (100),
        amount decimal (10 , 2) check (amount > 100)
);


insert into agg.userData 
values 
		(1 , 'Ravi'  , 'ravi@example.com'    , 9483294232 , 'Chennai'   , '4500.00'),
        (2 ,'Priya'  ,        null           , 9587194292 , 'Bangalore' , null),
        (3 ,'Arjun'  , 'arjun@example.com'   ,    null    , 'Hyderabad' , '5500.00'),
        (4 ,'Meena'  ,        null           ,    null    , 'Mubai'     , '1400.00'),
        (5 ,'Karthi' , 'karthi@example.com'  , 9483094232 ,    null     , '3000.00');
        
select * from agg.userData;


# null handling

#with using null handling
select count(*) from userData where phone_number is not null;

# without using null handling
insert into agg.userData 
values 
		(6 , 'vegas'  , 'vegas@example.com'    , 9483294232 ,  'null'   , '4500.00'); 
        # the difference of null these are return a normal null but these 'null' are return string type 
        # so you check both the condition's -> String = 'null' and normal NULL;
        
# so write the querry to check both type of null handling

select count(*) from userData where phone_number is null;  # it check normal null stay or not

select count(*) from userData where phone_number = 'null'; # it check a String 'null'


#to check all column to any null

select 
	id,
    customer_name,
    phone_number,
    email,
    address
from 
	userData
where 
	email is null
    or phone_number is null;
    
    
											# MORE STEP TO HANDLE NULL IT'S REAL TYPE OF HANDLING BEST WAY
  
  
insert into agg.userData 
values 
		(7 , 'rai'    , 'rai@example.com'      , 9101019432 ,  'Madurai'   , null), 
        (8 , 'john'   , 'john@example.com'     , 9412329432 ,  'Bengal'    , null), 
        (9 , 'rohan'  , 'rohan@example.com'    , 9480094232 ,  'namman'    , null);


										# COALESCE
							# the coalesce is the method with replace null with actual value . and also use more arguments  
select 
	  id,
      customer_name,
      amount,
      coalesce(amount , '0.00')	
from
	agg.userData;
                      
# it give first not null value after not use in not null value and you want it. you create again give select coalsece to create null
select coalsece (null , null , null , '0.00' );  # -> working
select coalsece (null , null , null , '0.00' , null , '11') ; # ->  working properly for both two null

										
                                        # INSTEAD OF COALESCE USE IFNULL
				
select 
	  id,
      customer_name,
      amount,
      ifnull(amount , '00.00')	
from
	agg.userData;
    
    
select 
	  id,
      customer_name,
      amount,
      coalsece(null , null , null , '00.00')	
from
	agg.userData;
 

