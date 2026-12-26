USE COLLEGE_DB;
-- 1. Display each student's first name and percentage, showing 0 where the percentage is not yet available.
select first_name,ifnull(percentage,0) as percenatge from students;
-- 2. Display each enrollment ID and marks, showing the text "Result awaited" where the marks have not been entered.
select enrollment_id,coalesce(marks,"Result awaited") as marks from enrollments;
-- 3. Display the average percentage of all students, and then the average percentage if students without a percentage are counted as 0. Use the headings Average and Average With Zeros.
SELECT AVG(percentage) AS Average, AVG(IFNULL(percentage, 0)) as "Average With Zeros" FROM students;
-- 4. Display each student's first name and the first phone number available from the mobile, home phone and guardian's phone, in that order, showing "No phone" if there is none.
select first_name,coalesce(mobile,home_phone,guardian_phone,'No phone') as contact_no from students;
-- 5. Display each student's first name and course ID, showing the text "Not enrolled" for students who are not enrolled in any course.
select s.first_name,coalesce(e.course_id,'not enrolled') as course_id from students s left join enrollments e on s.student_id=e.student_id;
-- 6. Display the first names of students who have no phone number at all.
select first_name, from students ;
-- 7. For students who have a percentage, display the first name and a band: "Top" for 85 or more, "Mid" for 70 or more, and "Low" for the rest.
select first_name,case
when percentage>=85 then 'Top'
when percentage>=70 then'Mid'
else 'Low' end as Band from students where percentage is not null;

-- 8. Display the number of students in each grade: "Distinction" for 75 or more, "First Class" for 60 or more, "Second Class" for the rest, and "Result awaited" for students without a percentage.
 select case 
 when percentage>=75 then 'Distinction'
when percentage>=60 then 'First class'
when percentage<60 then 'second class'
else 'Result Awaited' end as Grade ,count(*) as Student_count from students group by grade ;
-- 9. Display each enrollment ID and marks with a result: "Excellent" for 90 or more, "Good" for 75 or more, "Average" for the rest, and "Awaited" where the marks are missing.
select enrollment_id,marks,case when marks>=90 then 'Excellent' when marks>=75 then 'Good' when marks is not null then 'Average' else 'Awaited' end as result from enrollments;
-- 10. Display each student's first name and state: "Kerala" for Kochi, Thrissur, Kozhikode and Trivandrum, "Tamil Nadu" for Chennai, and "Karnataka" for Bengaluru.
select first_name,case when city in ('kochi','thrissur','Kozhikode','trivandrum') then 'kerala'
when city='Chennai' then 'Tamil Nadu '
else 'Karnataka' end as State from students;
-- 11. Display each student's first name and a grade: "Distinction" for 75 or more, "First Class" for 60 or more, "Second Class" for the rest, and "Result awaited" for students without a percentage.
select first_name,case 
when percentage >= 75 then 'Distinction'
when percentage >= 60 then 'First Class'
when percentage IS NOT NULL then 'Second Class'
else 'Result awaited'
end as grade
from students;
select *from courses;
select *from students;
