use B27DB

--subquery

select*from aggstudent

--highest
select max(fees) from aggstudent

--second highest
select max(fees) from aggstudent
where fees<(select max(fees) from aggstudent)

select *from product

create table product(
id int primary key,
name varchar(50),
price int
)

insert into product values (1,'mobile',25000),(2,'laptop',50000),(3,'keybord',500)

create table productsales
(
saleId int primary key,
productId int foreign key references product(id),
quantitysold int
)


insert into productsales values(1,2,1),(2,3,2),(3,2,3),(4,2,1),(5,2,1)

select*from product
select *from productsales

--give me all products which are sold
select distinct productid from productsales

select name from product where id in(2,3)

--using subquery
select name from product where id in(select distinct productid from productsales)
--not sold
select name from product where id not in(select distinct productid from productsales)

select quantitysold from productsales
select sum (quantitysold) from productsales

select sum (quantitysold) from productsales where productid=1
select sum (quantitysold) from productsales where productid=2
select sum (quantitysold) from productsales where productid=3

--corelated query
select name,
(select sum (quantitysold) from productsales where productid=product.id)
from product


--example
select *from emp
select*from dept

select location,max(salary) from emp
group by location

--find emp who earns more than the avg salary of all emp
select emp_id,fname,lname,salary from emp
where salary >(select avg(salary) from emp)

--display emps with second highest salary
select max(salary)  from emp
where salary<(select max(salary) from emp)

--find emp who work in same dept as rahul
select emp_id,fname,lname ,deptid
from emp
where deptid=(select deptid from emp where fname='rahul')

-- select dept that have no emp

select dept_id ,dept_name 
from dept
where dept_id not in(select deptid from emp)

--find emp who has same city as priya
select emp_id,fname,lname from emp
where location=(select location from emp where fname='priya')

select location, count(emp_id)
from emp 
group by location

