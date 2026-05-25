									/*	WHER CONDITIONS */
                                    
create database tways;

use tways;								
            
            
# create a table uses => to create a table on mention database name and table name this is efficient
create table tways.ride (
		ride_id int,
        driver_id int,
        rider_id int,
        pickup_location varchar(80),
        dropoff_location varchar(80),
        ride_date datetime,
        fare decimal(10 , 3)
);   

#use insert keyword to set a value.   #yyyy-md-dd hh:mm:ss
insert into ride (ride_id, driver_id, rider_id, pickup_location, dropoff_location, ride_date, fare)
values								 
(1, 101, 201, 'Chennai',   'Comibatore','2025-1-29 09:00:00', 600.00),
(2, 102, 202, 'Bangalore', 'Hyderabad', '2025-1-29 11:00:00', 700.00),
(3, 103, 203, 'Chennai',   'Madurai',   '2025-1-29 12:30:00', 400.00),
(4, 104, 204, 'Comibatore','Chennai',   '2025-1-29 15:00:00', 600.00),
(5, 105, 205, 'Bangalore', 'Comibatore','2025-1-29 16:00:00', 800.00),
(6, 106, 206, 'Madurai',   'Bangalore', '2025-1-29 02:00:00', 900.00);
                                
                                
select * from tways.ride;
                                
                                /* Applying Where Conditions */
                                
select * from tways.ride
where
fare < 700; 			# let's see the output on applied condition

select * from tways.ride
where 
fare < '700'
order by fare asc; # asc means ascending order and desc means you know

# And then applied two multiple conditions 
select * from tways.ride
where 
fare > 400 and pickup_location = 'Bangalore'     # 'AND' are use to achieve multiple condition
order by fare desc;  # descending order

select * from tways.ride
where 
fare > 400 or pickup_location = 'Chennai'     # 'or' are use to achieve multiple condition
order by fare desc;  # descending order
                                
                                
                                
                                
                                
                                
                                
                                
                                +                                                                         