create database practice
use practice

create table employee(empId int primary key,fname varchar(50),lname varchar(50),city varchar(50),salary int)

insert into employee values(1,'rahul','sharma','pune',40000),(2,'sneha','patil','mumbai',50000),(3,'amit','deshmukh','delhi',45000),(4,'priya','kulkarni','pune',60000),(5,'rohan','joshi','nagpur',30000)

select*from employee

--select all records who live in pune
select *from employee
where city='pune'

--select all records whose fname starts with 'r'
select *from employee
where fname like 'r%'

--select all records who live in eigther pune or delhi
select *from employee
where city='pune' or city='delhi'

select *from employee
where city in('pune','delhi')

--increase salary of sneha by 5000
update employee
set salary=salary+5000
where fname='sneha'

--add new column phone number
alter table employee
add phonenumber varchar(15)

--rename salary to monthalysalary
execute sp_rename 'employee.salary','monthalysalary'

--delete column phone number
alter table employee
drop column phonenumber 

--show employee in desc order of salary
select *from employee
order by monthalysalary desc

--highest salary
select top 1* from employee
order by monthalysalary desc

--employee bet 40000 and 60000
select *from employee
where monthalysalary between 40000 and 60000

--update rohan location to 'satara'
update employee
set city='satara'
where fname='rohan'

--last name ends with 'i'
select *from employee
where lname like '%i'

--show only fname and salary
select fname,monthalysalary from employee