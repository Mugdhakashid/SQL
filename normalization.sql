create database B27DB2

use B27DB2

--normalization

--1 NF
--there shoud not comma separeted values
--every value should be automic
create table person1(id int primary key ,name varchar(50),gender varchar(10))

insert into person1 values(1,'amit','M'),(2,'akshad','M'),(3,'ankita','F'),(4,'mugdha','F')

select *from person1

--2 NF

drop table person1

create table medicalSuggestion
(
id int primary key,
suggestedfood varchar(50),
followupdate date
)

insert into medicalSuggestion values(1,'kaju','01/12/2026'),
(2,'badam','01/01/2026')

create table person1
(
id int primary key ,
name varchar(50),
medicalid int foreign key references person1(id)
)

insert into person1 values(1,'amit',1),
(2,'akshad',1),
(3,'anuj',2)

select *from medicalSuggestion
select*from person1

--3NF
--here in medicalsuggestion table totalcharges int,installmentamount int,totalinstallment int 
--are not fully dependent on primary key so removed it

drop table person1
drop table medicalSuggestion

create table medicalSuggestion
(
id int primary key,
suggestedfood varchar(50),
followupdate date,
totalcharges int,
installmentamount int,
totalinstallment int

)

insert into medicalSuggestion values(1,'kaju','01/12/2026',20000,10000,2),
(2,'badam','01/01/2026',45000,15000,3)

create table person1
(
id int primary key ,
name varchar(50),
medicalid int foreign key references person1(id)
)

insert into person1 values(1,'amit',1),
(2,'akshad',1),
(3,'anuj',2)


select *from medicalSuggestion
select*from person1