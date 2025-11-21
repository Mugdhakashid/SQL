use B27DB

--age by dob
alter function fn_agee(@dob date)
returns varchar(200)
as
begin
   declare @today date=getdate()
  declare @year int
  select  @year=datediff(year,@dob,@today)
  return cast(@year as varchar(5))+''+'years'
end

select dbo.fn_agee('2003/07/22')--22years

--fullname
alter function fn_fullname(@fname varchar(50),@lname varchar(50))
returns varchar(200)
as
begin
  declare @fullname varchar(200);
  set @fullname=@fname+' '+@lname;
  return 'fullname-'+@fullname;
end

select dbo.fn_fullname('mugdha','kashid')--fullname-mugdha kashid

--sqaure
create function fn_square(@num int)
returns int
as
begin
   return @num*@num;
end

select dbo.fn_square(2)--4

--table valued function

--return emp from given city

select *from emp

create function fn_city(@location varchar(50))
returns @emp table (emp_id int,fname varchar(50),lname varchar(50))
as
begin
   insert into @emp
   select emp_id,fname,lname from emp
   where location=@location

   return
end

select *from fn_city('satara')

--retun emp by salary >given amount

create function fn_gtsalary(@input int)
returns @emp table (emp_id int,fname varchar(50),lname varchar(50),salary int)
as
begin
   insert into @emp
   select emp_id,fname,lname,salary from emp
   where salary >@input

   return
end

select *from fn_gtsalary(50000)

--emp of that dept

create function fn_emp(@deptid int)
returns @emp table (emp_id int,fname varchar(50),lname varchar(50))
as
begin
   insert into @emp
   select emp_id,fname,lname from emp
   where deptid=@deptid

   return
end

select *from fn_emp(2)


--return dept that have more than 3 emp

create function fn_dept()
returns @temp table (emp_id int,deptid int)
as
begin
   insert into @temp
   select deptid,count(emp_id) as total from emp
   group by deptid
   having count(emp_id)>3

   return
end

select *from fn_dept()

--increase salary by 10%
create function fn_salary()
returns @emp table (emp_id int,fname varchar(50),lname varchar(50),salary int)
as
begin
insert into @emp
  select emp_id ,fname ,lname,salary from emp
  where salary=salary*0.10

  return
end

select *from fn_salary()

--deptname for deptid
create function fn_deptname(@deptid int)
returns @dept table(dept_id int,dept_name varchar(50))
as
begin
   insert into @dept
   select dept_id,dept_name
   from dept
   where dept_id=@deptid

   return
end

select *from fn_deptname(2)

select*from studentforeign
select*from trainer

create function fn_trainer(@city varchar(50))
returns @temp table(trainername varchar(50),city varchar(50) ,total_student int)
as
begin 
insert into @temp
select t.name as name,count(s.rollno) as total
from studentforeign s join trainer t
on s.trainerid=t.id
where city=@city
group by t.name
return
end

--built in function

declare @today date=getdate()
print @today--2025-10-05

--length of fname
select emp_id,fname,len(fname) as length from emp

--uppercase and lowercase
select emp_id,upper(fname) as fname,upper(lname) as lname from emp

--replace null values
select emp_id,fname,lname, isnull(deptid,'0') as deptid
from emp

select cast(salary as varchar(50)) from emp

select left(fname,3),right(lname,3) from emp

select substring(fname,2,4) as fname from emp

select replace(fname,'a','@') as name from emp

