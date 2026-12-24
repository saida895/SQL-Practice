DROP DATABASE IF EXISTS route_corp;
CREATE DATABASE route_corp;
USE route_corp;
CREATE TABLE departments (
dept_id INT PRIMARY KEY,
dept_name VARCHAR(30) NOT NULL UNIQUE,
location VARCHAR(30) NOT NULL
);
CREATE TABLE employees (
emp_id INT PRIMARY KEY AUTO_INCREMENT,
first_name VARCHAR(30) NOT NULL,
last_name VARCHAR(30) NOT NULL,
email VARCHAR(60) NOT NULL UNIQUE,
phone CHAR(10) NOT NULL,
city VARCHAR(30) NOT NULL,
dept_id INT NOT NULL,
job_title VARCHAR(40) NOT NULL,
salary DECIMAL(10,2) NOT NULL CHECK (salary > 0),
bonus_pct DECIMAL(4,2) DEFAULT 0,
join_date DATE NOT NULL,
status ENUM('Active','On Leave','Resigned') DEFAULT 'Active',
FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);
INSERT INTO departments VALUES
(1, 'IT', 'Trivandrum'),
(2, 'HR', 'Kochi'),
(3, 'Sales', 'Kochi'),
(4, 'Finance', 'Kottayam'),
(5, 'Marketing', 'Bengaluru');
INSERT INTO employees
(first_name, last_name, email, phone, city, dept_id, job_title, salary, bonus_pct, join_date, status) VALUES
('Arun','Kumar','arun.kumar@routecorp.com','9847012345','Trivandrum',1,'Software Developer',62000,5.00,'2021-06-14','Active'),
('Meera','Nair','meera.nair@routecorp.com','9895123456','Kochi',2,'HR Executive',38000,2.50,'2022-01-10','Active'),
('Rahul','Menon','rahul.menon@gmail.com','9446234567','Kochi',3,'Sales Manager',75000,10.00,'2019-03-25','Active'),
('Sneha','Pillai','sneha.pillai@routecorp.com','9961345678','Trivandrum',4,'Accountant',45000,3.00,'2020-08-01','Active'),
('Vishnu','Prasad','vishnu.p@yahoo.com','9744456789','Kozhikode',1,'Data Analyst',52000,4.00,'2022-07-18','Active'),
('Anjali','Das','anjali.das@routecorp.com','9633567890','Trivandrum',5,'Content Strategist',41000,2.00,'2023-02-06','On Leave'),
('Farhan','Ali','farhan.ali@routecorp.com','9540678901','Bengaluru',1,'Senior Developer',95000,8.00,'2018-11-12','Active'),
('Divya','Raj','divya.raj@gmail.com','9388789012','Kochi',3,'Sales Executive',33000,6.00,'2023-09-04','Active'),
('Joseph','Thomas','joseph.thomas@routecorp.com','9072890123','Kottayam',4,'Finance Manager',82000,7.50,'2017-05-22','Active'),
('Lakshmi','Menon','lakshmi.menon@routecorp.com','9846901234','Trivandrum',2,'HR Manager',68000,5.00,'2019-10-14','Active'),
('Kiran','Babu','kiran.babu@outlook.com','9567012398','Kozhikode',5,'Marketing Manager',72000,6.00,'2020-01-20','Resigned'),
('Neha','Sharma','neha.sharma@routecorp.com','9811123450','Bengaluru',1,'QA Engineer',48000,3.50,'2022-04-11','Active'),
('Sajith','Kumar','sajith.kumar@routecorp.com','9745234501','Kochi',3,'Sales Executive',35000,5.50,'2024-01-08','Active'),
('Reshma','Joy','reshma.joy@gmail.com','9496345012','Kottayam',4,'Accountant',43000,3.00,'2021-12-03','Active'),
('Anand','Krishnan','anand.k@routecorp.com','9809456123','Trivandrum',1,'DevOps Engineer',78000,6.50,'2019-07-29','On Leave'),
('Pooja','Varma','pooja.varma@routecorp.com','9387567234','Kochi',5,'Graphic Designer',36000,0,'2024-03-18','Active'),
('Gokul','Raj','gokul.raj@yahoo.com','9072678345','Trivandrum',3,'Sales Executive',31000,4.50,'2024-06-24','Resigned'),
('Teena','Mathew','teena.mathew@routecorp.com','9846789456','Kottayam',2,'Recruiter',37000,2.50,'2023-05-15','Active'),
('Imran','Khan','imran.khan@routecorp.com','9633890567','Bengaluru',3,'Regional Sales Head',98000,12.00,'2016-09-05','Active'),
('Sreya','Nambiar','sreya.nambiar@routecorp.com','9744901678','Kochi',1,'Data Analyst',54000,4.00,'2021-02-22','Active');
select *from departments;
select *from employees;

create table leave_requests(
request_id int primary key auto_increment,
employee_id int not null,
foreign key(employee_id) references employees(emp_id),
leave_type enum('Sick','Casual','Paid'),
start_date date,
No_of_days int not null check(No_of_days between 1 and 30) ,
reason varchar(100) not null,
approval_status enum('Approved','Rejected','Pending') default 'Pending'
);
insert into leave_requests(employee_id,leave_type,start_date,No_of_days,reason,approval_status)
values(4,'Sick','2026-11-23',7,'fever','Approved'),
	   (8,'Casual','2026-2-3',2,'vaccation','Pending'),
	  (12,'Sick','2026-11-7',5,'doctor appointment',default),
	  (17,'Paid','2026-12-1',10,'annual trip','Approved'),
      (7,'Casual','2026-12-25',4,'function','Rejected'),
      (1,'Casual','2027-1-17',1,'vaccation',default);
select *from leave_requests;
describe employees;
insert into employees(first_name,last_name,email,phone,city,dept_id,job_title,salary,bonus_pct,join_date,status)
 values('Amana','sherin','amana@gmail.com','8976786652','vatakara',1,'data analyst',45000,default,'2026-11-8',default),
        ('Farhan','ahmed','farhan@gmail.com','1289769652','kannur',3,'sales manager',80000,default,'2026-11-8',default);

alter table employees add column Blood_group char;
alter table employees modify column job_title varchar(60);
alter table departments Rename column location to office_city;
alter table employees drop column Blood_group;


select first_name,last_name,city,salary from employees where city='kochi';
select distinct city from employees;
select *from employees where salary>34000;
select *from employees where city='bengaluru' or salary>80000;
select * from employees where status not in('active');
select *from employees where join_date between '2021-1-1' and '2022-12-31';
select *from employees where salary between 40000 and 60000;
select *from employees where city in('kochi','kozhikode','kottayam');
select *from employees where first_name like 's%';
select *from employees where email not like '%routecorp.com';
select *from employees where last_name  like '%Menon' or job_title like '%manager%';
select *from employees  order by salary desc,join_date asc;
select *from employees  order by salary desc limit 3;
select *from employees  order by join_date desc limit 5;
select *from employees  where status='Active' and dept_id=1 and salary>50000 and bonus_pct>=4 order by first_name asc;
select concat(first_name,' ',last_name,' ','|',' ',city) as Full_namee from employees;
select upper(left(city,3)) as city_Code from employees;
select first_name,right(phone,4) as last4digits from employees;
select replace(email,"routecorp.com","route.in") as email from employees;
select replace(job_title,"Executive","Exce") as job_title from employees;
select first_name,round(salary*bonus_pct/100,1) as bonus_amount from employees;
select salary,floor(salary/1000) as rounded_down,ceil(salary/1000) as rounded_up_salary from employees;
select first_name,round(salary*power(1.10,3),2) as salary_after3_yaers from employees where first_name='Arun' and last_name='Kumar';
select salary,round(sqrt(salary),2) as salary_index from employees;
update employees set  salary=salary*1.05 where dept_id=1;
update employees set  status='active',bonus_pct=3 where first_name='anjali' and last_name='das' ;
SET SQL_SAFE_UPDATES = 0;
update employees set status='active' where join_date<'2018-1-1';
delete from employees where status='Resigned' and emp_id not in(select employee_id from leave_requests);
truncate leave_requests;
drop table leave_requests;
drop table departments; 
-- it has froeign key(dept_id) referenced in employees table
