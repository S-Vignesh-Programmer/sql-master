								# CONSTRIANTS PART - 2
                                
create database if not exists goto;  # 'if' condition means check a table already create or not if you already create show the output not cause an error

use goto;

drop table if exists goto.driver;
 
create table if not exists goto.drivers (
	driver_id int primary key,
    driver_name varchar(50),
    license_number varchar(60) unique    # unique means does not allow duplicate element and allow null
);

create table if not exists goto.rider (
		ride_id int primary key,
        driver_id int,
        pickup_location varchar(100),
        dropoff_location varchar(100),
        ride_date datetime,
        fare decimal(7 , 2) check (fare > 400),
        
        foreign key (driver_id) references goto.drivers (driver_id)
);

# the foreign key connect to the another table and not allow delete , duplicate elements, drop of table
# then run the command describe the table to see key -> "MUL" it means foreign key

describe goto.drivers;
describe goto.rider;

insert into goto.drivers (driver_id, driver_name, license_number) 
values  (101, ' Marian ', ' XYQ1212 '),
		(102, ' Maran ', ' ZZ1243 '),
        (103, ' Vera ', ' WQE9887 ');
        
insert into goto.rider (ride_id, driver_id, pickup_location, dropoff_location, ride_date, fare) 
values (301, 101, ' Chennai ', ' Banglore ', ' 2025-02-10 08:30:00 ', 1200.00),
	   (302, 102, ' Kerala ', ' Banglore ', ' 2025-02-10 09:50:00 ', 1600.00),
       (303, 101, ' Bangolre ', ' Chennai ', ' 2025-02-10 12:30:00 ', 1250.00),
       (304, 103, ' Hyderabad ', ' Banglore ', ' 2025-02-10 05:30:00 ', 1900.00);

select * from goto.drivers;
select * from goto.rider;

									# Worst Case Scenario

/* INSERT SCENARIO */
# it just insert a data to rider table but it can't accept because the driver_id are assign 999 but not driver table not avialable for driver_id -> 999
# so, it cause an error , because it contains 'foreign key'                         
insert into goto.rider (ride_id, driver_id, pickup_location, dropoff_location, ride_date, fare) 
values (305, 999, ' Chennai ', ' Banglore ', ' 2025-02-10 08:30:00 ', 1200.00);

/* DELETE SCENARIO */

delete from goto.drivers where driver_id = 103;
# it definitely cause an error because it contains 'foreign key ' and drive_id connect to rider table so not yet

#but it delete a driver_id in rider table but cause some problem you delete id future to see you can't understand and affect the driver
# so, don't use but just you definietly know how to work 
# and main point you delete the driver_id in rider table and also delete a driver_id in driver table 

delete from goto.rider where driver_id = 103;

										# CHECK A IF CONDITION TO CREATE A TABLE IN SAME CHECK IT CAUSE AN ERROR or WARNING
                                        
create table if not exists goto.rider (
	sno int 
);  

# yes, it cause an warning it works good

										# ON DELETE CASCADE 
							# it means delete any id or any and also delete using 'foreign key'
                            
drop table if exists goto.drivers;
drop table if exists goto.rider;

create table if not exists goto.drivers (
	driver_id int primary key,
    driver_name varchar(50),
    license_number varchar(60) unique    # unique means does not allow duplicate element and allow null
);

create table if not exists goto.rider (
		ride_id int primary key,
        driver_id int,
        pickup_location varchar(100),
        dropoff_location varchar(100),
        ride_date datetime,
        fare decimal(7 , 2) check (fare > 400),
        
        foreign key (driver_id) references goto.drivers (driver_id) on delete cascade # it breaks the rules on "foreign key"
);

insert into goto.drivers (driver_id, driver_name, license_number) 
values  (101, ' Marian ', ' XYQ1212 '),
		(102, ' Maran ', ' ZZ1243 '),
        (103, ' Vera ', ' WQE9887 ');
        
insert into goto.rider (ride_id, driver_id, pickup_location, dropoff_location, ride_date, fare) 
values (301, 101, ' Chennai ', ' Banglore ', ' 2025-02-10 08:30:00 ', 1200.00),
	   (302, 102, ' Kerala ', ' Banglore ', ' 2025-02-10 09:50:00 ', 1600.00),
       (303, 101, ' Bangolre ', ' Chennai ', ' 2025-02-10 12:30:00 ', 1250.00),
       (304, 103, ' Hyderabad ', ' Banglore ', ' 2025-02-10 05:30:00 ', 1900.00);

select * from goto.drivers;
select * from goto.rider;

# it delete any rider or driver table because using "on delete cascade"
# it delete both rider and driver table id
delete from goto.drivers where driver_id = 102;

								  # MARK DELETE FOR USING MARK THE TABLE ON DELETE -> SOFT DELETE that also called FLAG
							# it not delete but mark the column it achieve to using boolean values
                            
alter table goto.rider add column is_delete boolean default false;
# now you add column on is_delete table it just put on the table on boolean values '0' -> false , '1' -> true that '1' for mark on delete 

update goto.rider set is_delete = true where driver_id = 103; # that not consider in analysis in true value filled box

# default means insert automatically insert in all column