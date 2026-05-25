										-- NORMALIZATION
                                        
/*
	Normalization:
			Normalization is a concept in Database Management Systems used to organize data in tables 
            to reduce redundancy (duplicate data) and improve data integrity.
            
	Why We Use Normalization
			Main goals:
				-> Remove duplicate data
				-> Avoid data inconsistency
				-> Improve database structure
				-> Save storage
				-> Make updates easier
		
        1. What is First Normal Form (1NF)?
					-> A table is in First Normal Form (1NF) if every column contains atomic (single) values 
						and there are no repeating groups.
                        
			Why 1NF is Important for Queries

						If table is not 1NF:
								1. Searching becomes difficult
								2. Filtering becomes difficult
								3. JOIN becomes messy
								4. Index cannot work properly
							-> So normalization makes query writing easier and faster.
                            
			Real World Example

						Bad table:
									student_id	student_name	subjects
										1		   Arun			SQL, Python
							-> Not 1NF.

						Convert to 1NF:
									student_id	student_name	subject
										1			Arun		SQL
										1			Arun		Python
							-> Now queries work better.

						Example:
							 Find students learning SQL.
								SELECT student_name
								FROM students
								WHERE subject = 'SQL';
                                
		What is Second Normal Form (2NF)?
			Definition
				-> A table is in Second Normal Form (2NF) if:
					-> It is already in First Normal Form (1NF)
					-> It has no Partial Dependency

			What is Partial Dependency?
				Partial dependency means:
						-> A column depends on only part of a composite primary key, not the whole key.

							Example Composite Key
							(order_id, product_id)

			This means:
					order_id + product_id together form primary key
                    
				Identify the Problem
					Look at dependencies:
							product_name depends on
								product_id
					Not on full key.

					customer_name depends on
							order_id
					Not on full key.
                    
		What is Third Normal Form (3NF)?

				A table is in 3NF if:
						1️⃣ It is already in Second Normal Form (2NF)
						2️⃣ There is no Transitive Dependency
                        
				What is Transitive Dependency?
						Transitive dependency means:
								-> A column depends on another non-key column, not directly on the primary key.
						Structure:
								Primary Key → Column A → Column B
						So:
								Column B indirectly depends on Primary Key
						-> This is called Transitive Dependency.
                        
                        Simple Way to Detect 3NF

							Ask this question:

								👉 Does any non-key column depend on another non-key column?

							If YES → ❌ Not 3NF
							If NO → ✅ 3NF
                        
		What is BCNF?
			Definition
					A table is in BCNF if for every dependency
					A → B,
					A must be a candidate key.
                    
		Convert to BCNF
			Split the table
			Table 1 — Instructor_Course
				instructor	course
				John	SQL
				Mike	Python
			Table 2 — Student_Instructor
				student	instructor
				Arun	John
				Ravi	Mike
				Kiran	John
                
		Simple Way to Detect BCNF

				Ask:
				👉 Is the determinant a candidate key?

					If YES → BCNF
					If NO → Not BCNF
                    
		1NF → Atomic values
		2NF → Full primary key dependency
		3NF → No column depends on another column or No transitive dependency
		BCNF → Determinant must be key
        
        
        What is 4NF?

				4NF removes multi-valued dependencies so that one table does not contain multiple independent multi-value facts.
                
			Why Use 4NF
					-> Remove multi-valued dependency
					-> Reduce duplicate combinations
					-> Improve data integrity

		What is 5NF?

			5NF removes join dependency and ensures tables can be joined without data redundancy.
        
			Why Use 5NF

				-> Remove join dependency
				-> Ensure lossless decomposition
				-> Avoid complex redundancy
*/