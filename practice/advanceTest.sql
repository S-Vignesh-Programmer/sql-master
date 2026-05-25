create database if not exists onlineDB;

use onlineDB;

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    product_name VARCHAR(50),
    category VARCHAR(30),
    quantity INT,
    price DECIMAL(10,2),
    city VARCHAR(50),
    month VARCHAR(20),
    status VARCHAR(20)
);

INSERT INTO Orders (order_id, customer_name, product_name, category, quantity, price, city, month, status) VALUES
(1, 'Arjun', 'Laptop', 'Electronics', 2, 55000, 'Delhi', 'January', 'Delivered'),
(2, 'Varun', 'Mobile', 'Electronics', 3, 20000, 'Chennai', 'January', 'Cancelled'),
(3, 'Karan', 'Tablet', 'Electronics', NULL, 30000, 'Mumbai', 'February', 'Delivered'),
(4, 'Ravi', 'Shoes', 'Fashion', 5, 2000, 'Delhi', 'February', 'Delivered'),
(5, 'Deepa', 'Watch', 'Fashion', 4, NULL, 'Pune', 'February', 'Delivered'),
(6, 'Arjun', 'TV', 'Electronics', 1, 40000, 'Delhi', 'March', 'Delivered'),
(7, 'Varun', 'T-Shirt', 'Fashion', 6, 800, NULL, 'February', 'Returned'),
(8, 'Karan', 'Headphones', 'Electronics', 2, 1500, 'Bangalore', 'February', 'Delivered'),
(9, 'Deepa', 'Camera', 'Electronics', 2, 30000, 'Chennai', 'March', 'Delivered'),
(10, 'Ravi', 'Jeans', 'Fashion', 3, 1200, 'Kolkata', 'March', 'Delivered');

/*
	Your Task (Hard)

			You need to create a monthly report that shows:
						Each month and category
						The total sales amount (price × quantity)
							Only include:
								Orders where status = 'Delivered'
								Rows where price and quantity are not NULL and > 0
								Replace missing month with 'Unknown'
								Replace missing city with 'Unknown'
								Show only those (month + category) groups whose total sales > 50,000
								Sort the result by total sales descending
*/

select 
	coalesce(month, 'Unknown') as month,
    coalesce(category, 'Unknown') as category,
    sum(price * quantity) as total_sales
from Orders
where status = 'Delivered'
	  and price is not null
      and quantity is not null
      and price > 0
      and quantity > 0
group by coalesce(month, 'Unknown'), coalesce(category, 'Unknown')
having sum(price * quantity) > 50000
order by total_sales desc;