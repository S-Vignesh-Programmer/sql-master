									-- UNION and UNION ALL

create database if not exists unionDB;

use unionDB;

CREATE TABLE IF NOT EXISTS unionDB.employees (
    employee_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name  VARCHAR(50),
    last_name   VARCHAR(50),
    position    VARCHAR(50),
    salary      DECIMAL(10,2)
);

CREATE TABLE IF NOT EXISTS unionDb.contractors (
    contractor_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name    VARCHAR(50),
    last_name     VARCHAR(50),
    position      VARCHAR(50),
    hourly_rate   DECIMAL(10,2)
);

insert into unionDB.employees (first_name , last_name , position , salary)
values
		('Alice' , 'Smith' , 'Developer' , 90000.00),
        ('Bob', 'Johnson', 'Developer', 75000.00),
		('Charlie', 'Lee', 'Manager', 90000.00);
        
insert into unionDB.contractors (first_name , last_name , position , hourly_rate)
values
		('Dave', 'Williams', 'Developer', 40.00),
		('Eve', 'Brown', 'Tester', 35.00),
		('Bob', 'Johnson', 'Developer', 45.00);
        
					-- UNION ALL
							-- > it means the two or more table should be merge and returns the output,
                            -- > but few condtions are must be the two table should be contains similar count column.
                            -- > like employee have 4 column content and contractor also have 4 column content it' work.
                            -- > and also accept compitable data type like similar data type it all conditions is satisfies it works well.
select * from unionDB.employees
union all
select * from unionDB.contractors;


											-- UNION
													-- > It means used to De-duplication 
                                                    -- > the same column use to similar content to easily remove duplicate.
                                                    -- > mainly use poistion content.


drop table if exists unionDb.contractorsONE;

CREATE TABLE IF NOT EXISTS unionDb.contractorsONE (
    contractor_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name    VARCHAR(50)
);

insert into unionDB.contractorsONE (first_name)
values
		('Dave'),
        ('Eve'),
        ('Bob');

select employee_id, first_name from unionDB.employees
union 
select contractor_id, first_name from unionDB.contractors
union
select contractor_id, first_name from unionDB.contractorsONE;
