use B27DB

--stored procedure

create procedure uspGetStudent
as
begin
    select*from studentforeign
end

execute uspGetStudent

--alter
alter procedure uspGetStudent
as
begin 
   select *from studentforeign where city='satara'
end

execute uspGetStudent

--parameter to sp

alter procedure uspGetStudent
@city varchar(50)
as
begin 
   select *from studentforeign where city=@city
end

execute uspGetStudent 'satara'


--multyple parameter to sp

alter procedure uspGetStudent
@city varchar(50),@name varchar(50)
as
begin 
   select *from studentforeign where city=@city and name=@name
end


execute uspGetStudent 'satara' ,'mugdha'


--sp to fetch name by roll number

create procedure uspGetStudentNameByRollno
@rollno int
as
begin
  select name from studentforeign where rollno=@rollno
end

execute uspGetStudentNameByRollno 1

--execute sp with output parameter--imp

alter procedure uspGetStudentNameByRollno
@rollno int,@name varchar(50) output
as
begin
  select @name =name from studentforeign where rollno=@rollno
end

declare @n varchar(50)
execute uspGetStudentNameByRollno 1,@name=@n output
print @n

--execute sp with multiple output parameter--imp

alter procedure uspGetStudentNameByRollno
@rollno int,@name varchar(50) output,@city varchar(50) output
as
begin
  select @name =name ,@city=city from studentforeign where rollno=@rollno
end

declare @n varchar(50),@c varchar(50)
execute uspGetStudentNameByRollno 1,@name=@n output,@city=@c output
print @n+' - '+@c

--return statment in sp
--return statment not used in sp
--we return only int type value
--we can use only one parameter
alter procedure uspGetStudentRollnoByname
@name varchar(50)='mugdha'
as
begin
declare @rollno int
  select @rollno=rollno from studentforeign where name=@name

  return @rollno
end

declare @r int
execute @r= uspGetStudentRollnoByname 'mugdha'
print @r


--optional parameter in sp
--no need to pass optional para while executing sp


create table flipkart
(
id int primary key identity,name varchar(50),color varchar(50),brand varchar(50),
size char(3)
)

insert into flipkart values('shoe 1','red','puma','m'),
('shoe 2','red','puma','m'),
('shoe 3','black','puma','l'),
('shoe 4','yellow','adidas','m'),
('shoe 5','red','adidas','l')

select * from Flipkart

create procedure uspGetProducts
@brand varchar(50), @color varchar(50), @size char(3)
as
begin
	select * from Flipkart where brand = @Brand and color = @Color and size = @Size 
end

execute uspGetProducts

-- using optional parameter

alter procedure uspGetProducts
@brand varchar(50) = null, @color varchar(50) = null, @size char(3) = null
as
begin
	select * from Flipkart where 
	(brand = @Brand or @Brand is null) and 
	(color = @Color or @Color is null) and 
	(size = @Size  or @Size is null)
end

execute uspGetProducts -- it returns all products
execute uspGetProducts @color = 'red' -- returns only red color product
execute uspGetProducts @Color = 'red', @Brand = 'adidas' -- returns adidas red color product


---example
select*from emp

create procedure uspemp
as 
begin
    select*from emp
end

execute uspemp

--alter sp
alter procedure uspemp
as
begin
   select fname,dept_name
   from emp e left join dept d
   on e.deptid =d.dept_id
end

execute uspemp

--using parameter

create procedure uspGetlocation
@location varchar(50)
as
begin
   select *from emp where location=@location
end

execute uspGetlocation 'pune'

--using multiple parameter

create procedure uspGetemailanddeptid
@email varchar (50),@deptid int
as
begin
select*from emp where email=@email and deptid=@deptid
end

execute uspGetemailanddeptid 'rahul.sharma@example.com','2'

--using output para
create procedure uspGetsalaryByName
@name varchar(50),@salary int output
as
begin
    select @salary=salary from emp where fname=@name
end

declare @s int 
execute uspGetsalaryByName 'Amit',@salary=@s output
print @s

--using multiple output para

create procedure uspGetlocationsalary
@emp_id int,@salary int output,@deptid int output
as
begin
   select @salary=salary,@deptid=deptid from emp where emp_id= @emp_id
end

declare @s int,@d int

execute uspGetlocationsalary 4,@salary=@s output,@deptid=@d output
print @s+ '-' + @d


--return

create proc uspGetStudentRollNumberByName 
@Name varchar(50)
as
begin
	declare @empid int 
	select @empid = emp_id from emp where fName = @Name 

	return @empid
end

declare @e int
exec @e=uspGetStudentRollNumberByName 'priya'
print @e
