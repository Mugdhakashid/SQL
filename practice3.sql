use practice

create table dept(id int primary key,
dept_name varchar(50))

insert into dept values(1,'HR'),(2,'IT'),(3,'FINANCE'),(4,'MARKETING'),(5,'SALES')

create table projects(projId int primary key identity(1,1),
projName varchar (50) unique not null,
dept_id int foreign key references dept(id) on delete set null)

insert into projects values('abc',1),('lmn',3),('pqr',2),('xyz',2),('uvw',5)
--identity
insert into projects values('def',1),('klm',3)

delete from projects where projId=5
--set manually
set identity_insert projects on

insert into projects(projId,projName,dept_id) values(5,'uvw',1)

set identity_insert projects off

insert into projects values('ijk',2)

delete from projects

dbcc checkident('projects',reseed,0)

insert into projects values('abc',1),('lmn',3),('pqr',2),('xyz',2),('uvw',5)

select SCOPE_IDENTITY()
select @@IDENTITY
select IDENT_CURRENT('project')

alter table dept
alter column  id  int not null

select*from dept
select*from projects

delete from projects  where projId=3--it is possible

delete from dept where dept_name='marketing'

delete from dept where dept_name='hr'

backup database practice to disk='C:\Users\mugdh\OneDrive\Desktop\DB_Bakup\practicebk'

select*from employee

alter table employee
add joiningdate date 

alter table employee
add constraint df_date default getdate() for joiningdate 

alter table employee
add constraint df_city default 'mumbai' for city

insert into employee values(6,'mugdha','kashid',null,90000,null)

select *from employee

select *from employee
where monthalysalary>40000

select *from employee
where fname like 's%'

select *from employee
where city in('pune','mumbai')

select *from employee
order by monthalysalary desc

use B27DB

select*from emp
select*from dept

select deptid,count(emp_id) from emp
group by deptid

select deptid, avg(salary) from emp 
group by deptid

select deptid,count(emp_id) from emp
group by deptid
having count(emp_id)>2

select deptid,max(salary) from emp
group by deptid

select sum(salary) from emp
where deptid=2

select max(salary) from emp 

select emp_id from emp
where salary>(select avg(salary) from emp)

select emp_id, fname ,lname from emp 
where deptid=(select deptid from emp where fname='sneha' )

select *from emp 
where salary =(select min(salary) from emp )

select dept_id,dept_name from dept
where dept_id  not in (select distinct deptid from emp )

select dept_id,dept_name
from emp e right join dept d
on e.deptid=d.dept_id
where deptid is null

create view vwemployee
as
select emp_id,fname,lname from emp

select*from unionstud
select *from unionstud2

select rollno,name from unionstud
union all
select rollno,name from unionstud2


select rollno,name from unionstud
union 
select rollno,name from unionstud2

select rollno,name from unionstud
intersect
select rollno,name from unionstud2

select rollno,name from unionstud
except
select rollno,name from unionstud2

select rollno,name,email,null as city from unionstud
union all
select rollno,name,null as email,city from unionstud2


select emp_id,fname,dept_name
from emp e inner join dept d
on e.deptid=d.dept_id

select emp_id,fname,dept_name
from emp e left join dept d
on e.deptid=d.dept_id

select emp_id,fname,dept_name
from emp e right join dept d
on e.deptid=d.dept_id

select emp_id,fname,dept_name
from emp e full join dept d
on e.deptid=d.dept_id

select emp_id,fname,dept_name
from emp e cross join dept d


select emp_id,fname,dept_name
from emp e left join dept d
on e.deptid=d.dept_id
where dept_name is null

select dept_name,count(emp_id)
from emp e left join dept d
on e.deptid=d.dept_id
group by dept_name

select emp_id,fname 
from emp e left join dept d
on e.deptid=d.dept_id
where salary>50000

select e.fname,e.salary,d.dept_name
from emp e inner join dept d
on e.deptid=d.dept_id
where d.dept_name='it'

use B27DB

select *from empself

select e.name as employeename,m.name as managername
from empself e inner join empself m
on e.managerid=m.id

select m.name as managername ,count(e.id) as total
from empself e join empself m
on e.managerid=m.id
group by m.name

select e.name
from empself e  left join  empself m
on e.managerid=m.id
where m.name is null


select *from trainer
select*from studentforeign

--student name|trainername
select rollno,name,trainername
from studentforeign s inner join trainer t
on s.TrainerId=t.id

select rollno,name,trainername
from trainer t left join studentforeign s 
on s.TrainerId=t.id


select rollno,name,trainername
from trainer t right join studentforeign s 
on s.TrainerId=t.id


select rollno,name,trainername
from trainer t inner join studentforeign s 
on s.TrainerId=t.id
where trainername='vikul'


select trainername,count(rollno) as studentAssign
from trainer t left join studentforeign s 
on s.TrainerId=t.id
group by trainername

select rollno,name,trainername
from studentforeign s left join trainer t
on s.TrainerId=t.ID
where trainername is null


select rollno,name,trainername
from studentforeign s right join trainer t
on s.TrainerId=t.ID
where rollno  is null


select rollno,name,trainername
from studentforeign s left join trainer t
on s.TrainerId=t.ID
where rollno is null and trainername is null

create procedure uspinsert
as
begin
    insert into trainer values(5,'ranjeet',2,589)
end

execute uspinsert

select*from trainer

create procedure uspgetstudent1
@city varchar(50)
as
begin
   select*from studentforeign where city=@city
end

execute uspGetStudent1 'pune'


create procedure uspgetstudentbytarinerid
@trainer_id int
as
begin
    select *from studentforeign
	where TrainerId=@trainer_id
end

execute uspgetstudentbytarinerid 2

create procedure uspgetstudentoutput
@trainerid int,@count int output
as
begin
   select @count= count(rollno) from studentforeign
   where TrainerId=@trainerid
end

declare @c int
execute uspgetstudentoutput 2,@count=@c output
print @c

