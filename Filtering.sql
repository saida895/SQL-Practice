use college_db;
show tables;
select *from courses;
select *from enrollments;
select *from students;
-- Answers
select distinct city  from students ;
select distinct department from students ;
select distinct department,admission_year from students;
select first_name,city from students where city='kochi';
select first_name,last_name,percentage from students where percentage>80;
select first_name,department from students where department <> 'Commerce';
select first_name,admission_year from students where admission_year>'2022-12-31';
select first_name from students where gender='f';
select first_name,department from students where department='Electronics' or department='Mechanical';
select first_name,city from students where city in('kochi','thrissur','kozhikode');
select first_name,city from students where city not in('chennai','bengaluru','trivandrum');
select first_name,last_name,percentage from students where percentage>=70 and percentage<=85;
select first_name,date_of_birth from students where date_of_birth between '2004-1-1' and '2004-6-30';
select first_name,last_name,percentage from students where percentage>=70 and percentage<=85;
select course_name,credits from courses where credits=4;



