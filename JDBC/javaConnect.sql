create database if not exists jdbc;

use jdbc;

create table if not exists jdbc.product(
	id int primary key,
    product_name varchar(30),
    price decimal(10, 2)
);

describe jdbc.product;

select * from jdbc.product;

insert into jdbc.product(id , product_name, price)
values
	   (1, 'MacBook Pro M3', 322000.00),
       (2, 'MacBook Pro M3 Max', 989999.00),
       (3, 'MacBook Air M3' , 121000.00);
       
select * from product where id = 3;

alter table product add model varchar(30);

update product set model = '19AA099';

show tables;

describe course;

select * from course;