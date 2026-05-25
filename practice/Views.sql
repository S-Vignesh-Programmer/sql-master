								-- VIEWS
                                
/*
	What is a VIEW?
			A VIEW is a virtual table created from a SQL query.
		Important:
			-> View does NOT store data.
			-> It only stores the query.
		When you query a view, the database runs the underlying query.
        
        Example
			Table: users
				user_id		name	status
				  1		    Ravi    ACTIVE
				  2			Meena	INACTIVE
				  3			Arjun	ACTIVE

			Create view:

					CREATE VIEW active_users AS
					SELECT *
					FROM users
					WHERE status = 'ACTIVE';

				-> Now active_users behaves like a table.
                
		Query the View
				SELECT * FROM active_users;

			Result:

					user_id		name	status
						1		Ravi	ACTIVE
						3		Arjun	ACTIVE

			-> The database runs the stored query automatically.
            
		Why Views Are Used

				-> Views are mainly used for three purposes.

		1) Security
				You can hide sensitive columns.
			Example table:
				emp_id		name	 salary

			Create view:

				CREATE VIEW employee_public AS
				SELECT emp_id, name
				FROM employees;

			Users querying the view cannot see salary.

					SELECT * FROM employee_public;

                -> So salary stays hidden.
                
		-> Use Views for Security 

				When you want to hide sensitive columns.

				Example table:
						emp_id	  name	  salary	password
					-> Normal users should not see salary or password.

					Create view:

						CREATE VIEW employee_public AS
						SELECT emp_id, name
						FROM employees;

					Now users run:

						SELECT * FROM employee_public;-- 

					-> They cannot see salary or password.
						✔ Used in HR systems, banking systems

			2️⃣ Use Views for Complex Queries 📊

					Suppose this query is used every day:

						SELECT c.customer_name, SUM(o.amount) AS total_sales
						FROM customers c
						JOIN orders o
						ON c.customer_id = o.customer_id
						GROUP BY c.customer_name;

					Instead of writing it again and again, create a view:

						CREATE VIEW customer_sales AS
						SELECT c.customer_name, SUM(o.amount) AS total_sales
						FROM customers c
						JOIN orders o
						ON c.customer_id = o.customer_id
						GROUP BY c.customer_name;

					Now just run:
						SELECT * FROM customer_sales;
					✔ Used in reports and dashboards
*/


/*
		1. What is USER() in SQL?

				-> USER() returns the current login user name connected to the database.
			Syntax:
				SELECT USER();

			Output example:
				root@localhost

			This means:
					username = root
					host = localhost
			2️⃣ Example
					Run:
						SELECT USER();
					Result:
						USER()
						root@localhost

				-> This shows who logged into the database.
                
			3️⃣ Why USER() is Used

				->	It is mainly used for:
					1️⃣ Checking current login user

					Example:

						SELECT USER();

					-> Useful for database administrators.

					2️⃣ Auditing / logging

						Applications may store which user executed a query.

						Example:

							INSERT INTO audit_log (user_name, action)
							VALUES (USER(), 'DELETE');

						-> So the system knows who performed the action.
                        
                        
	 ️  2. What is CURRENT_USER()?

				CURRENT_USER() returns the user account used by the database to check permissions.

				Syntax:
					SELECT CURRENT_USER();

				Example output:
					admin@localhost
            
            Simple Meaning
					Function						Meaning
						USER()					Who logged into the database
						CURRENT_USER()			Which user account the database is using for permission checking

				-> Most of the time both return the same value, but sometimes they can be different.
                    
			Why CURRENT_USER() is Important

					-> It is mainly used for:

				1️⃣ Permission checking

						-> Database decides:
							Can this user SELECT?
							Can this user INSERT?
							Can this user DELETE?

						-> Based on CURRENT_USER().

				2️⃣ Stored Procedures / Triggers

						-> Inside procedures, permission checks often use:
							CURRENT_USER()

						Example:
							SELECT CURRENT_USER();

						-> Used for security verification.
                        
		3. What is SESSION_USER()?

				-> SESSION_USER() returns the user who started the current database session.
				-> A session means the connection between your application/client and the database.

			Syntax:
					SELECT SESSION_USER();

				Example output:

					admin@localhost
			Meaning:
				-> User "admin" started this database session
			2️⃣ Simple Example

					Run this query:
						SELECT SESSION_USER();

					Output:
						SESSION_USER()
						root@localhost

				-> This means the root user opened the current session.

			3️⃣ Example with Other User Functions
					SELECT USER(), CURRENT_USER(), SESSION_USER();

				Example result:
					USER()				CURRENT_USER()		SESSION_USER()
					app_user@localhost	admin@localhost		app_user@localhost

				Meaning:

						USER()          → login user
						SESSION_USER()  → session starter
						CURRENT_USER()  → permission user
			4️⃣ Where SESSION_USER() is Used
				1️⃣ Audit logs
					-> Applications may record which session performed actions.

				Example:
						INSERT INTO audit_log(user_name, action)
						VALUES (SESSION_USER(), 'DELETE');

					-> So system knows who did the operation.

				2️⃣ Security tracking
					-> Database administrators may check:
							SELECT SESSION_USER();
					-> To know which user started the session.
                    
			
            What is a Trigger?

				-> A Trigger is a special stored procedure that runs automatically when a database event occurs.

			Events:

					INSERT
					UPDATE
					DELETE
			 So:
				-> Trigger = automatic action when table changes
*/