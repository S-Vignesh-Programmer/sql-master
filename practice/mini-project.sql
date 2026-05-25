								-- Mini Project – Company Sales Dashboard (SQL Report System)
                                
use salesPerformance;

create table if not exists SalesData (
	sale_id int primary key,
    product_name varchar(50),
    category varchar(30),
    quantity int,
    price decimal(10, 2),
    city varchar(30),
    month varchar(15)
);

insert into SalesData (sale_id, product_name, category, quantity, price, city, month)
values 
		(1, 'Laptop', 'Electronics', 3, 55000, 'Delhi', 'January'),
		(2, 'Mobile', 'Electronics', 5, 20000, 'Mumbai', 'January'),
		(3, 'Tablet', 'Electronics', 2, 30000, 'Chennai', 'February'),
		(4, 'Shoes', 'Fashion', 6, 4000, 'Delhi', 'January'),
		(5, 'T-Shirt', 'Fashion', 10, 800, 'Bangalore', 'February'),
		(6, 'Watch', 'Fashion', 4, 2500, 'Mumbai', 'February'),
		(7, 'TV', 'Electronics', 1, 40000, 'Kolkata', 'March'),
		(8, 'Jeans', 'Fashion', 8, 1200, 'Delhi', 'March'),
		(9, 'Headphones', 'Electronics', 7, 1500, 'Bangalore', 'February'),
		(10, 'Camera', 'Electronics', 2, 30000, 'Chennai', 'March');
        
        
/*
			Q1. Monthly Sales Summary

				Show each month’s total sales (SUM of price × quantity).
				Sort months by total sales descending.
*/

select month,
	sum(price * quantity) as total_sales
from SalesData
group by month
order by total_sales desc;
    
/*
		Q2. Top Performing Category per City

			For each city, find the total sales per category
			and show only those with total sales above ₹50,000.
*/

SELECT city, category, 
       SUM(price * quantity) AS total_sales
FROM SalesData
GROUP BY city, category
HAVING SUM(price * quantity) > 50000
ORDER BY total_sales DESC;



/*
			Q3. High-Value Electronics Cities

					Find the top 2 cities where:

					category = 'Electronics'

					product_name contains the letter 'a' (LIKE '%a%')

					total sales > ₹60,000
*/

SELECT city,
       SUM(price * quantity) AS total_sales
FROM SalesData
WHERE category = 'Electronics'
  AND product_name LIKE '%a%'
GROUP BY city
HAVING SUM(price * quantity) > 60000
ORDER BY total_sales DESC
LIMIT 2;
