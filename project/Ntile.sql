								-- NTILE

use zomo;

drop table if exists zomo.EmployeeSales;
CREATE TABLE if not exists zomo.EmployeeSales (
    EmployeeID INT,
    EmployeeName VARCHAR(100),
    SalesAmount DECIMAL(10, 2)
);


INSERT INTO zomo.EmployeeSales (EmployeeID, EmployeeName, SalesAmount) VALUES
(1, 'Alice', 10000),
(2, 'Bob', 8500),
(3, 'Charlie', 7500),
(4, 'David', 6000),
(5, 'Eva', 11000),
(6, 'Frank', 4500),
(7, 'Grace', 3000),
(8, 'Hank', 4000),
(9, 'Ivy', 8000),
(10, 'Jack', 9500);

									-- NTILE
		   -- nitle() formula : ntile (4) = total row / ntile    how to come 4 it becomes ntile (4)
select EmployeeID, EmployeeName, SalesAmount,
	ntile(4) over (order by salesAmount desc) as performance
from zomo.EmployeeSales;
				
                -- sum :-    total rows = 10; ntile = 4 
                -- 				total rows / ntile => 10 / 4 = 2.5 so the output give 3 , 3 , 2 , 2 = > 10
						-- it's run inbuilt to give output only know systems
                        -- it make decision on a internally.