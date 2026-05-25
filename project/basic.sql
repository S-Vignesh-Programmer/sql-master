show databases;
use mobile_phone;
select * from mobile_phone;

/* 'create' keyword are use to create a database */
create database mobile_phone;

/* insert a value keyword just "int" and string to keyword are "varchar"*/
insert into mobile_phone(sno , brand_name) values (1 , 'APPLE');
insert into mobile_phone(sno , brand_name) values (2 , 'VIVO');
insert into mobile_phone(sno , brand_name) values (3 , 'REDMI');
/*one bug the int value to use => 1 or '1' and name => 'APPLE' or "APPLE" to print without any error*/

/* update method are very easy -> then 'set' keyword are used to update a new name and 'where' keyword using a condition which place replace */
update mobile_phone set brand_name = 'SAMSUNG' , sno = 4 where sno = 2 + 1; 
/* then simply add (,) to change another column And mainly the condition do some magic ->' 2 + 1 '*/

/*using delete method for easily 'from' keyword are used to delete to achieve 'where' keyword using */
delete from mobile_phone where brand_name = 'SAMSUNG';

delete from mobile_phone where sno = 9 / 3;
/*the sno => give any condition to easily removed it*/

/* 'truncate' are purely remove the all content of the table without any condition like 'where' keyword*/
truncate table mobile_phone;

/*the 'select * from tableName ' keyword are show the table on output*/
select * from mobile_phone;

/* in these 'drop' keyword are delete the entire table => very dangerous keyword*/
drop table mobile_phone;
/* After 'drop' the table run like 'select' a table it definitely shows the error*/