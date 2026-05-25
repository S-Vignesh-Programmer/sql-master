								-- CONVERSION FUNCTION
                                
/*
	They are used to convert one data type into another data type.

			Example:
				String → Number
				Number → String
				Date → String
				String → Date
                
			1️⃣ CAST() Function
				-> Used to convert a value from one data type to another.
					Syntax
							CAST(expression AS datatype)
					Example
							SELECT CAST('123' AS UNSIGNED);
					Result:
							123
					Another example:
							SELECT CAST(25.75 AS SIGNED);
					Result:
							25
			
            2️⃣ CONVERT() Function
				-> Also used for data type conversion.
					Syntax
							CONVERT(expression, datatype)
					Example:
							SELECT CONVERT('2025-03-09', DATE);
					Result:
							2025-03-09
                            
			3️⃣ BINARY Conversion
				-> Used for case-sensitive comparison.
				    Example:
							SELECT BINARY 'hello' = 'HELLO';
					Result:
							0 (false)
				-> Because comparison becomes case-sensitive.

			4️⃣ DATE_FORMAT() (Date → String)
					Example:
							SELECT DATE_FORMAT(NOW(), '%d-%m-%Y');
					Result:
							09-03-2026
                            
			5️⃣ STR_TO_DATE() (String → Date)
					Example:
							SELECT STR_TO_DATE('09-03-2026','%d-%m-%Y');
					Result:
							2026-03-09
*/



/*
		1️⃣ SQL Injection
					
                    What is SQL Injection?
							=> SQL Injection is a security attack where a user inserts malicious SQL code into a query.
						
                        This can allow attackers to:
								-> Read sensitive data
								-> Modify data
								-> Delete tables
								-> Bypass login systems

					Example (Vulnerable Query)

						Application query:

								SELECT * FROM users 
								WHERE username = 'admin' 
								AND password = '1234';

						Attacker input:

								username: admin
								password: ' OR '1'='1

						Query becomes:

								SELECT * FROM users 
								WHERE username = 'admin'
								AND password = '' OR '1'='1';

						Result:

								'1'='1' → TRUE
								Login bypassed ❌
                                
					How to Prevent SQL Injection
							-> SQL Injection happens when user input is directly added to SQL query.
                            
					1️⃣ Prepared Statements (Best Method)

								-> Prepared statements separate SQL logic and user input.

									Example:
										SELECT * FROM users 
										WHERE username = ? AND password = ?;

									=> ? → placeholder for user input.
									=> Database treats input as data only, not SQL code.
									=> So injection cannot execute.
				    
                    2️⃣ Parameterized Queries (Programming Languages)

								Example in Java (JDBC):
									PreparedStatement stmt = conn.prepareStatement(
									"SELECT * FROM users WHERE username=? AND password=?");

									stmt.setString(1, username);
									stmt.setString(2, password);

								=> This prevents SQL Injection.
                                
					3️⃣ Input Validation

								-> Always validate user input.

									Example:
										username → only letters
										age → only numbers

								-> Reject suspicious inputs.

					4️⃣ Use Stored Procedures

								-> Stored procedures reduce direct query building.
									
                                    Example:
											CREATE PROCEDURE getUser(IN uname VARCHAR(50))
											SELECT * FROM users WHERE username = uname;

					5️⃣ Least Privilege Principle
								
                                -> Database users should have minimal permissions.
									
                                    Example:
										Web app user → SELECT, INSERT only
										No DROP or DELETE permissions
								-> Even if injection happens → damage is limited.
*/