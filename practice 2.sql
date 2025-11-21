use B27DB

--table 1
create table dept
(
dept_id int primary key,
dept_name varchar (50) not null unique
)
--table 2
create table emp
(
emp_id int primary key,
fname varchar(50) not null,
lname varchar(50) not null,
salary int check (salary>0),
city varchar(50) default 'pune',
email varchar(100) unique,
deptid int foreign key references dept(dept_id)
)
--for practice
alter table emp
add constraint ch_age check (salary>0)

alter table emp
alter column fname varchar(50) not null

alter table emp
add constraint pk_emp_id primary key (emp_id)


insert into dept values(1,'HR'),(2,'IT'),(3,'FINANCE'),(4,'MARKETING'),(5,'SALES')

INSERT INTO emp 
VALUES
(1,'Rahul', 'Sharma', 45000, 'Pune', 'rahul.sharma@example.com', 2),   -- IT
(2,'Sneha', 'Patil', 60000, 'Mumbai', 'sneha.patil@example.com', 3),   -- Finance
(3,'Amit', 'Deshmukh', 50000, 'Delhi', 'amit.deshmukh@example.com', 2),-- IT
(4,'Priya', 'Kulkarni', 70000, 'Pune', 'priya.kulkarni@example.com', 4),-- Marketing
(5,'Rohan', 'Joshi', 35000, 'Nagpur', 'rohan.joshi@example.com', 1),   -- HR
(6,'Kiran', 'More', 80000, 'Bangalore', 'kiran.more@example.com', 2),  -- IT
(7,'Meena', 'Jadhav', 40000, 'Pune', 'meena.jadhav@example.com', 5),   -- Sales
(8,'Arjun', 'Kale', 55000, 'Delhi', 'arjun.kale@example.com', 3);      -- Finance

--1
select fname,salary from emp
--2
select *from emp 
where city='pune'
--3
select *from emp
where fname like 's%'
--4
select *from emp
where city in ('pune','delhi')
--5
select *from emp
where salary>50000
--6
select *from emp 
where salary between 30000 and 60000
--7
select *from emp
where lname like '%a'
--backup
backup database B27DB to disk='C:\Users\mugdh\OneDrive\Desktop\DB_Bakup\practice_BK'
--differencial
backup database B27DB to disk='C:\Users\mugdh\OneDrive\Desktop\DB_Bakup\practice_BK'
with differencial
--restore
restore database B27DB from disk='C:\Users\mugdh\OneDrive\Desktop\DB_Bakup\practice_BK'

--8
alter table emp
add phonenumber int
--9
execute sp_rename 'emp.city','location'
--10
update emp
set salary=salary+2000
where emp_id=3
--11
alter table emp
drop column phonenumber
--12
select * from emp
order by salary desc
--13
select max(salary) from emp
--14
select location,count(emp_id) from emp
group by location
--15
select avg(salary) as avg from emp
