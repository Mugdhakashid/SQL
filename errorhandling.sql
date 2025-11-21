use B27DB2

select *from person1

alter procedure uspinsert
@id int,@fname varchar(50)
as
begin

begin try
  insert into person1 values(@id,@fname,2)
  select*from person1
end try

begin catch
   insert into Dberror values(ERROR_PROCEDURE(),ERROR_MESSAGE(),
   ERROR_SEVERITY(),ERROR_LINE(),ERROR_STATE(),getdate())

    print'error in creating person1'
end catch
end

execute uspinsert 3,'mugdha'


create table Dberror
(
id int primary key identity,
procedurename varchar(50),
errormessage varchar(4000),
severity  int,
errorline int,
errorstate int,
errordate date
)

select*from Dberror


--examples

--divide by zero error

begin try
   declare @num1 int=25
   declare @num2 int=0
   declare @result int

   set @result=@num1/@num2
   print @result

end try
begin catch
    print 'divide by zero error'
end catch



---sp and insert

create table student(id int primary key,name varchar(50),marks int check(marks<100))

insert into student values(1,'mayur',87),(2,'mugdha',95),(3,'abhijeet',75),(4,'anuj',70)

select*from student


create procedure uspstudentinsert
@id int,@name varchar(50),@marks int
as
begin
    begin try
	    insert into student values(@id,@name,@marks)
		select*from student
	end try

	begin catch
	    insert into Dberror values(ERROR_PROCEDURE(),ERROR_MESSAGE(),ERROR_SEVERITY(),ERROR_LINE(),ERROR_STATE(),getdate())
		print'insert into studen table failed'
    end catch
end


execute uspstudentinsert 2,'vidya',58

select*from Dberror

--delete

alter procedure uspstudentdelete
@id int

as
begin
    begin try
	    delete from student where id=@id 
	end try

	begin catch
	    insert into Dberror values(ERROR_PROCEDURE(),ERROR_MESSAGE(),ERROR_SEVERITY(),ERROR_LINE(),ERROR_STATE(),getdate())
		print'delete from studen table failed'
    end catch
end


execute uspstudentdelete 

select*from Dberror


--update

alter procedure uspstudentupdate
@id int,@marks int

as
begin
    begin try
	    update student 
		set marks=@marks
		where id=@id 

	end try

	begin catch
	       
		print'delete from studen table failed'
		rollback
    end catch
end


execute uspstudentupdate 2,105

select*from Dberror


select*from student


--consraints--on check

alter procedure uspstudentupdate
@id int,@marks int

as
begin
    begin try
	    update student 
		set marks=@marks
		where id=@id 

	end try

	begin catch
	       insert into Dberror values(ERROR_PROCEDURE(),ERROR_MESSAGE(),ERROR_SEVERITY(),ERROR_LINE(),ERROR_STATE(),getdate())
		print'delete from studen table failed'
		
    end catch
end


execute uspstudentupdate 2,105

select*from Dberror


select*from student


--raise error

BEGIN TRY
    DECLARE @marks INT = 25;

    IF @marks < 35
        RAISERROR('Student has failed the exam.', 16, 1);

    PRINT 'Result processed successfully.';
END TRY

BEGIN CATCH
    PRINT 'Error caught using RAISERROR!';
    PRINT ERROR_MESSAGE();
END CATCH;
