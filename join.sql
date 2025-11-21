use B27DB

--join

--fetch all product names which are sold
select name from product where id in
(select distinct productid from productsales)

select distinct name
from productsales inner join product
on productsales.productId=product.id

select name,sum(quantitysold) as total 
from productsales inner join product
on productsales.productid=product.id
group by name

select*from trainer
select*from studentforeign

insert into trainer values (3,'atul',5,789)
insert into trainer values (4,'ajit',5,710)

insert into studentforeign values (1,'shital','pune',1),(2,'vishwjeet','pune',2),(3,'vishal','mumbai',3),(4,'mugdha','satara',1),(5,'mayur','nashik',3)

insert into studentforeign values (6,'aaditya','pune',null),(7,'anu','satara',null)
--inner join
select name,trainername
from studentforeign inner join trainer
on studentforeign.Trainerid=trainer.id

--left table=student
--right table =trainer

--we can choose foreign key table as left table 

--table alias
select name,trainername
from studentforeign s inner join trainer t
on s.Trainerid=t.id

select name,trainername
from studentforeign left outer join trainer
on studentforeign.Trainerid=trainer.id

--right outer join 
select name,trainername
from studentforeign s right outer join trainer t
on s.trainerid=t.id

--full join
select name,trainername
from studentforeign s full outer join trainer t
on s.trainerid=t.id

--cross join no on condition
select name,trainername
from studentforeign s cross join trainer t

--example
insert into emp values (10,'mayur','kashid',98000,'satara','mayurkashid@gmail.com',null)
insert into dept values (6,'production')

select*from emp
select*from dept

select fname,dept_name
from emp inner join dept
on emp.deptid=dept.dept_id

--left join
select fname,dept_name
from emp left join dept
on emp.deptid=dept.dept_id

--right join
select fname,dept_name
from emp right join dept
on emp.deptid=dept.dept_id

select dept_name,count(emp_id)
from emp right join dept
on emp.deptid=dept.dept_id
group by dept_name

select fname,dept_name
from emp inner join dept
on emp.deptid=dept.dept_id
where salary>=50000

select fname,dept_name
from emp left join dept
on emp.deptid=dept.dept_id
where dept_name is null

select fname,dept_name
from emp inner join dept
on emp.deptid=dept.dept_id
where dept_name='it'


--join without pk fk

create table table1(id int,name char(2) )

create table table2(id int,name char(2) )

insert into table1 values (1,'a'),(1,'b'),(1,'a'),(1,'c')

insert into table2 values (1,'a'),(1,'b'),(1,'d'),(1,'e')

select *
from table1 t1 inner join table2 t2
on t1.name=t2.name

select *
from table1 t1 left join table2 t2
on t1.name=t2.name

select *
from table1 t1 right join table2 t2
on t1.name=t2.name

select t1.name,t2.name
from table1 t1 left join table2 t2
on t1.name=t2.name
where t2.name is null

--self join

create table empself
(id int,
name varchar(50),
managerid int)

insert into empself values (1,'dhanajay',4),(2,'vikul',null),(3,'snehal',4),(4,'usha',2),(5,'atul',2),(6,'sachin',3)

select*from empself

----employee name| manger name
select e.name as employeename,m.name as managername
from empself e join empself m
on e.managerid=m.id

select e.name as employeename,m.name as managername
from empself e left join empself m
on e.managerid=m.id

--managername|no of emp reporting
select m.name as managername,count(e.id) as total
from empself e join empself m
on e.managerid=m.id
group by m.name

select e.name as employeename,m.name as managername
from empself e cross join empself m

--advance join
select *from trainer
select*from studentforeign

--only uncommon data from left table

select *
from studentforeign s left join trainer t 
on s.TrainerId=t.id
where t.id is null

--or
select *from studentforeign where trainerid is null

--only uncommon data from right table

select *
from studentforeign s right join trainer t 
on s.TrainerId=t.id
where s.rollno is null

--only uncommon data from left & right table

select *
from studentforeign s full join trainer t 
on s.TrainerId=t.id
where t.id is null or s.rollno is null

--fetch all products name which are sold
select distinct p.name 
from productsales ps join product p
on ps.productid=p.id

--fetch all products name which are not sold
select distinct p.name 
from productsales ps right join product p
on ps.productid=p.id
where ps.saleId is null

--example
select *from emp
select *from dept

--empname|deptname
select fname,dept_name
from emp e join dept d
on e.deptid=d.dept_id

select fname,dept_name
from emp e right join dept d
on e.deptid=d.dept_id

select fname,dept_name
from emp e full join dept d
on e.deptid=d.dept_id

select fname,dept_name
from emp e left join dept d
on e.deptid=d.dept_id
where dept_name is null

--deptname|count of emp
select dept_name,count(emp_id) as total
from emp e right join dept d
on e.deptid=d.dept_id
group by dept_name

--emp name in hr
select fname,dept_name
from emp e inner join dept d
on e.deptid =d.dept_id
where dept_name='hr'

--emp | manager name
select e.name as empname,m. name as managername
from empself e inner join  empself m
on e.managerid=m.id

--find emp who work under same manager
select m. name as managername,count(e.id) as total
from empself e  join  empself m
on e.managerid=m.id
group by m.name

--no manager
select e.name as empname,m. name as managername
from empself e join  empself m
on e.managerid=m.id
where m.name is null

--emp with greater salary than avg
select fname,lname
from emp e left join dept d
on e.deptid =d.dept_id
where salary>(select avg(salary) from emp )

--more than 3 emp
select dept_name,count(emp_id) as total
from emp e left join dept d
on e.deptid =d.dept_id
group by dept_name
having count(emp_id)>3

--dept that havr no emp
select dept_name,emp_id
from emp e right join dept d
on e.deptid=d.dept_id
where emp_id is null

--left uncommon data
select *
from emp e left join dept d 
on e.deptid=d.dept_id
where dept_name is null

--right uncommon
select *
from emp e right join dept d 
on e.deptid=d.dept_id
where emp_id is null

--uncommon from left and right
select *
from emp e full join dept d 
on e.deptid=d.dept_id
where dept_name is null or emp_id is null