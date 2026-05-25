										-- LAST_VALUE
						-- must to be use only to sort a last values in this function only use to give output , it's MYSQL ISSUE
                        -- (rows between current row and unbounded following) 
use zomo;

select * ,
last_value (salary) over (partition by EmployeeID order by year
				rows between current row and unbounded following	) as LastSalary
from EmployeeSalaries;

select * ,
first_value (salary) over (partition by EmployeeID order by year) as firstSalary,
last_value (salary) over (partition by EmployeeID order by year
				rows between current row and unbounded following) as LastSalary
from EmployeeSalaries;

							-- PROBLEM -> find salary difference
select * ,
last_value (salary) over (partition by EmployeeID order by year
				rows between current row and unbounded following) as LastSalary,
last_value (salary) over (partition by EmployeeID order by year
				rows between current row and unbounded following) - salary as LastSalaryDifference
from EmployeeSalaries;

