create database practidentity

use practidentity

create table  info
(
id int primary key identity(1,1),
name varchar(50),
age int,
gender varchar(50),
Ispresent bit
)

insert into info values('mugdha',23,'female',1),('mayur',17,'male',1),('anuradha',12,'female',0),('aditya',10,'male',0),('indrayani',27,'female',1)
select*from info

delete from info where id=4

insert into info values('shambhu',18,'male',1)

select*from info
--there id 4 is mising so to insert it explicityl
--turn of indentity insert
set identity_insert info on

insert into info(id,name,age,gender,Ispresent) values(4,'aditya',10,'male',0)
select*from info
 
 --turn on identity insert
set identity_insert info off

insert into info values('ridhhesh',2,'male',1)

select*from info

select scope_identity()--7
select @@IDENTITY--7
select IDENT_CURRENT('info')--7












