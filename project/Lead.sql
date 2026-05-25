										-- LEAD()
								-- to give a window it based on give back to the next value 
                                
use zomo;

drop table if exists zomo.SalesData;

CREATE TABLE if not exists zomo.SalesData (
    SaleID INT,
    EmployeeName VARCHAR(100),
    SaleAmount DECIMAL(10, 2),
    SaleDate DATE
);

INSERT INTO zomo.SalesData (SaleID, EmployeeName, SaleAmount, SaleDate) VALUES
(1, 'Alice', 5000, '2025-01-01'),
(2, 'Bob', 3000, '2025-01-02'),
(3, 'Charlie', 4000, '2025-01-03'),
(4, 'David', 4500, '2025-01-04'),
(5, 'Eva', 5500, '2025-01-05'); 

									-- lead() -> it give back to the store begining of next value.
select SaleID, EmployeeName, SaleAmount, 
lead (SaleAmount) over (order by SaleDate) as NextSaleAmount
from zomo.SalesData;

								-- PROBLEMS -> FIND SALES DIFFERENCE FOR PREVIOUS AND CURRENT MONTH.
						-- USING LEAD() alter

select SaleID, EmployeeName, SaleAmount, 
lead (SaleAmount) over (order by SaleDate) as NextSaleAmount,
lead (SaleAmount) over (order by SaleDate) - SaleAmount as SalesDifference
from zomo.SalesData;
