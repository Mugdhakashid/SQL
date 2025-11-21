
 --pivot
 use b27db2

 create table fees(name varchar(50),monthname varchar(50),amount int)

 insert into fees values('amit','sep',15000),
 ('vishwjeet','sep',10000),
 ('pranali','oct',20000),
 ('amit','oct',15000),
 ('pranali','aug',10000)

 select*from fees

 select name,aug,sep,oct,amount from fees--not working ,here aug sep oct as cliumn 

 --convert row into column
 select name,aug,sep,oct into #fees  from fees
 pivot
 (
 sum(amount) for monthname in (aug ,sep,oct)
 )as pivottable


 select*from #fees

 select name,monthname,amount from #fees
 unpivot
 (
 amount for monthname in (aug,sep,oct)
 )as unpivottable


 --example
 create table studentpivot(name varchar(50),subject varchar(50),marks int)

 insert into studentpivot values('asha','math',85),
 ('asha','science',90),
 ('asha','english',88),
 ('ravi','math',80),
 ('ravi','science',84),
 ('ravi','english',82)

 select*from studentpivot

 select name,math,science,english from studentpivot
 pivot
 (
  sum(marks) for subject in(math,science,english)
 )as subpivot

 --sales
 create table sales(region varchar(50),year_r int,salesamount int)
 insert into sales values('north',2022,50000),
 ('south',2022,30000),
 ('east',2022,40000),
 ('north',2023,55000),
 ('south',2023,35000),
 ('east',2023,45000)

 select *from sales

 select region ,[2022],[2023] from sales
 pivot
 (
 sum(salesamount) for year_r in([2022],[2023])
 )as salepivot


 --order
 create table orders(custname varchar(50),months varchar(50),ordervalue int)

 insert into orders values('riya','jan',1200),
 ('riya','feb',1500),
 ('riya','mar',1000),
 ('arjun','jan',900),
 ('arjun','feb',1300),
 ('arjun','mar',1100)

 select *from orders


 select custname,jan,feb,mar from orders
 pivot
 (
 sum(ordervalue) for months in(jan,feb,mar)
 )as monthpivot

 
 --attendence table

 create table attendence(empname varchar(50),days varchar(50),status varchar(50))

 insert into attendence values('asha','mon','present'),
('asha','tue','absent'),
 ('asha','wed','present'),
 ('ravi','mon','present'),
 ('ravi','tue','present'),
 ('ravi','wed','absent')

 select *from attendence



 select empname,mon,tue,wed from attendence
 pivot
 (
 min(status) for days in(mon,tue,wed)
 )as attendencepivot


 --expenses

 create table expenses(category varchar(50),months varchar(50),amount int)

 insert into expenses values('food','jan',1000),
('food','feb',1200),
('food','mar',900),
 ('travel','jan',800),
('travel','feb',1000),
 ('travel','mar',1100)

 select *from expenses

 select category,jan,feb,mar from expenses
 pivot
 (
 sum(amount) for months in(jan,feb,mar)
 ) as categorypivot


 --employee

 
 create table employe(deptname varchar(50),gender varchar(50),empcount int)

 insert into employe values('HR','Male',3),
('HR','Female',2),
('IT','Male',5),
 ('IT','Female',4),
('sales','Male',4),
 ('sales','Female',3)

 select *from employe

 select deptname,male,female from employe
 pivot
 (
 sum(empcount) for gender in(male,female)
 ) as emppivot


 --products

 
 create table products(productname varchar(50),quarters varchar(50),sales int)

 insert into products values('laptop','q1',45000),
('laptop','q2',55000),
('laptop','q3',60000),
 ('laptop','q4',50000),
('mobile','q1',30000),
 ('mobile','q2',35000),
 ('mobile','q3',40000),
 ('mobile','q4',38000)

 select *from products

 select productname,q1,q2,q3,q4 from products
 pivot
 (
 sum(sales) for quarters in(q1,q2,q3,q4)
 )as qurterpivot