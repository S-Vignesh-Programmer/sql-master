												-- NTH_VALUE
use zomo;

drop table if exists zomo.EmployeeSalary;

create table if not exists zomo.EmployeeSalary (
	EmployeeID int ,
    EmployeeName varchar(20),
    Department varchar(40),
    Salary decimal(10 , 2),
    SalaryDate date
);

insert into zomo.EmployeeSalary  (EmployeeID ,EmployeeName ,Department, Salary, SalaryDate)
values
		(1 , 'Alice' , 'HR' , 5000.00 , '2024-09-06'),
        (2 , 'Grade' , 'HR' , 5500.00 , '2024-09-08'),
        (3 , 'David' , 'HR' , 6000.00 , '2024-09-15'),
        (4 , 'Fank' , 'Engineer' , 7000.00 , '2024-10-02'),
        (5 , 'Bob' , 'Engineer' , 7500.00 , '2024-10-04'),
        (6 , 'Eva Green' , 'Engineer' , 8000.00 , '2024-10-15'),
        (7 , 'Hank' , 'Engineer' , 8500.00 , '2024-10-19'),
        (8 , 'Charile' , 'Engineer' , 9000.00 , '2024-10-26');
        
        
select * from zomo.EmployeeSalary order by Salary;

									-- PROBLEM TO FIND THRID LARGEST EMPLOYEE SALARY
                                    -- it also contains issue as same as Last_value like use rows and column
select * ,
nth_value (salary , 3) over (partition by Department order by Salary desc
		rows between unbounded preceding and unbounded following) as nth
from zomo.EmployeeSalary;

	