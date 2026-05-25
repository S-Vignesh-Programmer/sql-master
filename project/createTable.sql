												/* DIFFERENT WAYS TO CREATE TABLE */
                                                
/*  Method - 1 -> normally create a table */

create table brands (
		sno int primary key,
        brand_list varchar(20) not null,
        brand_position int not null,
        marketShare decimal(5 , 4) not null /* (5 , 4) number of total digit specified in first and next digit mention point after digit*/
);


/* Method - 2 -> copy of table using 'AS' keyword */

create table top_Brands AS
select
	sno,
    brand_list, brand_position ,
    marketShare
from brands
where marketShare > 12;

select * from top_brands;

/* Method - 3 -> temporary create a table and it mainly runs only on the file and temporarly on file it remove temporary keyword and it permanent to store */

# Method - 3 => The main usecase is "reuse" the table content temporarly. And temporarly to store the value and also using some conditions.
create temporary table bottom_brands (
	sno int,
    brand_list varchar(20),
    marketShare decimal(5 , 4)
);

select * from bottom_brands;

/*  Method - 4 -> 'WITH' keyword are temprary to create a table */

WITH tops_Brands AS (
	select sno , brand_list , brand_position, marketShare
    from brands
    where mareketShare > 10
)

create table brands_via;
select * from tops_brands;

