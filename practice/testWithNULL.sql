use salesPerformance;

create table if not exists ProductSales (
		sale_id int primary key,
        product_name varchar(50),
		category varchar(30),
		quantity int,
		price decimal(10, 2),
        month varchar(15),
		city varchar(30)
);

insert into ProductSales (sale_id, product_name, category, quantity, price, month, city)
values 
		(1, 'Laptop',    'Electronics', 3,   55000,  'January',   'Delhi'),
		(2, 'Mobile',    'Electronics', 0,   25000,  'January',   'Chennai'),
		(3, 'Tablet',    'Electronics', 2,   NULL,   'February',  'Delhi'),
		(4, 'Shoes',     'Fashion',     5,   2000,   'February',  'Kolkata'),
		(5, 'Watch',     'Fashion',     4,   2500,    NULL,        NULL),
		(6, 'TV',        'Electronics', 1,   40000,  'March',     'Bangalore'),
		(7, 'T-Shirt',   'Fashion',     8,   800,    'February',  'Delhi'),
		(8, 'Headphones','Electronics', NULL,1500,   'February',  'Mumbai'),
		(9, 'Camera',    'Electronics', 2,   30000,  'March',     'Chennai'),
		(10, 'Jeans',    'Fashion',     3,   1200,    NULL,       'Kolkata');
        
        
/*
	Your Task

		Write a query to find:
						Each month and category
						Their total sales amount
						Ignore rows with NULL or 0 in price or quantity
						Replace missing months (NULL) with 'Unknown'
						Replace missing city (NULL) with 'Unknown'
						Sort the result by total sales (descending)
*/

select 
	coalesce(month , 'Unknown') as month,
	coalesce(city , 'Unknown') as city,
    sum(price * quantity) as total_sales
from ProductSales
where price is not null 
	  and quantity is not null
      and price > 0
      and quantity > 0
group by coalesce(month , 'Unknown'), coalesce(city , 'Unknown')
order by total_sales desc;
      