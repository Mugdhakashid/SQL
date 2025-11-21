use B27DB

--aggregate functions

select *from studentforeign

select count(1) from studentforeign

select min(fees) from studentforeign
select max(fees) from studentforeign
select sum(fees) from studentforeign
select avg(fees) from studentforeign

--string related functions

declare @name varchar(50)='vishal'

print len(@name)
print upper(@name)

set @name='mugdha kashid'
print len(@name)---13

print lower(@name)--mugdha kashid

print reverse(@name)--dihsak ahdgum

print replace(@name,'mugdha','mayur')

select name,len(name) as length ,upper(name) as nameinupper,lower(name) as nameinlower 
from studentforeign

declare @name1 varchar(50)='mugdha kashid'
print left(@name1,6)

print right(@name1,6)

declare @name2 varchar(50)='   mugdha     '
print ltrim(@name2)--remove left space

print rtrim(@name2)--remove right space

print trim(@name2)--remove both side space

--ascii()

print ascii('A')--65
print ascii('a')--97
print ascii(0)--48
print ascii(' ')--32

--char()
print char(65)--A
print char(49)--1
print char(100)--d

--replicate()-copy 

print replicate('vikul',5)--5times vikul

print replicate('*',8)+'78'--********78 ex adhar no

print replicate('*',8)+'3474'--********3474

--space()
print 'A'+ space(50) +'B'

print 'mugdha' +space(50)+ 'kashid'

--stuff()
    --to create stuff mobile or email

	declare @email varchar(100) ='mugdhakashid@gmai.com'
	print @email
	print stuff(@email,3,5,'****')--mu****ashid@gmai.com
	print stuff(@email,2,10,'****')--m****d@gmai.com
	print stuff('7410180770',1,8,'XXXXX')

--charindex()
declare @email1 varchar(100) ='mugdhakashid@gmai.com'

print charindex('m',@email1)--1
print charindex('@',@email1)--13 if 0 then not present

--patindex()
--pattern index
declare @email2 varchar(100) ='mugdhakashid@gmai.com'

print patindex('%m%',@email2)
print patindex('%k%',@email2)
print patindex('%[0-9]%',@email2)


--substring()
declare @email3 varchar(100) ='mugdhakashid@gmail.com'

print substring(@email3,1,6)
print substring (@email3,13,21)
print substring(@email3,1,charindex('@',@email3))--mugdhakashid@


print substring(@email3,1,charindex('@',@email3)-1)--mugdhakashid


print substring(@email3,charindex('@',@email3)+1,len(@email3)-charindex('@',@email3))--gmail.com

declare @space varchar(50)='mu gdha'

print charindex(' ',@space )



--example

declare @string varchar(50)='hello world'

print len(@string)--11

print upper(@string)--HELLO WORLD

print lower(@string)--hello world

print reverse(@string)--dlrow olleh

print replace(@string,'world','mugdha')--hello mugdha

print left(@string,6)--hello 

print right(@string,6)--world

set @string ='   hello world     '
print ltrim(@string)

print rtrim(@string)

print trim(@string)

print ascii(8)--56
print char(56)--8
print ascii('$')--36
print char(36)

print replicate('*',8)+'78'--********78
print replicate('mugdha',2)--mugdhamugdha

print 'mugdha'+space(10)+'kashid'

declare @mobile varchar(50) ='7410180770'
print stuff(@mobile,1,8,'*****')--*****70

declare @var varchar(50)='i love programming'
print charindex('p',@var)--8

print charindex(' ',@var)--2

print patindex('%z%',@var)--0 no present

print patindex('%l%',@var)--3

print substring(@var,1,6)--i love

print substring (@var,charindex('p',@var),len(@var)-charindex(' ',@var))--programming


--substring example

create table #person
(
id int primary key identity,
name varchar(50),
email varchar(50)
)

insert into #person values('shital','s@s@gmail.com'),('sonu','s@s1@rediffemail.com'),('mugdha','m@m@gmail.com'),('ranjeet','r@r@hotmail.com')

select*from #person

select substring(email,charindex('@',email)+2,len(email)-charindex('@',email))
from #person 

--count
select count(id) as total
from #person 
group by substring(email,charindex('@',email)+2,len(email)-charindex('@',email))

--mathamatical function

print abs(-12)--12

print power(2,2)--4

print sqrt(4)--3

print square(9)--81
print square(27)--729

print ceiling(55.98)--56 --upper value
print ceiling(-14.5)--14

print floor(55.98)--55--lower value
print floor(-14.5)--15

--round()
--3 argu
--input no,no of digits to round,truncation(default value 0)
print round(6.899,2)--6.900
print round(123.578,2)--123.580
print round(123.578,2,1)--123.570
print round(123.578,-1,0)--(-)left size round 120.000

print round(456.891,-2,1)--400.000
print round (256.678,2)--256.680
print round (256.678,2,1)--256.670

select*from emp
select abs(salary) from emp

select ceiling (sqrt(salary)) from emp

--type conversion functions

--cast

declare @num1 int =10
declare @num2 int =20
print @num1+@num2

print cast(@num1 as varchar(2))+cast(@num2 as varchar(2))--1020

--convert ()fun takes 3argu
--3rd para is style which is optional

print convert(varchar(5),@num1)+convert(varchar(5),@num2)--1020

select rollno from studentforeign

select 'v#'+cast(rollno as varchar(2)) from studentforeign

declare @n1 varchar(50)='mugdha'
declare @no int =2
print @n1 +cast(@no as varchar(2))

print @n1 +convert(varchar(2),@no)
