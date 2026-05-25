													-- STRING INBULT FUNCTION - 3
                                                    
create database if not exists stringPractice;
use stringPractice;

CREATE TABLE customer_address (
    id INT,
    full_name VARCHAR(100),
    address_line VARCHAR(200),
    pin_code VARCHAR(50)
);

INSERT INTO customer_address (id, full_name, address_line, pin_code) VALUES
(1, '  john   miller ', '221B Baker street, CA', '98 765-432'),
(2, 'ALICE   WATSON', 'MG Road,   NY', '5600-12'),
(3, '   robert jr  ', 'Wall street,   TX', '45 67 89');

/*
		YOUR TASK
			Write an SQL query to produce the following cleaned output:
				OUTPUT COLUMNS REQUIRED:
					clean_name
						Format → John Miller, Alice Watson, Robert Jr
					clean_address								state_code
						Remove extra spaces							Extract the part after the last comma (ex: CA, NY, TX)
					    Make the state code UPPERCASE				Return in UPPERCASE
						Example: "MG Road, NY"
					clean_pin
						Remove spaces and hyphens (ex: "98765432")
*/

    SELECT
    id,

    -- Clean full name
    CONCAT(
        UPPER(LEFT(SUBSTRING_INDEX(TRIM(REGEXP_REPLACE(full_name, ' +', ' ')), ' ', 1), 1)),
        LOWER(SUBSTRING(SUBSTRING_INDEX(TRIM(REGEXP_REPLACE(full_name, ' +', ' ')), ' ', 1), 2)),
        ' ',
        UPPER(LEFT(SUBSTRING_INDEX(TRIM(REGEXP_REPLACE(full_name, ' +', ' ')), ' ', -1), 1)),
        LOWER(SUBSTRING(SUBSTRING_INDEX(TRIM(REGEXP_REPLACE(full_name, ' +', ' ')), ' ', -1), 2))
    ) AS clean_name,

    -- Clean address (remove extra internal spaces)
    TRIM(REGEXP_REPLACE(address_line, ' +', ' ')) AS clean_address,

    -- Extract state code
    UPPER(TRIM(SUBSTRING_INDEX(address_line, ',', -1))) AS state_code,

    -- Clean pin code
    REPLACE(REPLACE(TRIM(pin_code), '-', ''), ' ', '') AS clean_pin

FROM customer_address;

        
CREATE TABLE user_directory (
    id INT,
    raw_name VARCHAR(150),
    raw_email VARCHAR(150),
    raw_address VARCHAR(200),
    phone VARCHAR(50)
);
INSERT INTO user_directory (id, raw_name, raw_email, raw_address, phone) VALUES
(1, '  mr.   john    doe ', 'John.Doe@@example.COM  ', '  #221B   Baker Street , London ', '987-654-3210'),
(2, 'MRS alice    WATSON', '  alice_watson@example..com ', 'MG road ,   bangalore ', '98 76-54 32'),
(3, '   Dr.  robert Jr', 'robert.jr@   gmail.com', 'Wall Street,, New   York', ' 123 456 7890 ');

WITH cleaned AS (
    SELECT 
        TRIM(
            REPLACE(
                REPLACE(
                    REPLACE(
                        REPLACE(
                            REPLACE(LOWER(raw_name),'mr. ',''),
                        'mrs. ',''),
                    'ms. ',''),
                'dr. ',''),
            '.', '') -- remove extra dot
        ) AS name_clean_raw
    FROM user_directory
),
clean_spaces AS (
    SELECT 
        REGEXP_REPLACE(name_clean_raw,' +',' ') AS name_clean -- remove multiple spaces
    FROM cleaned
)
SELECT 
    CONCAT(
        UPPER(LEFT(name_clean,1)),
        LOWER(SUBSTRING(name_clean,2))
    ) AS clean_name
FROM clean_spaces;


CREATE TABLE phone_book (
    raw_phone VARCHAR(50)
);
INSERT INTO phone_book (raw_phone) VALUES
(' 98765-43210 '),
('98 765 43210'),
('12345'),
('9876543210'),
('98-76-54-32-10');



SELECT 
    REPLACE(REPLACE(TRIM(raw_phone), '-', ''), ' ', '') AS cleaned_phone,
    CASE 
        WHEN LENGTH(REPLACE(REPLACE(TRIM(raw_phone), '-', ''), ' ', '')) = 10 
        THEN 'VALID'
        ELSE 'INVALID'
    END AS status
FROM phone_book;



