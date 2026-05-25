use salesPerformance;

/*
		Your Task

						Find the top 2 cities where:

						product names contain the letter ‘a’ (use LIKE '%a%')

						category is Electronics

						total sales (price × quantity) per city is more than ₹60,000

						You must show:
						👉 city, and total_sales (as alias name)
						👉 Sort by total sales (highest first)
						👉 Limit result to top 2 cities
	
*/

select city,
sum(price * quantity) as total_sales 
from Sales
where product_name like '%a%'
and category = 'Electronics'
group by city
having sum(price * quantity) > 60000
order by total_sales desc
limit 2




