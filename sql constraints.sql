use B27DB

create table student2
(
rollnumber int,
name varchar(50),
gender varchar(50),
age int,
city varchar(50),
mobile int,
email varchar(50)
)

insert into student2 values(12,'vishal','male',25,'pune',123,'v@v.com'),
(1,'vivek','male',32,'mumbai',456,'vi@v.com'),
(3,'snehal','female',27,'mumbai',111,'s@s.com'),
(4,'shital','female',28,'mumbai',222,'s1@s.com'),
(7,'ankit','male',33,'pune',333,'a@a.com')

select*from student2
--null values
insert into student2 values(8,'vishwa','male',25,'pune',null,'a@a.com')
delete from student2 
where rollnumber=8

--name is mandatory
--name cannot be null

alter table student2
alter column name varchar(50) not null

--give error because there is null name
--insert into student2 values(8,null,'male',25,'pune',444,'a@a.com')

--primary key constraint
select*from student2

alter table student2
alter column rollnumber int  not null

alter table student2
add constraint pk_rollnumber primary key(rollnumber)

--unique key
alter table student2
add constraint uk_mobile unique (mobile)

--error
insert into student2 values(14,'abc','male',26,'pune',333,'a@a.com')

alter table student2
add constraint uk_email unique( email)

--check constraint
insert into student2 values(14,'abc','male',26,'pune',444,'a@b.com')

select*from student2

alter table student2
add constraint ch_age check(age>=1 and age<=150)

--error
insert into student2 values(15,'abc','male',250,'pune',441,'a@c.com')

alter table student2
add constraint ch_gender check (gender in ('male','female'))
--error
insert into student2 values(16,'priya','hii',20,'pune',440,'p@p.com')

--default value
alter table student2
add constraint df_city default  'pune' for city

--add constraints during creating table

create table studentnew
(
rollnumber int primary key,
name varchar(50) not null,
gender varchar(20)  check (gender in('male','female')),
mobile int unique,
city varchar(50) default 'pune',
email varchar(50) unique
)


--composite key
create table primarystudent
(
rollnumber int ,
name varchar(50),
std int
primary key(rollnumber,std)--composite key
)

insert into primarystudent values (1,'kiran',1),(2,'vishal',1),(3,'mahesh',1)

insert into primarystudent values (1,'viju',2)
select*from primarystudent

--error
insert into primarystudent values (1,'shital',2)
--without foreign key
create table studforeign
(
rollno int primary key,name varchar (50),city varchar(50),--student
trainername varchar(50),trainerexperience int,trainermobile int--trainer
)

insert into studforeign values (1,'vishal','pune','vikul',14,123),
(2,'mahesh','mimbai','vikul',14,123),
(3,'vishwajeet','pune','usha',3,456),
(4,'shital','pune','vikul',14,123),
(5,'snehal','pune','usha',3,456)

select *from studforeign

--using foreign key
create table trainer
(
ID int primary key,
trainername varchar(50),
trainerexperience int,
trainermobile int

)

create table studentforeign
(
rollno int primary key,
name varchar (50),
city varchar(50),
TrainerId int foreign key references trainer(ID)
)

insert into trainer values(1,'vikul',14,123),(2,'ushal',3,456)

insert into studentforeign values (1,'vishal','pune',1),
(2,'mahesh','mimbai',2),
(3,'vishwajeet','pune',1)

select*from trainer
select*from studentforeign

--error because trainer id was not correct
insert into studentforeign values (4,'shital','satara',100)

--in this example 
--trainer table 
--primary key table

--student table
--foreign key table


--we can delete records from foreign key but not from primary key
--there are 4 options to delete records from primary table
--1 set null
delete from trainer where id=2 --we cannot delete
drop table trainer
drop table studentforeign

create table trainer
(
ID int primary key,
trainername varchar(50),
trainerexperience int,
trainermobile int

)

create table studentforeign
(
rollno int primary key,
name varchar (50),
city varchar(50),
TrainerId int foreign key references trainer(ID) on delete set null
)

insert into trainer values(1,'vikul',14,123),(2,'ushal',3,456)

insert into studentforeign values (1,'vishal','pune',1),
(2,'mahesh','mimbai',2),
(3,'vishwajeet','pune',1)

select*from trainer
select*from studentforeign

--so to delete records from trainer we can set null
delete from trainer where id=2 

select*from trainer
select*from studentforeign

--2 default
delete from trainer where id=2 --we cannot delete
drop table trainer
drop table studentforeign

create table trainer
(
ID int primary key,
trainername varchar(50),
trainerexperience int,
trainermobile int

)

create table studentforeign
(
rollno int primary key,
name varchar (50),
city varchar(50),
TrainerId int default 1 foreign key references trainer(ID) on delete set default
)

insert into trainer values(1,'vikul',14,123),(2,'ushal',3,456)

insert into studentforeign values
(1,'vishal','pune',1),
(2,'mahesh','mimbai',2),
(3,'vishwajeet','pune',1)

select*from trainer
select*from studentforeign

--so to delete records from trainer we can set null
delete from trainer where id=2 

select*from trainer
select*from studentforeign

--3 cascad delete records from both table
delete from trainer where id=2 --we cannot delete
drop table trainer
drop table studentforeign

create table trainer
(
ID int primary key,
trainername varchar(50),
trainerexperience int,
trainermobile int

)

create table studentforeign
(
rollno int primary key,
name varchar (50),
city varchar(50),
TrainerId int foreign key references trainer(ID) on delete cascade
)

insert into trainer values(1,'vikul',14,123),(2,'ushal',3,456)

insert into studentforeign values
(1,'vishal','pune',1),
(2,'mahesh','mimbai',2),
(3,'vishwajeet','pune',1)

select*from trainer
select*from studentforeign

--so to delete records from trainer we can set null
delete from trainer where id=2 

select*from trainer
select*from studentforeign