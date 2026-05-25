								-- DATE AND TIME

create database if not exists events;

use events;

create table if not exists events.program (
	program_id int auto_increment primary key,
    program_name varchar(20),
    program_date datetime,
    program_at timestamp default current_timestamp      -- timestamp is data-type and then default means default time.
														-- current_timestamp means current time to get to use it. 
);

insert into events.program (program_name , program_date)
values ('Team meeting', '2024-09-21 10:28:00'),
('Conference', '2024-09-23 09:30:00'),
('Online Program', '2024-09-24 10:00:00'),
('WorkShop', '2024-09-27 09:15:00');

select * from events.program;

-- some inbuilt functions like time, date ,..
select program_id, program_name, program_date, time(program_date) as program from events.program;

-- another functions like add more days on using by interval to achive 
select program_id, program_name, program_date + interval 19 day as date_plus_19 from events.program;

-- using format methods like customize the days or date or time like more.

select program_id, program_name, date_format(program_date, '%W, %M, %e %Y') as formatted_date from events.program;

-- format for time or minute or seconds or AM or PM
select program_id, program_name, date_format(program_date, '%h:%i %p') as formatted_time from events.program;

-- time conversion like america to india time value
select '2024-10-19 09:42:00' as america_time, convert_tz('2024-10-19 09:42:00','America/NewYork' , 'Asia/Chennai') as india;