												# MINIMAL KEY

/*
			create table enrollment(
				student_id int not null,
				course_id int not null,
                enrollment_date date,
                course_name  varchar(100)
            );

				-> The composite primary key is defined as (student_id , course_id).
                -> This key is minimal because neither student_id nor course_id alone
                -- can uniquely identify a row. Removing either column would lose the uniqueness. 
                
		CONSTRIANTS ak_enrollment primary key (student_id , course_id)
        -- The primary key are give one or more than one key to get unique or avoid duplicates. 
        
        -> The minimal are won a duplicate elements are enter the table it called minimal , and not minimal are avoid duplicate 
*/

								# SURROGATE KEY AND NATURAL KEY
                                
			/*
					-> Surrogate key - (unique for each verion of the customer record)
                    -> Natural key   - (unique identifier for the customer)
                    
                    create table dim_customer (
						customer_key int auto_increment,  # AUTO_INCREMENT are automatically increment ex :- 1 , 2 , 3 , 4 , ..... and also it act as a primary key like follow unique key
                        aadhar_no int not null primary key,
                        customer_name varchar(100),
                        city varchar(100),
                        effective_date date,		-- Date this record version became active.
                        end_date date,				-- Date this record version ended.
                        is_current boolean			-- Flag to indicate the current active record.
                    );
            
            
			*/
            
            
							
								# CANDIDATE , SUPER , PRIMARY AND COMPOSITE KEY
						
				/*
                
							create table enrollment(
							student_id int not null,
							course_id int not null,
							enrollment_date date,
							course_name  varchar(100),
							CONSTRIANTS ak_enrollment primary key (student_id , course_id)
                            );
                
								CONSTRIANTS ak_enrollment primary key (student_id)
                                CONSTRIANTS ak_enrollment primary key (student_id , course_id)
                                CONSTRIANTS ak_enrollment primary key (student_id , course_id , course_name)
                                
                                candidate key
                                super key
                                primary key
                                composite key ->. it means more than one column are called composite key
                                
											Tip for candidate Key
										* All primary keys are Candidate key
                                        * All composite primary keys are Candidate key
                                        * More than two candidate key are containts one or two to won uniqueness but 
											third one are optional it can add/remove to get also uniqueness
                                            then , it is called Not Candidate Key means optional id's
                                            
                                            
                                            Tip for Super Key
										* All primary key are called Super key.
                                        * All Candidate key are called Super key,
											but all super key are not called candidate key.
                                        * more than one column to create a unique row are called Super key.
                                        
                */