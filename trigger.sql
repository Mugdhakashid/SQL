use B27DB

select *from trainer

insert into trainer values(6,'sachin',6,257)

--DML trigger

--trigger for table insert

--for trigger=after trigger
create trigger tr_trainer
on trainer
for insert
as
begin
   print 'batch 27 trainer insert trigger executed'
end

insert into trainer values(7,'partik',3,227)--batch 27 trainer insert trigger executed (1 row affected)

select *from trainer


--instead of trigger
create trigger tr_trainer_insert
on trainer
instead of insert
as
begin
   print 'batch 27 trainer insert trigger executed'
end

insert into trainer values(8,'santosh',3,840)--batch 27 trainer insert trigger executed (1 row affected)

select *from trainer--record not inserted

--update trigger

create trigger tr_trainer_update
on trainer
for update
as
begin
  print 'batch 27 trainer update trigger executed'
end

update trainer 
set trainername='usha'
where id=2

select *from trainer--updated

--delete trigger
create trigger tr_trainer_delete
on trainer
instead of delete
as
begin
print 'batch 27 trainer delete trigger executed'
end

delete from trainer where id=4--trigger fired but command not executed 

select *from trainer--record not deleted

--audit trainer
--

create table trainerAudit
(
id int primary key identity,
description varchar(200)
)

select *from trainerAudit

alter trigger tr_trainer_insert
on trainer
for insert
as
begin
declare @name varchar(50)
declare @description varchar(500)='new trainer with name'
   select @name= trainername from inserted

   set @description=@description+@name+'join v# on'+cast(getdate() as varchar(100))

   insert into traineraudit values(@description)
end

insert into trainer values(7,'prasad',8,901)
select *from trainer
select *from trainerAudit


--audit delete entry
alter trigger tr_trainer_delete
on trainer
for delete
as
begin
declare @name varchar(50)
declare @description varchar(500)='trainer with name'
   select @name= trainername from deleted

   set @description =@description + @name +'left v# on'+cast(getdate() as varchar(100))

   insert into trainerAudit values(@description)
end

delete from trainer  where id=7

select *from trainer
select *from trainerAudit


--update trigger name

alter trigger tr_trainer_update
on trainer
for update
as
begin
declare @id int
declare @oldname varchar(50),@newname varchar(50)
declare @description varchar(500)=' trainer update details '
   
    select @id=id,@newname =trainername from inserted
   select @oldname= trainername from deleted

   if(@oldname<>@newname)
    set @description=@description + ' name from ' + @oldname + ' to ' + @newname
	
   set @description =@description + ' whos id is ' + cast(@id as varchar(5)) + ' on '+ cast(getdate() as varchar(100))

   insert into trainerAudit values(@description)
end

update trainer
set trainername='usha '
where id=2

select *from trainer
select *from trainerAudit


create trigger tr_prevent_all
on emp
for insert,update,delete
as
begin
    if datename(weekday,getdate())='sunday'
	begin
	      rollback
		  print'no any changes allowed'
	end
end

--update only if newsalary >old salary

create trigger tr_update_salary
on emp
for update
as
begin
   declare @id int ,@oldsalary int,@newsalary int

   select @id=emp_id,@newsalary=salary from inserted
    select @oldsalary=salary from deleted

   if(@newsalary>@oldsalary)
   begin
       update emp
	   set salary=@newsalary
	   where emp_id=@id
   end
    
	else
	begin
	    rollback
	    print' update is not allowed'
	end
end

select *from emp

update emp
set salary=30000
where emp_id=2



--prevent insertion salary<10000


create trigger tr_insert_salary
on emp
for insert
as
begin
   declare @salary int

   select @salary=salary from inserted

   if(@salary<10000)
   begin
       rollback
       print'insertion not allowed'
   end
    
	else
	begin
	    insert into emp 
		select*from inserted
	end
end


--DDL trigger

create trigger tr_B27DB_create_table
on database
for create_table
as
begin
   print 'table creation restricted in B27DB'
   rollback
end


create table sample1
(id int,name varchar(50))--table creation restricted in B27DB



alter trigger tr_B27DB_create_table
on database
for create_table
as
begin
   print 'table creation allowed in B27DB'
   
end


create table sample1
(id int,name varchar(50))--table creation allowed in B27DB

select*from sample1


--alter
create trigger tr_B27DB_alter_table
on database
for alter_table
as
begin
   print 'alter table trigger executed'
   
end

alter table sample1
add city varchar(50)--alter table trigger executed

select*from sample1

--drop
create trigger tr_B27DB_drop_table
on database
for drop_table
as
begin
   print 'drop table trigger executed'
   
end

drop table sample1--drop table trigger executed

--for all
create trigger tr_B27DB_all_table
on database
for create_table,alter_table,drop_table
as
begin
   print 'Batch 27 DDL trigger executed'
   
end

disable trigger tr_B27DB_all_table
on database

create table sample1
(id int,name varchar(50))--table creation allowed in B27DB


alter table sample1
add city varchar(50)--alter table trigger executed

drop table sample1--drop table trigger executed

select*from sample1


--server scoped
--all database

create trigger tr_B27DB_all_onserver_DDl_table
on all server
for create_table,alter_table,drop_table
as
begin
   print 'Batch 27 DDL trigger executed'
   
end

disable trigger tr_B27DB_all_onserver_DDl_table
on all server

use  college

create table sample123
(name varchar(50))--Batch 27 DDL trigger executed

--two options
--1.we can disable trigger
--2.we can drop trigger

disable trigger tr_B27DB_all_onserver_DDl_table 
on all server

use B27DB

alter trigger tr_B27DB_all_table
on database
for create_table,alter_table,drop_table
as
begin
   print 'Batch 27 DDL trigger executed'
   select EVENTDATA()
end


create table sampl12345(name varchar(50))


--event data
<EVENT_INSTANCE>
  <EventType>CREATE_TABLE</EventType>
  <PostTime>2025-10-07T08:53:46.760</PostTime>
  <SPID>54</SPID>
  <ServerName>Mugdha\SQLEXPRESS</ServerName>
  <LoginName>Mugdha\mugdh</LoginName>
  <UserName>dbo</UserName>
  <DatabaseName>B27DB</DatabaseName>
  <SchemaName>dbo</SchemaName>
  <ObjectName>sampl12345</ObjectName>
  <ObjectType>TABLE</ObjectType>
  <TSQLCommand>
    <SetOptions ANSI_NULLS="ON" ANSI_NULL_DEFAULT="ON" ANSI_PADDING="ON" QUOTED_IDENTIFIER="ON" ENCRYPTED="FALSE" />
    <CommandText>create table sampl12345(name varchar(50))</CommandText>
  </TSQLCommand>
</EVENT_INSTANCE>

alter trigger tr_B27DB_all_table
on database
for create_table,alter_table,drop_table
as
begin
   print 'Batch 27 DDL trigger executed'
   declare @eventdata xml
   select @eventdata=eventdata()

   select @eventdata.value('(EVENT_INSTANCE/LoginName)[1]','varchar(100)')
   as loginname,
    @eventdata.value('(EVENT_INSTANCE/DatabaseName)[1]','varchar(100)')
   as Databasename,
    @eventdata.value('(EVENT_INSTANCE/ObjectName)[1]','varchar(100)')
   as Objectname,
    @eventdata.value('(EVENT_INSTANCE/ObjectType)[1]','varchar(100)')
   as ObjectnType,
    @eventdata.value('(EVENT_INSTANCE/TSQLCommand/CommandText)[1]','varchar(100)')
   as CommandText
end


create table sample22(name varchar(50)) 

disable trigger tr_B27DB_all_table
on database

--delete trigge
drop trigger tr_B27DB_all_onserver_DDl_table 
on all server




