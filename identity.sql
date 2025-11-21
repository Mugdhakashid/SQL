use B27DB

--using identity
create table identitystud
(
rollno int primary key identity(1,1),
name varchar(50),
city varchar(50)
)

insert into identitystud(name,city) values('rajiv','pune'),('sumit','pune'),('rakesh','mumbai')

select *from identitystud

--can we insert value for identity column explicitly?
--yes

delete from identitystud where rollno=2

insert into identitystud(name,city) values('vishwajeet','pune')

--it give error to give identity explicitly so there are two options

--turn off identity insert to insert explicitly
set identity_insert identitystud on
insert into identitystud(rollno,name,city) values(2,'rajiv','pune')

select *from identitystud

--to autogenetare value using identity
--again we need to trun on
set identity_insert identitystud off

insert into identitystud values('raju','nashik')

select *from identitystud

--delete all records
delete from identitystud
-- if we delete all records in identity then new record inserted has 
--roll no is last recordno+1
--if we insert 5 records and delete then new record no is 5+1=6

insert into identitystud values('rajat','nashik')

select *from identitystud --6 roll no to new record
--this is not good so there is need to use cmd
delete from identitystud
dbcc checkident('identitystud', RESEED, 0)  -- to reset identity column value

insert into identitystud values('rajat','nashik')--not 7 i want 1

select *from identitystud

--session 1
select scope_identity()--1
select @@IDENTITY--1
select IDENT_CURRENT('identitystud')--1

insert into identitystud values('mugdha','satara')

select scope_identity()--2
select @@IDENTITY--2
select IDENT_CURRENT('identitystud')--2

--session 2 another session
select scope_identity()--null
select @@IDENTITY--null
select IDENT_CURRENT('identitystud')--2

--stored procedure has a different scope
create procedure uspCreateStudent
@Name varchar(50), @City varchar(50)
as
begin
	insert into identitystud values (@Name, @City)
end

execute uspCreateStudent 'rakesh', 'pune'

select scope_identity()--null
select @@IDENTITY--3
select IDENT_CURRENT('identitystud')--3