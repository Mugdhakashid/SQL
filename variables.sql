use B27DB

--variable
select*from studentforeign

declare @rollno int = 6

select*from studentforeign where rollno=@rollno

update studentforeign 
set name='shita'
where rollno=@rollno

set @rollno  =3

select *from studentforeign where rollno=@rollno

declare @name varchar(50)='a'
select *from studentforeign 
where name like '%'+@name+'%'

--conditional statement

declare @name varchar(50)

select*from studentforeign

if exists (select name from studentforeign where name='aditya')
     print 'aditya is already exist in table'
else
     print 'student not exist'

if not exists (select name from studentforeign where name='aditya')
    begin
	   insert into studentforeign values(8,'aditya','satara',2)
	   print 'student inserted sucessfully'
	   end
else 
      begin
	      print 'student insertion failed'
        end

select*from studentforeign


declare @num1 int=10
declare @num2 int =10

if(@num1=@num2)
   print 'equal'
else
   print 'not equal'



 --loops in sql

declare @start int =1--initialization
 while(@start <=5)
 begin
     print @start
	set @start=@start+1
end


declare @mult int =2--initialization
 while(@mult <=20)
 begin
     print @mult
	set @mult=@mult+2
end

create table dummyproduct
(
id int ,
name varchar(500),
description varchar(2000)
)
declare @counter int

while(@counter<=20000)
  begin
      insert into dummyproduct values(@counter,'productname'+cast(@counter varchar(50)))

	  set @counter=@counter+1
	end

--case statement

declare @month int=2

select case
   when @month=1 then 'jan'
   when @month=2 then 'feb'
   when @month=3 then 'mar'
   when @month=4 then 'april'
   when @month=5 then 'may'
   when @month=6 then 'jun'
   when @month=7 then 'jul'
   when @month=8 then 'aug'
   when @month=9 then 'sep'
   when @month=10 then 'oct'
   when @month=11 then 'nov'
   when @month=12 then 'dec'
   else 'invalid month'
   end
   


 --if 
 declare @num int=20

 if (@num%2=0)
   print'number is even'
else
   print'number is odd'


--while loop

declare @n1 int =2

while(@n1<=20)
  begin
     print @n1
	 set @n1=@n1+2
   end

declare @multy int=5

while(@multy<=50)
begin
    print @multy
	set @multy=@multy+5
end

--case

declare @day int=4
select case 
    when @day=1 then 'sun'
	when @day=2 then 'mon'
	when @day=3 then 'tue'
	when @day=4 then 'wed'
	when @day=5 then 'thur'
	when @day=6 then 'fri'
	when @day=7 then 'sat'
	else 'invalid day'
	end