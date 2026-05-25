									-- STRING INBUILT FUNCTION PRACTICE - 2
use stringFunction;

CREATE TABLE usersSTR1 (
    id INT,
    full_name VARCHAR(50),
    phone VARCHAR(20),
    city VARCHAR(50)
);

INSERT INTO usersSTR1 VALUES
(1, '   rAjEsH   KuMaR   ', '987-654-3210', '   bAngAlore  '),
(2, '  sUnNy   sHaRmA', '912-456-7890', '  HYDERABAD'),
(3, ' PrIYa   SinGH   ', '999-111-2222', '  chennai   ');

/*
	Your Task (No hints)
				Write a SQL query that returns:
					| id | clean_name | clean_phone | clean_city |
								Rules:
									✔ clean_name                                            ✔ clean_phone
										Remove extra spaces											Remove all hyphens using REPLACE()
										Convert first & last name to Proper Case						Example:
										First letter uppercase												987-654-3210 → 9876543210
										Remaining letters lowercase														
												
									✔ clean_city
										Remove extra spaces (TRIM)
										Convert entire city name to Proper Case
											Example:
												bAngAlore → Bangalore 
*/
SELECT
    id,
    CONCAT(
        UPPER(LEFT(TRIM(full_name), 1)),
        LOWER(SUBSTRING(TRIM(full_name), 2, LOCATE(' ', TRIM(full_name)) - 1)),
        ' ',
        UPPER(LEFT(SUBSTRING(TRIM(full_name), LOCATE(' ', TRIM(full_name)) + 1), 1)),
        LOWER(SUBSTRING(SUBSTRING(TRIM(full_name), LOCATE(' ', TRIM(full_name)) + 2), 2))
    ) AS clean_name,
    
    REPLACE(phone, '-', '') AS clean_phone,

    CONCAT(
        UPPER(LEFT(TRIM(city), 1)),
        LOWER(SUBSTRING(TRIM(city), 2))
    ) AS clean_city
FROM usersSTR1;




CREATE TABLE employee_contact1 (
    id INT,
    emp_name VARCHAR(50),
    phone VARCHAR(20),
    city VARCHAR(30),
    email VARCHAR(50)
);

INSERT INTO employee_contact1 VALUES
(1, '  aLiCe   JoHnSon  ', '987-654-3210', '  neW York ', 'ALICE.J@Example.COM'),
(2, '  roBert   SMith', '123 456 7890', 'los ANgeles', 'ROB.SMITH@Mail.com'),
(3, ' john   ', '98-76-54-32', '  CHICAGO', 'john.doe@Gmail.COM');

/*
	1️⃣ Cleaned Employee Name
			Convert to Proper Case
				Example: " aLiCe JoHnSon " → "Alice Johnson"
			Extra spaces should be removed
			First letter uppercase, remaining lowercase (for both first + last name)

	2️⃣ Clean Phone								3️⃣ Clean City
			Remove spaces and dashes					Convert to Proper Case
			(987-654-3210 → 9876543210)					(neW York → New York)
			(123 456 7890 → 1234567890)
			
	4️⃣ Extract Email Domain (lowercase)
			Example: "ALICE.J@Example.COM" → "example.com"
*/

Select
	id,
    CONCAT(
		UPPER(LEFT(TRIM(emp_name), 1)),
        LOWER(SUBSTRING(TRIM(emp_name), 2, LOCATE(' ', TRIM(emp_name)) -1)),
        ' ',
        UPPER(LEFT(SUBSTRING(TRIM(emp_name), LOCATE(' ', TRIM(emp_name)) +1), 1)),
        LOWER(SUBSTRING(SUBSTRING(TRIM(emp_name), LOCATE(' ', TRIM(emp_name)) +1),2))
    ) AS clean_name,
    REPLACE(phone, '-', '') AS clean_phone,
    CONCAT(
		UPPER(LEFT(TRIM(city), 1)),
        LOWER(SUBSTRING(TRIM(city), 2))
    ) AS clean_city,
    LOWER(SUBSTRING(email, LOCATE('@', email) + 1)) AS domain_name
from employee_contact1;

SELECT
    id,

    -- Clean name using simple logic
    CONCAT(
        UPPER(LEFT(SUBSTRING_INDEX(TRIM(REGEXP_REPLACE(emp_name, ' +', ' ')), ' ', 1), 1)),
        LOWER(SUBSTRING(SUBSTRING_INDEX(TRIM(REGEXP_REPLACE(emp_name, ' +', ' ')), ' ', 1), 2)),
        ' ',
        UPPER(LEFT(SUBSTRING_INDEX(TRIM(REGEXP_REPLACE(emp_name, ' +', ' ')), ' ', -1), 1)),
        LOWER(SUBSTRING(SUBSTRING_INDEX(TRIM(REGEXP_REPLACE(emp_name, ' +', ' ')), ' ', -1), 2))
    ) AS clean_name,

    REPLACE(REPLACE(phone, '-', ''), ' ', '') AS clean_phone,

    CONCAT(
        UPPER(LEFT(TRIM(city), 1)),
        LOWER(SUBSTRING(TRIM(city), 2))
    ) AS clean_city,

    LOWER(SUBSTRING(email, LOCATE('@', email) + 1)) AS domain_name

FROM employee_contact1;


		
		