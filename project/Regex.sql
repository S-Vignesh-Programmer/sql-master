								-- REGEX
use events;

create table if not exists events.regex_samples(
		id int auto_increment primary key,
        sample_text varchar(100)
);                              

insert into events.regex_samples(sample_text)  
values
('Apple'),
('Banana'),
('Cherry'),
('Dates'),
('Grape'),
('Watermelon'),
('Honey'),
('Alphons'),
('Mango'),
('PineApple'),
('Orange'),
('123Apple');

								-- Regex Methods or Patterns
select * from 
events.regex_samples
where sample_text regexp '^a';   -- " ^ " this symbol are used to sorting the first letter. and it works on upper or lowerCase

select * from
events.regex_samples
where sample_text regexp 'e$';   -- " $ " this is also sorting the last letter.

select * from
events.regex_samples
where sample_text regexp '^[0-9]'; -- " ^[0-9] " are return any data are include number it simply returns

select * from
events.regex_samples
where sample_text regexp 'ing$';  -- " ing$ " if any word ends with "ing" it returns


  -- " (.)\\1 " if any words are continue with two same letter it returns

select * from
events.regex_samples
where sample_text regexp '^[A-Za-z]+$'; -- '^[A-Za-z]+$' if word are starts with must be letters and then any case to works nut not in numbers or any other

select * from
events.regex_samples
where sample_text regexp '^.{5}$'; -- '^.{5}$' it means user give 5  how many words are 5 letter it returns  

select * from
events.regex_samples
where sample_text regexp '^(apple|Banana)$';  

select * from
events.regex_samples
where sample_text regexp '^[0-9]{3}[A-Za-z]+$';

-- Many Patterns are available to use google get all methods