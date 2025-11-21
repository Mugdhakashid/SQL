use B27DB
---select into command

select *from studentforeign

--copy records into a temporary table

create table #temp
(name varchar(50),city varchar(50),trainerid int)

insert into #temp 
select name,city,trainerid from studentforeign

select *from #temp

--copy using select into command

drop table #temp

select name,city,trainerid into #temp
from studentforeign

select*from #temp

select name ,city,trainerid into studentbackup 
from studentforeign

--create table schema only without copying records

select name,city into #sample 
from studentforeign where 1<>1--0 rows effected
--table created but record not copying


select name,city into #sample1 
from studentforeign where 'amit'<>'amit'

--take a table backup in defferent database

select name,city into school.dbo.sample 
from studentforeign 

use school

select *from sample

--create a table without using create command
--ans is by using select into command

select *from emp

select emp_id,fname,lname,location,email into emp_deatils 
from emp where 1<>1

select emp_id,fname,lname,location,email into school.dbo.empoyee_details
from emp 

use school

select *from empoyee_details