use college_db;
-- Display the first names of all students in capital letters.
select upper(first_name) from students;
-- Display the last names of all students in small letters.
select lower(last_name) from students;
-- Display the full name of every student (first name, a space, then last name) with the heading .
select concat(first_name,' ',last_name) as full_name from students;
-- Display each student’s first name along with the number of letters in it.
select first_name,length(first_name) as no_of_letters from students;
-- Display the first three letters of each student’s first name.
select first_name,substring(first_name,1,3) from students;
-- Display each student’s initials, made of the first letter of the first name followed by the first letter of the last name, with the heading .
select concat(left(first_name,1),' ',left(last_name,1)) as initial from students;
-- Display the first names of students whose first name has more than 6 letters.
select first_name,length(first_name) as length from students where length(first_name)>6 ;
-- Display a student code for every student, made of the first four letters of the department in capital letters followed by the student ID (for example COMP1), with the heading .
select department,concat(left(department,4),student_id) as student_code from students ;
-- Display the text Route Academy (with 3 spaces on each side) after removing the extra spaces, and also display its length before and after removing the spaces.
select trim('   Route Academy   ');
select length('   Route Academy   ') as length_before_trimming;
select length(trim('   Route Academy   ')) as length_after_trimming;
-- Display each student’s first name along with the year of birth.
select concat(first_name,'-',year(date_of_birth)) from students;
-- Display each student’s first name along with the month of birth as a number.
select concat(first_name,'-',date_format(date_of_birth,'%m')) from students;
-- Display the first name and date of birth of students born in March.
select first_name,date_of_birth from students where date_format(date_of_birth,'%m')=3;
-- Display each student’s date of birth in the form 12-03-2004 (day, month, year).
select date_of_birth ,date_format(date_of_birth,'%d-%m-%Y')as DOB from students;
-- Display each student’s date of birth in the form 12 March 2004
select date_format (date_of_birth,'%d %M %Y') from students;
-- Display each student’s first name along with the number of days from the date of birth to 1 January 2
select datediff('2026-1-1',date_of_birth) as no_of_days from students;
-- Display the number of students born in each year.
select year(date_of_birth),count(student_id)as no_of_stud from students group by year(date_of_birth);
-- For students born in 2004, display the departments that have at least 5 such students, along with the number of students.
select year(date_of_birth),department,count(student_id) as no_of_student from students where year(date_of_birth)=2004 group by department,year(date_of_birth) having count(student_id)>5 ;
