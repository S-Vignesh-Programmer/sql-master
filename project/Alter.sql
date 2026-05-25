							# ALTER COLUMN AND ALTER TABLE
 create table Employees (
	EmployeeID int primary key,   #the primary key means start at a table 
    first_name varchar(50),
    last_name varchar(20)
 );
 
 select * from Employees;
 
 /* it is a new keyword "desc" -> describe the table of the content */
 desc Employees; 
 
 /* then, add the content of the table to use 'ALTER' keyword = 'ADD' to use add the table content */
 alter table Employees add place_of_brith varchar(60);
 
  desc Employees; 
  
  /* then alter method are used to remove the particular column of the table use 'drop'  and row are not used*/
  alter table Employees drop column brith_of_place;
  
    desc Employees; 

/* the alter keyword usecases are more so you will use highly */
# step 1 -> to change table name after create of table
# step 2 -> to set also primary key and function key to use constraints to achevie
# step 3 -> to add or remove the particular column of the table content

alter table Employees rename to EMP_ID;

#you run the code on older name to show error only run a rename of the table
 desc Employees; 

# print the output
  desc EMP_ID; 
  
  # it works on no create any primary key
  alter table EMP_ID add primary key (first_name);