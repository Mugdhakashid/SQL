use B27DB
--date in sql

--date
--date,year,month,day,time,hour,minute,second,second precision,offset,weekend
--day of year,quarter

--function to get current date time

select getdate()--2025-10-01 08:36:53.357
select CURRENT_TIMESTAMP--2025-10-01 08:38:29.047
select SYSDATETIMEOFFSET()--2025-10-01 08:39:01.5619142 +05:30
select GETUTCDATE()--2025-10-01 03:09:56.507
select SYSUTCDATETIME()--2025-10-01 03:10:42.9443932

--date related datatype
--date

declare @dob date=getdate()
print @dob--2025-10-01

--time
declare @time time=getdate()
print @time--08:47:28.2933333

--smalldatetime--milisecond not given 
declare @smalldatetime smalldatetime =getdate()
print @smalldatetime--Oct  1 2025  8:52AM

--datetime--milisecond is given with 3 digit
declare @datetime datetime=getdate()
print @datetime

--datetime--milisecond is given with 7 digit
declare @datetime2 datetime2=getdate()
print @datetime2--2025-10-01 08:54:39.8600000

set @datetime2 =sysdatetime()
print @datetime2--2025-10-01 08:56:50.5890927

declare @datetimeoffset datetimeoffset =sysdatetimeoffset()
print @datetimeoffset--2025-10-01 09:03:52.7731661 +05:30

--few more date function

--isdate
select isdate('01/01/1990')--1 1 means valid
select isdate('31/02/2025')--0 means not valid

--day()

declare @today datetime2=sysdatetime()
select day(@today)--1

--month()
select month(@today)--10

--year()
select year(@today)--2025

--datename()
--return gievn date part from input date

declare @today1 datetime2=sysdatetime()

print datename(day,@today1)--1
print datename(month,@today1)--octamber
print datename(year,@today1)--2025
print datename(dayofyear,@today1)--274
print datename(weekday,@today1)--wednesday
print datename(quarter,@today1)--4
print datename(hour,@today1)--9

--datepart()
--return gievn date part from input date but 
--it returns int value

print datepart(day,@today1)--1
print datepart(month,@today1)--10
print datepart(year,@today1)--2025
print datepart(dayofyear,@today1)--274
print datepart(weekday,@today1)--4
print datepart(quarter,@today1)--4
print datepart(hour,@today1)--9

--prove datename() return varchar
print datename(day,getdate())+datename(day,getdate())--11
--datepart return int
print datepart(day,getdate())+datename(day,getdate())--2

--dateadd()-use to add date part to input date
declare @today3 date=getdate()

print dateadd(day,3,@today3)--2025-10-04

print dateadd(month,4,@today3)--2026-02-01

print dateadd(day,-7,@today3)--2025-09-24 privious

--datediff()
--finds differnce bet dates 
declare @dob1 date='2025-09-16'
declare @dob2 date =getdate()--2025-10-01

print datediff(day,@dob1,@dob2)--15

print datediff(month,@dob1,@dob2)--1

print datediff(day,'2025-09-01','2025-09-30')--29

print datediff(month,'2025-09-01','2025-09-30')--0

print datediff(day,'2025-12-31','2026-01-01')--1

--example
declare @date2 date =getdate()
print @date2

declare @yesterday date='2025-09-30'
print isdate('2025-09-30')--1

print day(@yesterday)--30
print month(@yesterday)--9
print year(@yesterday)--2025
print datename(weekday,getdate())--wed
print datename(dayofyear,getdate())--274

print datepart(weekday,getdate())--4

print dateadd(day,3,getdate())--Oct  4 2025  6:52PM

print datediff(year,'2003-07-22','2025-10-01')--22

--from parts function

select datefromparts(2025,10,3)--2025-10-03
select timefromparts(8,37,25,456,5)--08:37:25.00456
select timefromparts(8,37,25,456,3)--08:37:25.456
select smalldatetimefromparts(2025,3,10,12,35)--2025-03-10 12:35:00
select datetimefromparts(2025,10,3,8,12,25,562)--2025-10-03 08:12:25.563
select datetime2fromparts(2025,10,3,8,12,35,12345,5)--2025-10-03 08:12:35.12345
select datetimeoffsetfromparts(2025,10,3,8,12,35,456,5,30,3)--2025-10-03 08:12:35.456 +05:30


--deterministic function
select square(2)--4
select sqrt(25)--5

--non deterministic function

select rand()--0.704753401340513
select rand()--0.804803235971985
select rand()--0.0728827520581082

select getdate()--2025-10-03 08:51:32.903
select CURRENT_TIMESTAMP--2025-10-03 08:51:59.740

--we can convert rand() fun to deterministic fun
--by providing seed value

select rand(10)--0.713759689954247
select rand(10)--0.713759689954247
select rand(10)--0.713759689954247

--retrive random value bet 1 to 100

select floor(rand()*100)--59
select floor(rand()*100)--85

declare @start int=1
while(@start<=10)
begin
     print floor(rand()*100)
	 set @start=@start+1
end


declare @start1 int=0
while(@start1<=10)
begin
     print floor(rand()*1000)
	 set @start1=@start1+1
end

