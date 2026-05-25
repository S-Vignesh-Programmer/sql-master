show databases;
use tways;

									/* CONSTRIANTS */
                                    
#constriants means apply some rules
show tables;

select * from tways.ride;

drop table ride;
							#the "primary key means don't get duplicat element on given fields"
create table tways.ride (
		ride_id int primary key, 
        driver_id int not null,
        rider_id int not null,
        pickup_location varchar(80) not null,
        dropoff_location varchar(80) not null,
        ride_date datetime not null,
        fare decimal(10 , 3) not null
);   

insert into ride (ride_id, driver_id, rider_id, pickup_location, dropoff_location, ride_date, fare)
values								 
(1, 101, 201, 'Chennai',   'Comibatore','2025-1-29 09:00:00', 600.00);

# the primary key are set so not insert a duplicate elements but you change sno 1 to 2 you can insert
select * from tways.ride;


# you can ceate a table to set primary key on last of the line is better way
create table tways.ride (
		ride_id int, 
        driver_id int not null,
        rider_id int not null,
        pickup_location varchar(80) not null,
        dropoff_location varchar(80) not null,
        ride_date datetime not null,
        fare decimal(10 , 3) not null,
        primary key (ride_id , rider_id) 	# this efficient way and this name composite primary key
        # then ride_id allow duplicate but rider_id not allow if any doubt run the code
);   

# describe tways.ride table and desc or describe are same but desc are sometimes work descending order;
 describe tways.ride;
 
insert into tways.ride (ride_id, driver_id, rider_id, pickup_location, dropoff_location, ride_date, fare)
values								 
(1, 101, 202, 'Chennai',   'Comibatore','2025-1-29 09:00:00', 600.00),
(2, 101, 203, 'Chennai',   'Comibatore','2025-1-29 09:00:00', 600.00);

 
select * from tways.ride;