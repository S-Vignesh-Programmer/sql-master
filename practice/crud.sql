create database if not exists EmployeeDB;

use EmployeeDB;

create table if not exists Employees (
	 emp_id int primary key,
     name varchar(50),
     department varchar(30),
     salary int,
     city varchar(50)
);

insert into Employees(emp_id, name, department, salary, city)
values 
		(101, 'Arjun', 'IT', 55000, 'Chennai'),
        (102, 'Sneha', 'HR', 45000, 'Mumbai'),
        (103, 'Rahul', 'Finance', 60000, 'Delhi'),
        (104, 'Priya', 'IT', 70000, 'Bangalore'),
        (105, 'Varun', 'Marketing', 40000, 'Pune');
        
/*
		Question 1: Employee Data Management (Basic Level)
        
Theory:
		A company wants to create a database table to store its employee details.
		You need to:
*/        
        
select * from Employees
where department = 'IT';

/*
	Question 2: High-Paid Employees in IT Department
    
Theory:
		The company’s HR manager wants to see employees from the IT department who earn more than ₹55,000, sorted by their salary (highest first).

You’ll need to use:
WHERE, AND, ORDER BY

*/

select * from Employees 
where department = 'IT' and salary > 55000
order by salary asc;



/*
			Question 3: Salary Update for a Promotion
	Theory:
		The HR department just promoted Arjun from the IT department.
		They want to increase his salary by ₹10,000.
		You need to update his record in the database.

You’ll use these commands:
UPDATE, SET, WHERE

*/

update Employees
set salary = salary + 10000
where department = 'IT' and name = 'Arjun';


/*
				Question 4: Remove an Employee Record
		Theory:
		The HR manager noticed that Varun from Marketing has left the company.
		They want to delete his record from the Employees table.

You’ll use the DELETE command with a WHERE condition so that only Varun’s record is removed.

*/

delete from Employees
where department = 'Marketing' and name = 'Varun';


/*
				Question 5: Clear Old Employee Records
	Theory:
			The HR team wants to remove all records from the Employees table to start fresh for a new financial year.
*/

truncate table Employees;

delete from Employees where ID = 101;
