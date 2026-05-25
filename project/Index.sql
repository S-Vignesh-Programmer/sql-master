									-- INDEX and EXPLAIN
							-- > it means optimze the query performance
use unionDB;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name  VARCHAR(50) NOT NULL,
    last_name   VARCHAR(50) NOT NULL,
    email       VARCHAR(100) NOT NULL,
    city        VARCHAR(100) NOT NULL
);

-- create index on the given table -> I give Index at email -> but it allocate based on given condition.
create index index_email on customers (email);  

INSERT INTO customers (first_name, last_name, email, city)
VALUES
('John', 'Doe', 'john@example.com', 'New York'),
('Jane', 'Smith', 'jane.smith@example.com', 'Los Angeles'),
('Michael', 'Brown', 'michael.brown@example.com', 'Chicago'),
('Emily', 'Johnson', 'emily.johnson@example.com', 'Houston'),
('Robert', 'Green', 'robert.green@example.com', 'Phoenix');

           -- INDEX
select * from customers where email='john@example.com';

							-- EXPLAIN
                              -- > it check the table content of index key still contains or not 
explain
select * from
customers
where email = 'john@example.com';

							-- EXPLAIN ANALYZE
								-- >  it returns querry cost and scanning time
                                -- >  it mainly check for performance of querry by taking time.
                                -- >  it will be used real time to compare one and another querry.
                                -- >  it's proof 
explain analyze
select * 
from customers
where email = 'john@example.com';

								-- EXPLAIN FORMAT JSON

explain format=json
select * from
customers
where email = 'john@example.com';