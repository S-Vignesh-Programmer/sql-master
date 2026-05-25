										-- RANK AND DENSE FUNCTION
use zomo;

drop table if exists zomo.students;

create table if not exists zomo.students (
		StudentID int,
        StudentName varchar(70),
        ExamScore int
);

  insert into zomo.students (StudentID , StudentName , ExamScore) 
  values 
		(1 , 'Alice' , 99),
        (2 , 'Bob' ,  96),
        (3 , 'Charile' , 96),
        (4 , 'David Billa' , 89),
        (5 , 'Eva Green' , 85);
        
select * from zomo.students;

								-- RANK()
					-- it print only rank then main disadvantage is two number are same it give same rank
                    -- but , problem example :- a 90 , b 90 , c 89 -> rank() a b = 1 , c = 3
select StudentID , StudentName , ExamScore ,
rank() over (order by ExamScore desc) as score_rank 
from zomo.students;    -- to print the output see the error

								-- DENSE_RANK()
					-- it correctly give the output most place are used this.
select StudentID , StudentName , ExamScore ,
dense_rank() over (order by ExamScore desc) as score_rank 
from zomo.students;