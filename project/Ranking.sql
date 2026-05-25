												-- WF - 2) Ranking.


use zomo;

select * from zomo.sales;

-- this order are decs to all rows commonly but , one problem is table content have two types of store so separately
-- to print the rows are separately two parts using a "Partition by"
select TransactionID , store , salesAmount,
row_number() over(order by salesAmount desc) as rownum_descendingOrder
from sales;

-- using partition by 
select TransactionID , store , salesAmount,
row_number() over(partition by store order by salesAmount desc) as rownum_descendingOrder
from sales;


drop table if exists Employees;

create table if not exists Employees (
	EmployeeID int,
    name varchar(60),
    department varchar(70),
    HireDate date
);

insert into Employees (EmployeeID ,
    name ,
    department,
    HireDate )
values 
		(1 , 'Alice' , 'HR' , '2020-05-01'),
        (1 , 'Alice' , 'HR' , '2020-06-015'),
        (2 , 'Bob' , 'IT' , '2021-07-10'),
        (3 , 'Charile' , 'Finance' , '2020-09-30'),
        (3 , 'Charile' , 'Finance' , '2022-05-21');
        
select EmployeeID ,
    name ,
    department,
    HireDate,
    row_number() over(partition by EmployeeID order by HireDate asc) as rownum_ascending_order
    from zomo.Employees;
    
-- then question is only print the one one details like 1, charile , 2 ..  , 3.. not print 1 , .. , 1...
-- so using Common Table Expression like (with) -- using like subquries.
with EmployeeRank as (select EmployeeID ,name ,department,HireDate,
    row_number() over(partition by EmployeeID order by HireDate asc) as rownum_ascending_order
    from zomo.Employees
)
-- using common table expression like "with EmployeeRank"
-- select * from EmployeeRank where rownum_ascending_order = 1;

-- using straightly used to select method
select EmployeeID ,name ,department,HireDate from EmployeeRank where rownum_ascending_order <= 1;
