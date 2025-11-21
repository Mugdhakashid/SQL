use B27DB;

--creating table
create table student
(
rollnumber int,
name varchar(50),
city varchar(25)
)

--inserting values
insert into student(rollnumber,name,city) values(1,'abc','satara'),(2,'pqr','pune'),(3,'xyz','mumbai');

select*from student;

--updating records
update student 
set name='lmn'
where city='pune';


update student
set name='pari',city='baramati'
where rollnumber=3

select*from student;

--deleting table
--drop table student;

delete from student--delete all records

delete from student where name='lmn';