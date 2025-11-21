use B27DB

select *from studentforeign

--insert trigger
create trigger tr_student_insert
on studentforeign
for insert
as
begin
   print 'batch 27 trigger insert executed'
end

insert into studentforeign values(9,'sunita','mumbai',3)--batch 27 trigger insert executed

select *from studentforeign--record inserted

--delete trigger
select *from dept

create trigger tr_dept_delete
on dept
instead of delete
as
begin
 print 'batch 27 trigger delete executed'
end

delete from dept where dept_id=6--batch 27 trigger delete executed

select *from dept--record not deleted

--update trigger

create trigger tr_dept_update
on dept
for update
as
begin
 print'batch 27 trigger update executed'
end

update dept
set dept_name='PRODUCTION'
where dept_id=6--batch 27 trigger delete executed

select *from dept

--magical table

--inserted
alter trigger tr_student_insert
on studentforeign
for insert
as
begin
   select *from inserted
end

insert into studentforeign values(10,'prasad','pune',4)


--deleted
alter trigger tr_dept_delete
on dept
instead of delete
as
begin
  select *from deleted
end

delete from dept where dept_id=6

--deleted

select *from emp

create table emp_deleted_log
(id int primary key identity,
deleted_emp varchar(100))

select *from emp_deleted_log

alter trigger tr_emp_delete
on emp
for delete
as
begin
  declare @deleted_emp varchar(100)=' The emp with name '
  declare @name varchar(50)
  select @name=fname from deleted

  set @deleted_emp=@deleted_emp + @name +' was deleted ' + ' on ' + cast(getdate() as varchar(100) )

  insert into emp_deleted_log values(@deleted_emp)
end

delete from emp where emp_id=10

select *from emp
select *from emp_deleted_log

---prevent delete
create trigger tr_dept_deleteprevent
on dept
instead of delete
as
begin
  print 'dept table does not allowed to delete'
end

delete from dept where dept_id=6

--update 
alter trigger tr_emp_update
on emp
for update
as
begin
   declare @oldsalary int,@newsalary int,@id int

   select @id=emp_id,@newsalary =salary from inserted
   select @oldsalary =salary from deleted

   declare @updated_log varchar(100)=' salary updated from '

   if(@oldsalary<>@newsalary)
     set @updated_log=@updated_log + cast(@oldsalary as varchar(100)) +' to '+ cast(@newsalary as varchar(100))

	 set @updated_log=@updated_log+' whos id is '+cast( @id as varchar(5)) +' on '+cast(getdate() as varchar(5))

	 insert into emp_deleted_log values(@updated_log)

end


update emp
set salary=105000
where emp_id =9

select *from emp 
select *from emp_deleted_log


--DDL

alter trigger tr_B27DB_create_tableEx
on database
for create_table
as
begin 
    print'new table created!'
end


create table sample05(id int ,name varchar(50))--new table created!


--prevent droping

create trigger tr_B27DB_prevent_drop
on database
for drop_table
as
begin
   print 'droping restricted in B27DB'
   rollback
end

drop table sample05--droping restricted in B27DB

use School

--for all
create trigger tr_school_for_all_logs
on database
for create_table,alter_table,drop_table
as
begin
   print'batch 27 trigger executed'
end

create table log_details(login_id int primary key identity(1,1),
table_name varchar(200),
altered_by varchar(200),
altered_date datetime
)

select *from log_details

--stored table name,and time in log table
create trigger tr_school_alter_table
on database
for alter_table
as
begin
     declare @eventdata xml
	 set @eventdata=eventdata()

	 insert into log_details values(
	 @eventdata.value('(EVENT_INSTANCE/ObjectName)[1]','varchar(100)'),
	 
	 @eventdata.value('(EVENT_INSTANCE/LoginName)[1]','varchar(100)'),
	 getdate()
	 )

	 print'table alteration logged succesfully'
end

select *from sample

alter table sample
add roll_no int

select *from log_details

--prevent renaming
create trigger tr_school_prevent_ranme
on database
for rename
as
begin
      print 'rename of database object is not allowed'
	  rollback
end

execute sp_rename 'sample','sample1'--rename of database object is not allowed

--create table by which user and when
create trigger tr_school_create_which_table_and_when
on database
for create_table
as
begin
  declare @eventdata xml
  set @eventdata=eventdata()

  select @eventdata.value('(EVENT_INSTANCE/LoginName)[1]','varchar(100)')
  as username,
   @eventdata.value('(EVENT_INSTANCE/ObjectName)[1]','varchar(100)')
   as objectname,
   GETDATE() as datatime
end

create table sample11(id int ,name varchar(50))

--sp
create trigger tr_school_stored_procedure
on database
for create_procedure
as
begin
      print 'stored procedure created succesfully'
	  
end

create procedure uspcitybyname--stored procedure created succesfully
@city varchar(50)
as
begin
   select *from sample where city=@city
end

execute uspcitybyname'pune'

--prevent table creation with table name sarting with 'temp_'

create trigger tr_prevent_table_creation_temp
on database
for create_table
as
begin
   declare @eventdata xml
   set @eventdata=eventdata()

   declare @tablename nvarchar(100)
   set @tablename=@eventdata.value('(EVENT_INSTANCE/ObjectName)[1]','nvarchar(100)')

   if (@tablename='temp%')
     print 'table was not  inserted'
	 rollback
end

create table temp(id int,name varchar(50))