use B27DB


create table #student
(
name varchar(50),
city varchar(50)
)

insert into #student values('amit','pune'),
('avinash','mumbai'),
('amit','mumbai'),
('vishwajit','pune'),
('amit','pune')

select name,city from #student

select name,city,row_number() over(order by name) as srno
from #student

--fetch/find duplicate record

select name,city,row_number() over(partition by name order by name ) as srno
from #student


select name,city,row_number() over(partition by name,city order by name ) as srno
from #student


with cte
as
(
select name,city,row_number() over(partition by name,city  order by name ) as srno
from #student

)

select *from cte where srno>1


--delete duplicte records


with cte
as
(
select name,city,row_number() over(partition by name,city  order by name ) as srno
from #student

)

delete from cte where srno>1


select name,city from #student

--rank() function

create table #employee
(
name varchar(50),
city varchar(50),
salary int
)

insert into #employee values('amit','pune',50000),
('avinash','mumbai',45000),
('vishwajit','pune',25000),
('snehal','pune',27000),
('shital','pune',45000),
('pooja','pune',42000)

select name,city,salary from #employee

select name,city,salary,row_number() over(order by salary desc) as salary 
from #employee

select name,city,salary,rank() over(order by salary desc) as salary 
from #employee


--find second highest salary emp

with cte
as
(

select name,city,salary,rank() over(order by salary desc) as srno 
from #employee
)

select *from cte where srno=2

--third highest salary

with cte
as
(

select name,city,salary,rank() over(order by salary desc) as srno 
from #employee
)

select *from cte where srno=3

--dense_rank() function

select name,city,salary,DENSE_RANK() over(order by salary desc) as srno
from #employee


--find third highest
with cte
as
(
select name,city,salary,DENSE_RANK() over(order by salary desc) as srno
from #employee

)
select *from cte where srno=3


--find second lowest salary

select name,city,salary,DENSE_RANK() over(order by salary asc) as srno
from #employee


with cte
as
(

select name,city,salary,DENSE_RANK() over(order by salary asc) as srno
from #employee

)
select *from cte where srno=2

--all at one place

select name,city,salary,
row_number() over(order by salary desc) as rowN,
rank() over(order by salary desc) as rankN,
DENSE_RANK() over(order by salary desc) as denseN
from #employee


--ntile() function

select name,city,salary,ntile(2) over(order by salary desc) as srno
from #employee--111 222

select name,city,salary,ntile(3) over(order by salary desc) as srno
from #employee--11 22 33

select name,city,salary,ntile(4) over(order by salary desc) as srno
from #employee--11 22 34

select name,city,salary,ntile(10) over(order by salary desc) as srno
from #employee--1 2 3 4 5 6

--example

select *from emp

--deisplay all emp with rank orderd by  highest salary 
create table #emp (name varchar(50),salary int ,deptid int,joiningdate date)

insert into #emp values('mugdha',100000,1,'2020-01-15'),('amit',60000,3,'2021-03-20'),('mayur',150000,2,'2022-06-10'),('mugdha',100000,1,'2020-01-15'),('sunita',45000,4,'2019-09-12')

insert into #emp values('anuj',40000,2,'2021-03-15')

select name,salary,deptid,joiningdate from #emp

select name,salary,deptid ,joiningdate,rank() over(order by salary desc) as ranking 
from #emp


--no dupicate in rank

select  name,salary,deptid ,joiningdate,row_number() over( order by salary desc) as ranking
from #emp


--fetch duplicate values

with cte
as
(
select  name,salary,deptid ,joiningdate,row_number() over(partition by name,deptid,joiningdate order by salary) as ranking
from #emp
)

select *from cte where ranking>1

--dense_rank

with cte
as
(
select  name,salary,deptid ,joiningdate ,dense_rank() over(order by salary desc) as ranking
from #emp
)

select *from cte 

--order by joining date

with cte
as
(
select  name,salary,deptid ,joiningdate ,dense_rank() over(order by joiningdate desc) as ranking
from #emp
)

select *from cte 

--top 2 highest salary emp

with cte
as
(
select name,salary,deptid ,joiningdate ,dense_rank() over( order by salary desc) as ranking
from #emp
)

select *from cte where ranking in(1,2)


--for each dept find emp with highest salary

with cte
as
(
select name,salary,deptid,joiningdate,DENSE_RANK() over (partition by deptid order by salary desc) as ranking
from #emp
)

select*from cte

--top 2

with cte
as
(
select name,salary,deptid,joiningdate,DENSE_RANK() over (partition by deptid order by salary desc) as ranking
from #emp
)

select*from cte where ranking<=2

--assign row numbers alphabetically by emp name wthin each dept

select name,salary,deptid,joiningdate,row_number() over (partition by deptid order by name asc) as ranking
from #emp

--emp eith highest salary in each dept

with cte
as
(
select name,salary,deptid,joiningdate,DENSE_RANK() over(partition by deptid order by salary) as ranking
from #emp
)

select*from cte where ranking=1