use B27DB

create table aggstudent
(
rollno int primary key identity,
name varchar(50),
gender varchar(20),
city varchar(50),
fees int
)

insert into aggstudent values('vishal','male','pune',10000),
('vishal','male','pune',15000),
('vikul','male','satara',20000),
('vishwajeet','male','mumbai',27000),
('shital','female','pune',35000)

select *from aggstudent
--count() function does not count null values
select count(*) from aggstudent
select count(rollno) from aggstudent
select count(1) from aggstudent

select count(rollno) from aggstudent where gender='male'

--min()
select min(fees) from aggstudent
--max()
select max(fees) from aggstudent
--sum()
select sum(fees) from aggstudent
--avg()
select avg(fees) from aggstudent

--use of this functions
--find second highest fees
select max(fees)  from aggstudent
where fees< (select max(fees) from aggstudent)

select top 2 *from aggstudent
order by fees desc


--group by clause

--count genderwise

select gender,count(rollno) as total from aggstudent
group by gender
--genderwise min paid fees
select min(fees) as minpaidfees from aggstudent
group by gender
--total no of students by gender and city
select gender,city,count(rollno) from aggstudent
group by gender,city

select gender, sum(fees) from aggstudent
group by gender


--having clause
select city,count(rollno) from aggstudent
group by city
having count(rollno)>=3

