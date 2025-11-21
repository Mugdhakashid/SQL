use B27DB

create table unionstud
(
rollno int,
name varchar(50),
email varchar(50)
)

insert into unionstud values(1,'omkar','o@o.com'),(2,'pranali','p@p.com'),(3,'dhanajay','d@d.com')

create table unionstud2
(
rollno int,
name varchar(50),
city varchar(50)
)

insert into unionstud2 values(1,'mugdha','satara'),(2,'pranali','pune'),(3,'dhiraj','pune')


--union all-it merge records from all select stat,does not ignore duplicate records
select name,email,null as city from unionstud
union all
select name,null as email,city from unionstud2

select rollno,name from unionstud
union all
select rollno,name from unionstud2

--union--it merge records from all select stat,ignore duplicate records
--it sort the records also
select rollno,name from unionstud
union 
select rollno,name from unionstud2

--intersect
select rollno,name from unionstud
intersect
select rollno,name from unionstud2

--except--return uncommon records from first select
select rollno,name from unionstud
except 
select rollno,name from unionstud2


--interview 
select rollno,name,email from unionstud
union all
select rollno,name,city from unionstud2 --here it give error beacuse email column contain city of another column so we use below 

select rollno,name,email,null as city from unionstud
union all
select rollno,name,null as email,city from unionstud2


--view--virtual table 

select *from aggstudent

select rollno,name,gender,city,fees from aggstudent

create view Vwstudent
as
select rollno,name,gender,city,fees from aggstudent

select *from Vwstudent
--here aggstudent table is underlying base table
--tables on which we create view those are base table

--row level security
alter view Vwstudent
as
select rollno,name,gender,city,fees from aggstudent
where city='pune'

select *from Vwstudent

--column level security
alter view Vwstudent
as
select rollno,name,gender,city from aggstudent

select *from Vwstudent

--admin demandes for all product sales data

create view Vwproductsale
as
select name,
(select sum(quantitysold)from productsales where productId=product.id)
from product

select *from Vwproductsale

--inserting records through view
alter view Vwstudent
as
select rollno,name,gender,city,fees from aggstudent

select *from Vwstudent


create view Vwstudent
as
select rollno,name,gender,city,fees from aggstudent

select *from aggstudent
select *from Vwstudent

insert into Vwstudent values('mahesh','male','pune',15000)

select *from Vwstudent--new record added succesfully

---example of union
create table employee
(
empid int,
fname varchar(50),
city varchar(50),
email varchar(50)
)

insert into employee values(1,'mugdha','satara','m@m.com'),(2,'mayur','satara','m@m1.com'),(3,'aaditya','pune','a@a.com')

select*from employee

create table customer
(
custid int,
custname varchar(50),
city varchar(50),
gender varchar(50)
)

insert into customer values(1,'mugdha','satara','female'),(2,'anuj','pune','male'),(3,'aarvi','pune','female')

select*from customer

--union all
select empid,fname,city from employee
union all
select custid,custname,city from customer

--union
select empid,fname,city from employee
union
select custid,custname,city from customer

--intersect
select empid,fname,city from employee
intersect
select custid,custname,city from customer

--except
select empid,fname,city from employee
except
select custid,custname,city from customer

--que
select empid,fname,city,email ,null as gender from employee
union all
select custid,custname,city,null as email,gender from customer

--view
select*from emp

create view Vwemp
as
select emp_id,fname,lname,salary,location,email,deptid from emp

select*from Vwemp

insert into Vwemp values(9,'mugdha','kashid',100000,'satara','mugdhakashid@gmail.com',2)
select*from Vwemp

--row level security
alter view Vwemp
as 
select *from emp where deptid=2

select*from Vwemp

--column level security
alter view Vwemp
as 
select emp_id,fname,lname,salary,email from emp 

select*from Vwemp
