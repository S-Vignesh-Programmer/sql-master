create database if not exists DateFunction;
use DateFunction;
/*
  Date 
	Date is not a string
    SQL stores date in a special DATE / DATETIME format
  Typical format:
  YYYY-MM-DD

  Example:
  2024-01-15
*/

-- 1️⃣ CURRENT DATE & TIME
SELECT CURRENT_DATE; -- show in date only
SELECT CURRENT_TIMESTAMP; -- show date + time also

-- 2️⃣ EXTRACT PARTS FROM DATE
SELECT 
  YEAR('2024-06-18') AS year,
  MONTH('2024-06-18') AS month,
  DAY('2024-06-18') AS day;

-- 3️⃣ DATE DIFFERENCE
SELECT DATEDIFF('2024-12-31', '2024-01-01'); -- Finds difference in days

-- 4️⃣ ADD / SUBTRACT DATE
SELECT DATE_ADD('2024-01-01', INTERVAL 10 DAY);

SELECT DATE_SUB(CURRENT_DATE, INTERVAL 30 DAY);

-- INTERVAL is used to ADD or SUBTRACT time from a DATE / DATETIME.
SELECT CURRENT_DATE + INTERVAL 5 DAY;

-- 5️⃣ LAST DAY / FIRST DAY OF MONTH
SELECT LAST_DAY('2026-02-10');

SELECT DATE_SUB('2026-01-29', INTERVAL DAY('2026-01-29')-1 DAY);

-- 6️⃣ FORMAT DATE
SELECT DATE_FORMAT('2024-01-15', '%Y-%m-%d');

-- 7️⃣ CHECK WEEKDAY / WEEKEND
SELECT DAYNAME('2024-01-14');


-- Task
create table sub (
	user_id int,
    user_name varchar(30),
    start_date date
);
insert into sub (user_id, user_name, start_date) 
values
	(1, 'Rahul', '2025-12-30'),
    (2, 'Neha', '2026-01-05'),
    (3, 'Aman', '2026-01-10'),
    (4, 'Priya', '2026-01-15');
    
select *
from (
	select
		user_id,
		user_name,
		start_date,
		start_date + interval 30 day as expiry_date
	from
		sub
    ) t
    where expiry_date between curdate()
    and curdate() + interval 7 day;