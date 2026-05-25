								-- SUBQUERY PRACTICE - 2

use subqueryPra;

/*
	A company stores employee performance data in a single table.
	Management wants to analyze high-performing departments based on salary distribution and hiring trends.

They need a report that:	
				filters departments based on salary conditions
				handles missing data correctly
				categorizes employees into salary bands
				uses aggregation and filtering on aggregated results
				compares department-level metrics with company-level metrics

		This report will be used in annual compensation planning.
*/

CREATE TABLE employee_records (
    emp_id INT,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary INT,
    incentive INT,
    hire_date DATE
);
INSERT INTO employee_records (emp_id, emp_name, department, salary, incentive, hire_date) VALUES
(1, 'Rahul',  'IT',        55000, 5000,  '2020-01-15'),
(2, 'Anjali', 'HR',        42000, NULL,  '2019-03-10'),
(3, 'Kiran',  'IT',        75000, 8000,  '2018-07-22'),
(4, 'Sneha',  'Finance',   62000, NULL,  '2021-06-01'),
(5, 'Aman',   'HR',        48000, 3000,  '2020-11-18'),
(6, 'Pooja',  'IT',        35000, NULL,  '2022-02-12'),
(7, 'Ramesh', 'Finance',   90000, 10000, '2017-09-05'),
(8, 'Neha',   'Finance',   58000, NULL,  '2021-12-20'),
(9, 'Arjun',  'IT',        65000, 6000,  '2019-05-30'),
(10,'Meena',  'HR',        39000, NULL,  '2023-01-10');


SELECT
    department,
    COUNT(*) AS total_employees,
    ROUND(AVG(salary)) AS dept_avg_salary,
    SUM(salary + COALESCE(incentive, 0)) AS total_compensation,
    SUM(
        CASE
            WHEN salary >= 60000 THEN 1
            ELSE 0
        END
    ) AS high_salary_employees
FROM employee_records
WHERE
    salary >
    (
        SELECT AVG(salary)
        FROM employee_records
    )
GROUP BY department
HAVING
    AVG(salary) >
    (
        SELECT AVG(salary)
        FROM employee_records
    )
ORDER BY dept_avg_salary DESC;

select 
	department,
    COUNT(*) as total_emp,
    ROUND(AVG(salary)) as dept_avg_salary,
    SUM(salary + COALESCE(incentive, 0)) as total_compensation,
    SUM(
		case 
			when salary > 65000 then 1
            else 0
		end
    ) as high_salary_emp
from
	employee_records
    where salary > (select AVG(salary) from employee_records)
    group by department
    having 
		AVG(salary) > (select AVG(salary) from employee_records)
	order by dept_avg_salary desc;
    
