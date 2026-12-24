use college_db;
show tables;
select *from courses;
select *from enrollments;
select *from students;
select* from students WHERE admission_year IN (2021,2024);
select* from students WHERE department NOT IN ('Electronics','Commerce');
select first_name,department,percentage from students where percentage between 60 and 70;
select first_name,date_of_birth from students where date_of_birth between '2003-12-31' and '2005-1-1';
select *from students where first_name like 'a%';
select *from students where last_name like '%an';
select *from students where first_name like '%th%';
select *from students where first_name like '____';
select *from students where percentage is null;
select first_name,city,department,percentage from students where department='computer science' and percentage is null;
select*from enrollments where marks is null;
select first_name,last_name from students order by first_name asc;
select first_name,department,percentage from students order by department,percentage desc;
select *from students  order by percentage desc limit 5;
select first_name,date_of_birth from students order by date_of_birth desc limit 3;
select first_name,percentage from students where department='commerce' and percentage is not null order by percentage  asc limit 3;





