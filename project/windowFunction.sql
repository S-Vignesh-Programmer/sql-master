									# WINDOW FUNCTION
/*                                    
		A Window function in SQL performs a Calculation across a set of rows related to the current row,
        without changing the number of rows in the result set.
        
			the term "Window" refers to a set of rows that are somehow related to the current row.
            
									TYPES OF WINDOW FUNCTION
												|
						_________________________________________________
                        |						|						|
                        |						|						|
                        |						|						|
					   \ /					   \ /					   \ /	
					AGGREGATE				 RANKING				  VALUE
*/
use zomo;
CREATE TABLE zomo.Sales (
    TransactionID INT,
    Store VARCHAR(50),
    SalesAmount DECIMAL(10, 2)
);

INSERT INTO zomo.Sales (TransactionID, Store, SalesAmount)
VALUES
    (1, 'A', 100.00),
    (2, 'A', 200.00),
    (3, 'A', 150.00),
    (4, 'B', 250.00),
    (5, 'B', 300.00);
    
select * from zomo.Sales;

# Without using window Function.  -> it return table but changing the no of rows so it not efficient
select store , sum(SalesAmount) from zomo.Sales
group by store;

# With using window Function. -> it return the table but not changing the no of rows
								# partition by is nothing but separate the content to work
								# if any querry to see the 'over' keyword you understand this is window function
# Type- 1 
select TransactionID, Store, SalesAmount,
		sum(SalesAmount) over () as totalSales
        from
			Sales;
# Type- 2
select TransactionID, Store, SalesAmount,
		sum(SalesAmount) over (partition by Store ) as totalSales
        from
			Sales;

# Type- 3
select TransactionID, Store, SalesAmount,
		sum(SalesAmount) over (partition by Store order by TransactionID asc) as totalSales
        from
			Sales;