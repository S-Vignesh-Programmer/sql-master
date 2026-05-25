											-- LAG()
                                            
use zomo;

drop table if exists zomo.EmployeeSalaries;
CREATE TABLE zomo.EmployeeSalaries (
    EmployeeID INT,
    EmployeeName VARCHAR(100),
    Salary DECIMAL(10, 2),
    Year INT
);
INSERT INTO zomo.EmployeeSalaries (EmployeeID, EmployeeName, Salary, Year) VALUES
(1, 'Alice', 5000, 2023),
(1, 'Alice', 5500, 2024),
(2, 'Bob', 4500, 2023),
(2, 'Bob', 4800, 2024),
(3, 'Charlie', 4000, 2023),
(3, 'Charlie', 4200, 2024),
(4, 'David', 4600, 2023),
(4, 'David', 4700, 2024),
(5, 'Eva', 5200, 2023),
(5, 'Eva', 5400, 2024);


								-- PROBLEMS -> FIND PREVIOUS YEAR SALARY OF EMPLOYEE.
					-- USING LAG()
select *,
lag(salary) over (partition by EmployeeID order by year) as previous_year_salary 
from zomo.EmployeeSalaries;

								-- PROBLEMS -> FIND SALARY DIFFERENCE FOR PREVIOUS AND CURRENT YEAR.
						-- USING LAG()
select *,
lag(salary) over (partition by EmployeeID order by year) as previous_year_salary ,
salary - lag(salary) over (partition by EmployeeID order by year) as salary_differencef
from zomo.EmployeeSalaries;


	

