show databases;

create database car_brand;

use car_brand;

create table car_showroom (sno int ,moreBrand varcharacter(6) , year int , model int);

drop table car_showroom;

select * from car_showroom;

insert into car_showroom(sno , moreBrand , year , model) value (1 , 'Lambo' , 2022 , 2142);
insert into car_showroom(sno , moreBrand , year , model) value (2 , 'Bugati' , 2024 , 3234);
insert into car_showroom(sno , moreBrand , year , model) value (3 , 'ferari' , 2021 , 2131);


update car_showroom set moreBrand = 'Audi' , sno = 2 + 1 , model = 66666 , year = 2024 where sno = 3;

delete from car_showroom where sno = 3;

truncate table car_showroom;

drop table car_showroom;



