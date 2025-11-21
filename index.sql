use B27DB2
create table employees
(
id int primary key,
name varchar(50),
gender varchar(20),
salary int
)

insert into employees values(1,'amit','Male',50000),
(12,'pranali','female',45000),
(9,'vishwjeet','Male',70000),
(5,'suresh','Male',52000)

select*from employees

--this query  scan table
select id,name,gender,salary from employees where 
salary between 50000 and 52000 


--creating index

create clustered index Ixemployeessalary
on employees(salary)--cannot create more than one cluster index

--so we create non cluster index

--create index whitch helps below query to run quickly
create nonclustered index IxNonclusEmployeesSalary
on employees(salary)

create nonclustered index IxEmployeessalaryName
on employees(salary,name desc)--covering index

--interview que

--below query is running slow ,how to improve its performance
--ans is that create covering index
select name,gender,salary from employees
where name like'a%' and salary between 40000 and 50000

--i will create one index
--one index considering name,salary
--one index considering name,salary,gender --this will a good index

create nonclustered index Ixemp
on employees(name,salary,gender)


create table employees
(
id int ,
name varchar(50),
gender varchar(20),
salary int
)

insert into employees values(1,'amit','Male',50000),
(12,'pranali','female',45000),
(9,'vishwjeet','Male',70000),
(5,'suresh','Male',52000)

select*from employees


create clustered index Ixemp
on employees(salary)

select *from employees 
where salary in(45000,52000) and gender in('male','female')

