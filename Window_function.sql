use college_db;
-- 1.student's first name, department and percentage along with the average percentage of their own department.
select first_name,department,percentage,avg(percentage)  over(partition by department) as avg_perc from students;
-- 3. Number the students from the highest percentage to the lowest. Ignore students whose percentage is not available.
select first_name,count(student_id) over() as Total_students,dense_rank() over(order by percentage desc) as Rank_no from students where percentage is not null; 
-- 4. Display each enrollment ID and marks with two more columns: the rank of the marks and the dense rank of the marks, highest marks first. Ignore enrollments without marks.
select enrollment_id,rank() over(order by marks desc) as rank_of_marks ,dense_rank() over(order by marks desc) as dense_rank_no from enrollments where marks is not null;
-- 5. Display each student's first name, department and percentage, and rank the students inside their own department from the highest percentage to the lowest. Ignore students whose percentage is not available.
select first_name,department,percentage,rank() over (partition by department order by percentage desc) as rank_no from students where percentage is not null;
-- 6. Display each student's first name, department and date of birth, and number the students inside each department from the oldest to the youngest.
select first_name,department,date_of_birth,row_number() over(partition by department order by date_of_birth asc) as no_of_students from students;
-- 7. For student ID 1, display each semester and GPA along with the GPA of the previous semester.
select semester,gpa,lag(gpa) over(order by semester Asc) as previous_result from semester_results where student_id=1;
-- 8. For every student, display the student ID, semester and GPA along with the GPA of the previous semester.
select student_id,semester,gpa,lag(gpa) over (partition by student_id order  by semester) as previous_gpa from semester_results;
-- 9. For every student, display the student ID, semester and GPA along with the GPA of the next semester.
select student_id,semester,gpa,lead(gpa) over(partition by student_id order by semester) as next_sem from semester_results;