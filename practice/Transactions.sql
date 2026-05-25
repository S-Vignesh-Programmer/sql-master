									-- TRANSACTION
                                    
/*
		1️⃣ What is a Transaction?

					-> A Transaction is a group of SQL operations executed as one unit of work.
			Simple meaning:
					-> Multiple queries run together.
					   Either all succeed or all fail.
                       
		2️⃣ Example (Bank Transfer)

					-> Suppose Ravi transfers ₹1000 to Arun.
                    
				Two queries happen.

					UPDATE accounts
					SET balance = balance - 1000
					WHERE name = 'Ravi';
                    
					UPDATE accounts
					SET balance = balance + 1000
					WHERE name = 'Arun';

				Both must succeed.
						-> If one fails → money is lost.
							So we use Transaction.
                            
				Transaction Example in MySQL
						
                        START TRANSACTION;

						UPDATE accounts
						SET balance = balance - 1000
						WHERE name = 'Ravi';

						UPDATE accounts
						SET balance = balance + 1000
						WHERE name = 'Arun';

						COMMIT;
                        
		4️⃣ Important Transaction Commands
				1. START TRANSACTION
						-> Begins the transaction.
								START TRANSACTION;
				2. COMMIT
						-> Saves changes permanently.
								COMMIT;
				3. ROLLBACK
						-> Undo changes if error happens.
								ROLLBACK;	
                                
		5️⃣ Example With Error
				START TRANSACTION;

				UPDATE accounts
				SET balance = balance - 1000
				WHERE name = 'Ravi';

					-- Suppose error occurs
							ROLLBACK;
					Result:
					✔ Ravi’s balance returns back.
                    
		6️⃣ Why We Use Transactions
				Transactions ensure:
						1. Data consistency
						2. Data integrity
						3. No partial updates
						4. Safe database operations
                
		7️⃣ When to Use Transactions
				Use transactions when:
						1️⃣ Multiple queries depend on each other
						2️⃣ Data must remain consistent
						3️⃣ Failure must undo changes
                        
		1️⃣ What is SAVEPOINT?
				A SAVEPOINT is a point inside a transaction that allows you to rollback to 
                a specific step instead of rolling back the entire transaction.

			-> It creates a checkpoint inside a transaction.
            
			Why We Use SAVEPOINT

				Without SAVEPOINT:
						ROLLBACK;
				-> This cancels all queries in the transaction.
				-> But sometimes we want to cancel only some operations.
					So we use SAVEPOINT.
                    
			When to Use SAVEPOINT
					-> Use SAVEPOINT when:
					-> Large transactions
					-> Multiple steps
					-> Partial rollback needed
					-> Complex operations
                    
			Basic Syntax
				Create savepoint:
						SAVEPOINT savepoint_name;
				Rollback to savepoint:
						ROLLBACK TO savepoint_name;
				Commit transaction:
						COMMIT;
                   
                   
			Full Query Example
					START TRANSACTION;

					UPDATE accounts
					SET balance = balance - 1000
					WHERE name = 'Ravi';

					SAVEPOINT step1;

					UPDATE accounts
					SET balance = balance + 1000
					WHERE name = 'Arun';

					ROLLBACK TO step1;

					COMMIT;
*/


create database if not exists trans;
use trans;

CREATE TABLE accounts (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    balance INT
);
INSERT INTO accounts (id, name, balance) VALUES
(1, 'Ravi', 5000),
(2, 'Ajay', 3000);
SELECT * FROM accounts;

/*
	Your Task (Transaction Question)
			Ravi transfers 2000 to Ajay.
		
        Write a transaction using:
				START TRANSACTION
				UPDATE
				SAVEPOINT
				ROLLBACK TO SAVEPOINT
				COMMIT
                
		Flow:
			1️⃣ Start transaction
			2️⃣ Deduct 2000 from Ravi
			3️⃣ Create SAVEPOINT
			4️⃣ Add 2000 to Ajay
			5️⃣ Check Ajay balance
			6️⃣ If balance > 10000 → rollback to savepoint
			7️⃣ Otherwise commit
*/

-- Used To Transaction and Mainly Condition and Mainly Procedure Means Act as Function

DELIMITER //

CREATE PROCEDURE transfer_money() 
BEGIN

DECLARE ajay_balance INT;

START TRANSACTION;

UPDATE accounts 
SET balance = balance - 2000
where id = 1;

SAVEPOINT payment_done;

UPDATE accounts
SET balance = balance + 2000
where id = 2;

select balance into ajay_balance
from accounts
where id = 2;

IF ajay_balance > 10000 THEN
	ROLLBACK TO payment_done;
ELSE 
	COMMIT;
END IF;

END //

DELIMITER ;

CALL transfer_money();


DROP PROCEDURE IF EXISTS transfer_money;
SHOW CREATE PROCEDURE transfer_money;


/*
		Transaction Isolation Levels
				Transaction Isolation Levels in MySQL

			-> There are 4 levels defined by SQL standard.

						Level			Dirty Read		Non-Repeatable Read		Phantom Read
					READ UNCOMMITTED	✅ Possible			✅ Possible			✅ Possible
					READ COMMITTED		❌ Not allowed		✅ Possible			✅ Possible
					REPEATABLE READ		❌ Not allowed		❌ Not allowed		✅ Possible
					SERIALIZABLE		❌ Not allowed		❌ Not allowed		❌ Not allowed

			-> MySQL default level = REPEATABLE READ.

*/