use B27DB

select id,name,managerid from empself

---query to fetch emp name|manager name

select e.name as employeename ,m.name as managername
from empself e left join empself m
on e.managerid=m.id

--replace null values

--using isnull()

select e.name as employeename ,isnull(m.name,'no manager') as managername
from empself e left join empself m
on e.managerid=m.id


--local temporary table

--session 2

use B27DB

create table #student
(
rollno int ,
name varchar(50)
)

insert into #student values(1,'vishal'),(2,'mahesh')

select*from #student

--global temporary table

use B27DB

create table ##student
(
rollno int ,
name varchar(50)
)

insert into ##student values(1,'vishal'),(2,'mahesh')

select*from ##student



