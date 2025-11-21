use B27DB

create table product(id int,name varchar(50),IsAvailable bit)

insert into product values(1,'abc',0),(2,'pqr',1),(3,'xyz',1)

select* from product

--add new column
alter table product
add price int

--modifing column structure/datatype
alter table product
alter column price money

--deleting column
--alter table product
--drop column price

--select command
select *from student  

alter table student
add gender varchar(50),age int

update student
set gender='M'
where rollnumber=1

update student
set age=23
where rollnumber=1

update student
set gender='F'
where rollnumber=2

update student
set age=22
where rollnumber=2

update student
set gender='M'
where rollnumber=3

update student
set age=24
where rollnumber=3

select *from student 

--top records
select top 2 rollnumber,name,city,gender,age from student

--distinct
insert into student values(2,'lmn','pune','F',22)

select *from student 

select distinct rollnumber,name,city,gender,age from student

--change column name
select  rollnumber,name as [Student Name],city,gender,age from student

--change table name
select s.rollnumber from student s
--where clause
--use to filter records

--select all female records
select * from student 
where gender='F'
--select all records whose ag is less than or equal to 23
select * from student
where age<=23

select * from student
where age>23

--between and operator
select * from student
where age between 20 and 23

--in operator
--fetch all students whose age is either 22 or 24 or 27
select * from student
where age=22 or age=24 or age=27

select * from student
where age in (22,24,27)
--fetch all students whose age is nither 22 or 24 or 27
select * from student
where age not in (22,24,27)

--like operator
--fetch all students whose name starts with s
select *from student where name like 'p%'
--fetch all students whose name ends  with c
select *from student where name like '%c'
--fetch all students whose name contains i
select *from student where name like '%i%'

--second position
select *from student where name like '_m%'
select *from student where name like '%[0-9]%'--name contain digits

--orderd by clause
select *from student
order by rollnumber--by default ascending order

select *from student 
order by rollnumber desc

--sorts records based on multiple columns
select *from student 
order by gender,rollnumber

--rename table name
execute sp_rename student,studentinfo

--rename column name
execute sp_rename 'studentinfo.city','adderess'

