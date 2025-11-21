use B27DB

--derived table

select *from studentforeign
select *from trainer

select t.trainername,count(s.rollno) as total
from studentforeign s right join trainer t
on s.Trainerid=t.ID
group by t.trainername

--using temporary table
select trainername,count(rollno) as total into #temp
from studentforeign s right join trainer t
on s.TrainerId=t.ID
group by trainername

select *from #temp where total>=3

--using table variable

declare @student table(trainername varchar(50),total int)

insert into @student 
select t.trainername,count(s.rollno) as total
from studentforeign s right join trainer t
on s.TrainerId=t.ID
group by t.trainername

select *from @student where total>=3

--using derived table
select *from
(select trainername,count(rollno) as total
from studentforeign s right join trainer t
on s.TrainerId=t.ID
group by trainername)as trainerdata
where total>=3


--using cte

;with cte
as
(
select t.trainername,count(s.rollno) as total
from studentforeign s right join trainer t
on s.TrainerId=t.ID
group by t.trainername
)

select *from cte

;with studentcte(name,Totalstudents)
as
(
select t.trainername,count(s.rollno) as total
from studentforeign s right join trainer t
on s.TrainerId=t.ID
group by t.trainername
)

select *from studentcte where Totalstudents>=3

--cte with recursion
--recurssive cte means a cte using itself


select * from empself

;with cte 
as
(
select Id, Name, ManagerId, 1 as Level from empself where ManagerId is NULL
union all
select e.Id, e.Name, e.ManagerId, (cte.Level + 1) as Level from empself e join cte on e.ManagerId = cte.Id
)

select * from cte


--example on derived table and cte
select *from emp
select *from dept

--select highest salary emp from each dept
select *from
(
select d.dept_name,max(e.salary) as highestsalary
from emp e full join dept d
on e.deptid=d.dept_id
group by d.dept_name
) as highestsalarydata

-- display avg salary per deptand show only dept where avg salary >50000
select *from 
(
select d.dept_name,avg(e.salary) as avgsalary
from emp e full join dept d
on e.deptid=d.dept_id
group by d.dept_name
having avg(e.salary)>50000
) as avgdata

--find emp who earn more than avg salary of dept
select *from 
(
select e.fname,avg(e.salary) as avgsalary
from emp e full join dept d
on e.deptid=d.dept_id
group by d.dept_name
having  avg(e.salary)<e.salary
) as avgdata

--count of emp in each city

select *from
(
select e.location,count(emp_id) as total
from emp e left join dept d
on e.deptid=d.dept_id
group by e.location
) as empcount


--dept have more than 3 emp

select *from
(
select d.dept_name,count(emp_id) as total
from emp e left join dept d
on e.deptid=d.dept_id
group by d.dept_name
having count(emp_id)>3
) as deptcount

--second highest salary

select *from
(
select max(salary) as maxsalary from emp 
where salary<(select max(salary) from emp)
) as secondhighestsalary

--cte

;with avgcte(dept_name,avgsalary)
as
(
select d.dept_name,avg(e.salary) as avgsalary
from emp e left join dept d
on e.deptid=d.dept_id
group by d.dept_name
)

select *from avgcte

;with stucte(id,name)
as
(
select e.emp_id,e.fname
from emp e full join dept d
on e.deptid=d.dept_id
where e.salary>60000
)

select *from stucte

;with cte(location,total)
as
(
select e.location,count(emp_id) as total
from emp e left join dept d
on e.deptid=d.dept_id
group by e.location
)

select *from cte


--3 highest
;with thirdhighestcte 
as
(
select max(salary) as maxsalary from emp 
where salary<(select max(salary) from emp where salary<(select max(salary)from emp))
)

select *from thirdhighestcte

--cet with recursion
;WITH NumbersCTE AS (
    SELECT 1 AS num       -- Anchor part: starting point
    UNION ALL
    SELECT num + 1        -- Recursive part: increment by 1
    FROM NumbersCTE
    WHERE num < 10        -- Stop when num reaches 10
)
SELECT * FROM NumbersCTE;
