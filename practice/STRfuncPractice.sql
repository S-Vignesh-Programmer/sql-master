					-- String Inbuilt Function Practice 
                    
create database if not exists stringFunction;

use stringFunction;

CREATE TABLE customers (
    id INT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100)
);

INSERT INTO customers VALUES
(1, '   aRJun   ', 'kuMar', 'arjun123@GMAIL.com'),
(2, 'meENa', '   REDDY', 'meena45@outlook.COM'),
(3, '  rAVI ', 'rAj', 'ravi2002@yahoo.com');


/*
	A company stores customer names and emails in inconsistent formats.
	Your task is to clean and standardize data for displaying in a report.
    
    Remove extra spaces from name fields
	Convert the name to Proper Case (first letter uppercase, rest lowercase)
	Extract the email domain (text after "@")
	Create a final formatted output:
	 "Full Name - Domain"
*/

SELECT 
	id,
    CONCAT(
		CONCAT(
			CONCAT(
				UPPER(SUBSTRING(TRIM(first_name), 1, 1)),
                LOWER(SUBSTRING(TRIM(first_name), 2))
            ),
            ' '
        ),
        CONCAT(
			CONCAT(
				UPPER(SUBSTRING(TRIM(last_name), 1, 1)),
                LOWER(SUBSTRING(TRIM(last_name), 2))
            ),
            CONCAT(
				'-',
                LOWER(SUBSTRING(email, LOCATE('@', email) + 1))
            )
        )
    ) AS formatted_result
FROM customers;

-- STR INBUILT FUNCTION PRACTICES

CREATE TABLE Str_1 (
    id INT,
    username VARCHAR(50),
    phone VARCHAR(20),
    address VARCHAR(100)
);

INSERT INTO Str_1 VALUES
(1, '  aRJuN_2001 ', '987-654-3210', '  baNgalore , INDIA '),
(2, ' MeENa_Reddy ', '912-456-7890', ' HYDERABAD,   india'),
(3, '  rAvI@dev  ', '999-111-2222', '  Chennai ,  INDIA  ');

		
/*
	Create a formatted output column named clean_profile with following rules:

		✔ Remove extra spaces from all fields
		✔ Convert username to proper readable format (first letter capital, rest lowercase except keep numbers and symbols same)
		✔ Remove hyphens from phone
		✔ Extract only city name from address (before comma), formatted like Proper Case
		✔ Output format must be:
        Username | Phone | City
*/

SELECT 
	id,
	CONCAT(
		UPPER(SUBSTRING(TRIM(username), 1, 1)),
		LOWER(SUBSTRING(TRIM(username), 2))
	) AS clean_profile
FROM Str_1;

-- 3: Format Customer Full Names

-- You have a table:

CREATE TABLE Str_2 (
	id INT,
	fullname VARCHAR(50)
);

INSERT INTO Str_2 VALUES
(1, '    joHN doe'),
(2, 'mary  SMITH '),
(3, 'ROBERT   brown'),
(4, '   aLIce   JoNES');
    
/*
	Write a query to:
			Remove extra spaces
			Extract first name and last name
			Convert both to Proper Case (First letter uppercase, rest lowercase)
			Combine them back as "FirstName LastName"
*/

SELECT 
	id,
		CONCAT(
			CONCAT(
				UPPER(LEFT(TRIM(fullname), 1)),
                LOWER(SUBSTRING(TRIM(fullname), 2, LOCATE(' ', TRIM(fullname)) - 1))
			),
			' ',
            CONCAT(
				UPPER(LEFT(SUBSTRING(TRIM(fullname), LOCATE(' ', TRIM(fullname)) + 1), 1)),
                LOWER(SUBSTRING(TRIM(fullname), LOCATE(' ', TRIM(fullname)) + 2))
            )
		) AS formatted_name
FROM Str_2;