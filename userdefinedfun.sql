use B27DB

--user defined functions

--scalar function

create function fn_cube()
returns int 
as
begin
    return 2*2*2;
end


select dbo.fn_cube()--8

--parameter to fun
alter function fn_cube(@num int)
returns int 
as
begin
    return @num*@num*@num;
end

select dbo.fn_cube(2)--8

select dbo.fn_cube(5)--125
select dbo.fn_cube(20)--8000

--calculate age by given age
create function fn_age(@dob date)
returns varchar(200)
as
begin

  declare @today date=getdate()

  declare @year int

  select @year =datediff(year,@dob,@today) 

  return cast(@year as varchar(5))+ 'years'
end

select dbo.fn_age('2003/07/22')--22 years
select dbo.fn_age('2008/05/06')--17years


--calculate month by given age
alter function fn_age(@dob date)
returns varchar(200)
as
begin

  declare @today date=getdate()

  declare @year int
  declare @months int

  select @year =datediff(year,@dob,@today) 
  select @months =datediff(month,@dob,@today) 

  return cast(@year as varchar(5))+''+ 'year' +''+cast(@months as varchar(5))+''+'months'
end

select dbo.fn_age('2003/07/22')--22 yaers 267 months


alter function fn_age(@dob date)
returns varchar(200)
as
begin

  declare @today date=getdate(),@tempdate date=@dob

  declare @year int
  declare @months int

  select @year =datediff(year,@tempdate,@today) 
  set @tempdate=dateadd(year,@year,@tempdate)

  select @months =datediff(month,@tempdate,@today) 
  return cast(@year as varchar(5))+''+ 'year' +''+cast(@months as varchar(5))+''+'months'
end

select dbo.fn_age('2003/07/22')--22year3months
select dbo.fn_age('2018/12/29')--7year-2months


alter function fn_age(@dob date)
returns varchar(200)
as
begin

  declare @today date=getdate(),@tempdate date=@dob

  declare @year int
  declare @months int

  select @year =datediff(year,@tempdate,@today) -
  (case when month(@dob)>month(@today)then 1 else 0 end)
  set @tempdate=dateadd(year,@year,@tempdate)

  select @months =datediff(month,@tempdate,@today) 
  return cast(@year as varchar(5))+''+ 'year' +''+cast(@months as varchar(5))+''+'months'
end

select dbo.fn_age('2003/07/22')--22year3months
select dbo.fn_age('2018/12/29')--6 yaers 10 months

--calculate days

alter function fn_age(@dob date)
returns varchar(200)
as
begin

  declare @today date=getdate(),@tempdate date=@dob

  declare @year int
  declare @months int
  declare @days int

  select @year =datediff(year,@tempdate,@today) -
  (case when month(@dob)>month(@today)then 1 else 0 end)
  set @tempdate=dateadd(year,@year,@tempdate)

  select @months =datediff(month,@tempdate,@today) 
  set @tempdate=dateadd(month,@months,@tempdate)

  set @days =datediff(day,@tempdate,@today)

  return cast(@year as varchar(5))+''+ 'year' +''+cast(@months as varchar(5))+''+'months'+cast(@days as varchar(5))+''+'days'
end

select dbo.fn_age('2003/07/22')--22year3months-18days
select dbo.fn_age('2018/12/29')--6 yaers 10 months-25days


--second final


alter function fn_age(@dob date)
returns varchar(200)
as
begin

  declare @today date=getdate(),@tempdate date=@dob

  declare @year int
  declare @months int
  declare @days int

  select @year =datediff(year,@tempdate,@today) -
  (case when month(@dob)>month(@today)then 1 else 0 end)
  set @tempdate=dateadd(year,@year,@tempdate)

  select @months =datediff(month,@tempdate,@today)-
  (case when day(@tempdate)>day(@today) then 1 else 0 end)

  set @tempdate=dateadd(month,@months,@tempdate)

  set @days =datediff(day,@tempdate,@today)

  return cast(@year as varchar(5))+''+ 'year' +''+cast(@months as varchar(5))+''+'months'+cast(@days as varchar(5))+''+'days'
end

select dbo.fn_age('2003/07/22')--22year2months12days
select dbo.fn_age('2018/12/29')--6 yaers 9 months5days

select dbo.fn_age('2000/10/5')--25 yaers -1 months29days


--final

alter function fn_age(@dob date)
returns varchar(200)
as
begin

  declare @today date=getdate(),@tempdate date=@dob

  declare @year int
  declare @months int
  declare @days int

  select @year =datediff(year,@tempdate,@today) -
  (case when (month(@dob)>month(@today)) or 
  (month(@dob)=month(@today) and day(@tempdate)>day(@today) ) then 1 else 0 end)

  set @tempdate=dateadd(year,@year,@tempdate)

  select @months =datediff(month,@tempdate,@today)-
  (case when day(@tempdate)>day(@today) then 1 else 0 end)

  set @tempdate=dateadd(month,@months,@tempdate)

  set @days =datediff(day,@tempdate,@today)

  return cast(@year as varchar(5))+''+ 'year' +''+cast(@months as varchar(5))+''+'months'+cast(@days as varchar(5))+''+'days'
end

select dbo.fn_age('2003/07/22')--22year2months12days
select dbo.fn_age('2018/12/29')--6 yaers 9 months5days

select dbo.fn_age('2000/10/5')--24years11months29days

--example

create table #student
(
name varchar(50),
dateofbirth date
)

insert into #student values('amit','07/11/2002'),('vishal','05/29/2004'),
('anuj','12/23/1996')

select name,dateofbirth ,dbo.fn_age(dateofbirth) as age from #student

--inline table valued function
--it does not have body(begin-end)
--it does not change schema

create function fnstudent()
returns table
as
return(select *from studentforeign)

select *from fnstudent()

--multi statement table valued fuction
--inline table valued fun only return all table 
--to return columns and rows we usse this
--it control schema of table

create function fnstudentmulti()
returns @student table (rollno int,name varchar(50),city varchar(50))
as
begin
     insert into @student
     select rollno,name,city from studentforeign

	 return
end

select *from fnstudentmulti()

--inline is faster than multi

--use of fun in constraint
drop table #student
create table #student
(
name varchar(50),
dob date check(datediff(year,dob,getdate())>18)
)

insert into #student values('amit','2000/06/12')

insert into #student values('anuj','2009/06/12')--insert fail




--using function

create function fn_ageEligibility(@dob date)
returns bit
as
begin
    declare @year int
   declare @Isallowed bit
   select @year=datediff(year,@dob,getdate())
   
   if(@year>25)
     set @Isallowed=1
	else
	   set @Isallowed=0

   return @Isallowed
   
end

create table #student
(
name varchar(50),
dob date
)

alter table #student
add constraint ch_age check(dbo.fn_ageEligibility(dob)=1)

insert into #student values('amit','2000/06/12')

insert into #student values('anuj','2009/06/12')--insert fail


--sp vs function

create procedure uspsample
as
begin
select *from tablenahihai
end

execute uspsample

create function fn_sample()
return table
as 
return(select *from tablenahihai)