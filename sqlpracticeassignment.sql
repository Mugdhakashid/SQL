create database assignment

use assignment
---1
create table dept
(
id int primary key,
name varchar(50)
)

insert into dept values(1,'IT'),(2,'HR'),(3,'Admin')

select*from dept

create table emp
(
id int primary key,
name varchar(50),
Did int foreign key references dept(id)
)

insert into emp values(1,'Ashish',1),
(2,'Ritesh',2),
(3,'Jyoti',2),(
4,'Archana',Null),
(5,'Dheeraj',Null),
(6,'Satish',2)


select*from dept
select *from emp

--1.Select all employees whose name starts with ‘A’ 
select*from emp
where name like 'A%'

--2.Select all employees whose name ends with ‘h’ 
select*from emp
where name like'%h'

--3.Find department name that does not have any employee.
select d.name,e.Did
from emp e right join dept d
on e.Did=d.id
where Did is null

--4.Find all employees who do not belong to any department.
select e.name,e.Did
from emp e left join dept d
on e.Did=d.id
where Did is null

--5.Compute employee count by its department name.
select d.name,count(e.id) as total
from emp e right join dept d
on e.Did=d.id
group by d.name

--6.Retrieve Department Id & Name who has more than 2 employees.
select d.id,d.name,count(e.id) as total
from emp e join dept d
on e.Did=d.id
group by d.id,d.name
having count(e.id)>2

--7.Find Department ID and Name who has at least one employee.
select d.id,d.name,count(e.id) as total
from emp e join dept d
on e.Did=d.id
group by d.id,d.name
having count(e.id)>=1

--8.Write a query for below output use function wherever required.
alter table emp
add Dname varchar(50)

select *from emp

update emp
set Dname='IT'
where Did=1

update emp
set Dname='HR'
where Did=2

alter table emp
add constraint df_dname default 'no department' for Dname

select *from emp


alter table emp
add constraint df_dname default 'no department' for Dname----this is only applicable for new value is added


alter table emp
add constraint df_id default 0 for Did--this is only applicable for new value is added

--so here we can use isnull function

select id,name,isnull(Did,0),isnull(Dname,'no manager') from emp


--depatment,gender,employee
select *from  dept

create table gender
(
id int primary key,
name varchar(50)
)

insert into gender values(1,'Male'),(2,'Female'),(3,'Unknow')

select*from gender

create table employee
(
id int primary key,
name varchar(50),
genderId int foreign key references gender(id),
salary int,
Did int foreign key references dept(id)
)

insert into employee values(1,'Ashish',1,9000,3),
(2,'Ritesh',1,9500,null),
(3,'Jyoti',2,5000,1),
(4,'Dheeraj',1,5200,1),
(5,'Satish',null,5200,1),
(6,'Archana',2,9000,1)

select*from employee


--1.Write a query to find all Employee Names, Gender Name and Department Name. 
--If it’s gender not mentioned it should come as ‘No Gender’, If he does not belongs to any department the it should come as ‘No Department‘.

select e.name,isnull(g.name,'no gender') as gendername,isnull(d.name,'no department') as deptname
from employee e full join dept d 
on e.Did=d.id 
full join gender g 
on e.genderId=g.id

--2.Retrieve all employee count by their Gender.
select g.name,count(e.id) as total
from employee e right join gender g
on e.genderId=g.id
group by g.name

--3.Retrieve all employee count by their Department.
select d.name,count(e.id) as total
from employee e right join dept d
on e.Did=d.id
group by d.name

--4.Retrieve all employee count by their Gender and Department Both.
select g.name as gender,d.name as departmant, count(e.id) as total
from employee e  join gender g
on e.genderId=g.id
 join dept d 
on e.Did=d.id
group by g.name ,d.name


--5.Write a query to find max salary given to a male and female employee.
select g.name,max(salary) as maxsalary
from employee e join gender g
on e.genderId=g.id
group by g.name

--6.Write a query to find max salary given to a male and female employee by department.
select g.name as gender,d.name as department,max(salary) as maxsalary
from employee e  join gender g
on e.genderId=g.id
join dept d
on e.Did=d.id
group by g.name,d.name

--7.Write a query to fetch 3rd highest salary. i.e. 5200. {do with 1. Subquey 2. Using CTE}
with cte
as
(
select name,genderId,salary,Did,DENSE_RANK() over(order by salary desc)as ranking
from employee
)

select *from cte where ranking=3

--by using subquery
select max(salary) from employee
where salary<(select max(salary) from employee where salary <(select max(salary) from employee ))


--product table,customer table,order table
create table product
(
id int primary key,
name varchar(50),
unit_price int
)

insert into product values(1,'TV',450),(2,'Laptop',500),(3,'Desktop',1000)

select*from product


create table customer
(
custId int primary key,
custName varchar(50)
)

insert into customer values(1,'Ashish'),(2,'Ritesh'),(3,'Jyoti'),(4,'Archana'),(5,'Satish')

select *from customer


create table order_table
(
orderId int,
productId int foreign key references product(id),
custId int foreign key references customer(custId),
quantity int
)

insert into order_table values(1,1,1,10),(2,1,2,15),(3,2,3,5),(4,3,2,1)

select*from order_table

--1.Retrieve all customer names with product name and total price. 
--[Consider only those customers who has bought products]

select c.custname ,p.name as productname,
o.quantity,
(p.unit_price*o.quantity) as totalprice
from 
[order_table] o join customer c
on o.custId=c.custId
join product p
on o.productId=p.id


--a.	Write a query for below o/p :
	SELECT 
    p.Name AS ProductName,
    SUM(o.Quantity) AS TotalQuantitySale,
    SUM(p.unit_price * o.Quantity) AS TotalSalePrice
FROM 
    order_table o
JOIN 
    Product p ON o.productId = p.id
GROUP BY 
    p.Name 


--2.Select all Customer Id and Name who has not yet bought any product.
select c.custId as id, c.custName as custname,p.name as productname
from order_table o full join product p
on o.productId=p.id
full join customer c
on o.custId=c.custId
where p.name is null


--3.Select all products Id and Name which are not yet sold a single product.
select p.id as id, p.name as productname,p.unit_price as price,c.custName as custname
from order_table o full join product p
on o.productId=p.id
full join customer c
on o.custId=c.custId
where c.custName is null

select name from product where id not in(select distinct productId from order_table)

--4.Select all product names with their total quantity sold.
select sum(quantity) as quantitysold from order_table
where productId=1

select name,
(select sum(quantity) from order_table
where productId=product.id
)as quantitysold 
from product

--Write a query to fetch beow o/p (Create a function if required):
create table empdetails(Eid int primary key,name varchar(50),Mid int)

insert into empdetails values(1,'Jyoti',2),
(2,'Vikul',4),
(3,'Dheeraj',2),(4,'Ashish',5),
(5,'Sangram',null),
(6,'Ritesh',2)

select*from empdetails

select e.name as empname,isnull(m.name ,'no manager')as managername
from empdetails e left join empdetails m
on e.Mid=m.Eid


--view
create table emp1(name varchar(50),salary int)

insert into emp1 values('Ashish',9000),
('Ritesh',9500),
('Ashish',9000),
('Dheeraj',5200),
('Satish',5200),
('Archana',9000)

select*from emp1

--1.Create a view to select unique records from employee table.
create view Vwamp1
as
select name,salary,DENSE_RANK() over(partition by name  order by salary) as ranking
from emp1


alter view Vwamp1
as
select name,salary,row_number() over(partition by name,salary  order by salary) as ranking
from emp1

select*from Vwamp1 where ranking=1

--final

alter view Vwamp1
as
select distinct name,salary
from emp1

select *from Vwamp1

--2.Write a query to delete duplicate records. [Using options 1. CTE 2. VIew]
with cte
as
(
select name,salary,ROW_NUMBER() over(partition by name,salary order by salary) as ranking
from emp1
)

delete from cte where ranking>1

select *from emp1

--using view
create view Vwduplicate
as
select name,salary,ROW_NUMBER() over(partition by name,salary order by salary) as ranking
from emp1

select*from Vwduplicate