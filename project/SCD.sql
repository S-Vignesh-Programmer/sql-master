									-- SCD -> Slowly Changing Dimensions
						-- It is a method used in databases to track and preserve historical changes in data over time.

/* Why We Use SCD 
		Track Historical Data: 
			  We want to retain older versions of our data for accurate historical analysis and trend reporting 
              (e.g., how many sales happened when the customer had a different address).
	    
        Data Accuracy: 
		      Ensures that updates to dimension data (like a last name change) won’t override previous valid data in a way that confuses analysis.

		Simplify Reporting and Analytics:
			  Makes it easier for analysts to query the data, knowing they can trust the historical records.
              
              
											Main Types of SCD

												->	Type 1: Overwrite
												->	Type 2: Add New Record
												->	Type 3: Add New Attribute

*/


-- Type 1

create database if not exists scd;

use scd;

create table if not exists scd.dim_product_type1(
		 product_id INT PRIMARY KEY,
		 product_title VARCHAR(255),
         category VARCHAR(100),
         brand VARCHAR(100)
);

insert into scd.dim_product_type1(product_id, product_title, category, brand)
value 
		(101, 'Amazon Echo Dot 3rd Gen', 'Smart Speakers', 'Amazon');
        
select * from scd.dim_product_type1;

-- Using Type - 1.  -> you once update any you can't see any previous record data because it overwrite the data. 
update scd.dim_product_type1
set product_title = 'Amazon Echo (3rd GEN)'
where product_id = 101;

select * from scd.dim_product_type1;



-- Type 2  -> you see the previous record data ok

create table if not exists scd.dim_seller_type2(
		seller_key INT PRIMARY KEY,
		seller_id INT,
		seller_name VARCHAR(255), store_location VARCHAR(255), effective_date DATE,
		end_date DATE,
		is_current BOOLEAN
);

insert into scd.dim_seller_type2(seller_key, seller_id, seller_name, store_location, effective_date, end_date, is_current)
values
		(1, 501, 'Best Sellers Inc.', 'Seattle, WA', '2022-01-01', NULL, TRUE);
        
select * from scd.dim_seller_type2;

update scd.dim_seller_type2
set end_date = '2022-09-22',
is_current = false
where seller_id = 501 and is_current = true;

        
select * from scd.dim_seller_type2;

insert into scd.dim_seller_type2(seller_key, seller_id, seller_name, store_location, effective_date, end_date, is_current)
values
		(2, 501, 'Best Sellers Inc.', 'Mono, WA', '2022-09-22', NULL, TRUE);
        
select * from scd.dim_seller_type2 where seller_id = 501;


-- Type 3  -> int hese type split two category on current and previous category ok then see in these data record only
 
create table if not exists scd.dim_product_type3(
		 product_id INT PRIMARY KEY,
		 product_title VARCHAR(255), 
         current_category VARCHAR(100), 
         previous_category VARCHAR(100)
);

insert into scd.dim_product_type3(product_id, product_title, current_category, previous_category)
values
		(201, 'Amazon Fire TV Stick', 'Streaming Devices', NULL);
        
select * from scd.dim_product_type3;

update scd.dim_product_type3
set previous_category = current_category,
current_category = 'High Quality Player Streaming Devices'
where product_id = 201;

select * from scd.dim_product_type3;