create database if not exists salesPerformance;

use salesPerformance;


create table if not exists Sales (
	sale_id int primary key,
    product_name varchar(50),
    category varchar(30),
    quantity int,
    price decimal(10, 2),
    city varchar(30)
);

insert into Sales (sale_id, product_name, category, quantity, price, city)
values
(1, 'Laptop', 'Electronics', 3, 55000, 'Delhi'),
(2, 'Mobile', 'Electronics', 5, 20000, 'Mumbai'),
(3, 'Tablet', 'Electronics', 2, 30000, 'Chennai'),
(4, 'Shoes', 'Fashion', 6, 4000, 'Delhi'),
(5, 'T-Shirt', 'Fashion', 10, 800, 'Bangalore'),
(6, 'Watch', 'Fashion', 4, 2500, 'Mumbai'),
(7, 'TV', 'Electronics', 1, 40000, 'Kolkata'),
(8, 'Jeans', 'Fashion', 8, 1200, 'Delhi'),
(9, 'Headphones', 'Electronics', 7, 1500, 'Bangalore'),
(10, 'Camera', 'Electronics', 2, 30000, 'Chennai');


/*
		Question 1: Mid-Range Electronics Products
        
        Show all Electronics products whose price is between ₹10,000 and ₹40,000,
and sort them in descending order of price.
*/

select * from Sales 
where price between 10000 and 40000
order by price desc;


/*
		Question 2 – Smart Product Filtering
	Scenario: Marketing Team Filter

The marketing team wants to analyze specific products and locations for a new campaign.
They are only interested in:

Products whose names contain the word "a" (for example: Camera, Tablet, Laptop).

Sales that happened in Delhi, Chennai, or Mumbai.

*/

select * from Sales
where product_name like '%a%' 
and city in ('Delhi', 'Chennai', 'Mumbai');


/*
	Question 3 – Sales Summary Report
			Scenario: Sales Report by Category

The company wants to analyze total and average sales per category.
They also want to see only those categories whose total sales amount is above ₹50,000.
*/

select category,
	sum(price * quantity) as total_sales,
	avg(price) as avg_price
from Sales
group by category
having sum(price * quantity) > 50000
order by total_sales desc;


/*
		Find each city’s total sales amount ( SUM(price * quantity) ),
but show only cities where total sales > 50,000,
and sort them by total sales (highest first).

Also, show only the top 3 cities.
*/

select city,
	sum(price * quantity) as total_sales
from Sales
group by city
having total_sales > 50000
order by total_sales desc
limit 3;

/*
		Your Task

			Find each city’s total sales for the Electronics category only,
			but show only those cities whose total Electronics sales > ₹50,000,
			and sort the result from highest to lowest total sales.
*/

select city,
	sum(price * quantity) as total_sales
from Sales where category = 'Electronics'
group by city
having sum(price * quantity) > 50000
order by total_sales desc;


