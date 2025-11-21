use B27DB

select*from emp

create procedure uspGetemployees
as
begin
select emp_id,fname,lname from emp 
end

execute uspGetemployees

create procedure uspGetempdetailsByempid
@emp_id int
as
begin
   select*from emp where emp_id=@emp_id
end

execute uspGetempdetailsByempid 4

create procedure uspupdate
@emp_id int
as
begin
    update emp
	set salary=90000
	where emp_id=@emp_id
end

execute uspupdate 6

--multiple parameter
 create procedure uspempdetails
 @fname varchar(50),@lname varchar(50)
 as
 begin
    select *from emp
	where fname=@fname and lname=@lname
 end

 execute uspempdetails 'mugdha','kashid'


 create procedure uspminsalary
 @deptid int,@minsalary int
 as
 begin
    select * from emp
	where salary>@minsalary
	and
	deptid=@deptid
 end

 execute uspminsalary 3,45000


 --output para
 create procedure usptatalemp
 @deptid int,@totalemp int output
 as
 begin
     select @totalemp=count(emp_id) from emp
	 where deptid=@deptid
	 group by deptid
 end

 declare @t int
 execute usptatalemp 2,@totalemp=@t output
 print @t

 create procedure uspGetsalary
 @empid int,@salary int output
 as
 begin
   select @salary=salary from emp
   where emp_id=@empid 
 end

 declare @s int
 execute uspGetsalary 9,@salary=@s output
 print @s

 create procedure uspmixsalary
 @deptid int,@maxsalary int output
 as
 begin
   select @maxsalary=max(salary) from emp
   where deptid=@deptid
 end

 declare @m int
 execute uspmixsalary 2,@maxsalary=@m output
 print @m


 --optional para
 create procedure uspcity
 @location varchar(50)='mumbai'
 as
 begin
 select *from emp 
 where location=@location or location='mumbai'
 end

 execute uspcity 

 create procedure uspdept
 @deptid int =1
 as
 begin
 select *from emp 
 where deptid=@deptid or deptid=1
 end

 execute uspdept

 --return
 create procedure uspcount
 @deptid int 
 as
 begin
 declare @count int
 select @count=count(emp_id) from emp 
 where deptid=@deptid

 return @count
 end

 declare @c int
 execute @c=uspcount 2
 print @c