								-- ACID Properties
                                
/*
	ACID Properties 
		the foundation of database transactions. 
		Every reliable DBMS (like MySQL) follows these rules to keep data safe and consistent.
        
	ACID =
		A → Atomicity
		C → Consistency
		I → Isolation
		D → Durability

	
		1️⃣ Atomicity (All or Nothing)
					-> A transaction must complete fully or fail completely.

			If any step fails → ROLLBACK.
				Example (Bank Transfer)
						
                        START TRANSACTION;

						UPDATE accounts
						SET balance = balance - 2000
						WHERE id = 1;

						UPDATE accounts
						SET balance = balance + 2000
						WHERE id = 2;

						COMMIT;

			If the second update fails:
						ROLLBACK;
			Result:
					-> Ravi balance → unchanged
					-> Ajay balance → unchanged
			So partial changes are not allowed.
            
		2️⃣ Consistency
					-> Database must move from one valid state → another valid state.
						
						Rules (constraints) must always hold.
							Example constraint:
								balance >= 0
							Bad transaction:
								Ravi balance = -500
				  -> Database should reject or rollback to maintain consistency.
                  
                  
		3️⃣ Isolation
				-> Multiple transactions running simultaneously should not affect each other.
				Example:
					Transaction A:
						UPDATE accounts SET balance = 6000 WHERE id = 1;
					-> Transaction B reading at the same time should not see unstable data.

				This is controlled by Isolation Levels:

				Level
					READ UNCOMMITTED
					READ COMMITTED
					REPEATABLE READ
					SERIALIZABLE

				(MySQL default = REPEATABLE READ)
                
		4️⃣ Durability
				-> Once a transaction is committed, the data is permanently saved.

				Even if:
					-> Server crashes
					-> Power failure
					-> System restart
			   Data remains stored.
			MySQL ensures this using:
					Redo Logs
					Binary Logs
					Disk persistence

			Example:
					COMMIT;
			-> After commit → data cannot be lost.
            
            
Simple Banking Example: 

			Transaction: Transfer ₹2000

				Steps:
					1 Deduct from Ravi
					2 Add to Ajay
					3 Commit

		ACID ensures:

			Property				Guarantee
			Atomicity				Both updates succeed or none
			Consistency				Balance rules maintained
			Isolation				Other users can't see partial changes
			Durability				After commit data permanently stored
            
Why We Use ACID Properties?
			-> We use ACID to protect data integrity and reliability.

		Without ACID:
				❌ Partial transactions may happen
				❌ Data may become inconsistent
				❌ Multiple users may corrupt data
				❌ System crash may lose committed data

Example (Bank transfer):
				Ravi sends 2000 to Ajay

				If ACID is not followed:

				Ravi balance deducted
				Ajay balance not added

				Money is lost ❌.

	=> ACID prevents this problem.
*/