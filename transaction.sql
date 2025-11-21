use B27Db2

---transcation

create table account
(
accountno int,
name varchar(50),
balance int check (balance<=10000)
)

insert into account values(1,'amit',8000),(2,'suresh',5000)

select*from account

create procedure usptransferfund
@fromaccount int,@toaccount int,@amount int
as
begin
   
   begin try
       begin transaction
        update account set balance=balance-@amount where accountno=@fromaccount
		update account set balance=balance+@amount where accountno=@toaccount
		commit transaction
   end try

   begin catch
   rollback transaction
    print'fund transfer failed'
   end catch
end

execute usptransferfund 2,1,1000

execute usptransferfund 2,1,1000

execute usptransferfund 2,1,2000

select*from account--fund transfer failed

begin transaction
   insert into account values(3,'pranali',5000)

   select*from account

   commit transaction


begin transaction
   insert into account values(4,'pratik',6000)

   select*from account

  rollback transaction

   select*from account


--example

select*from emp
select*from dept

--Write a transaction that updates two tables simultaneously and commits 
--if both succeed, otherwise rollbacks.

begin try
begin transaction
     update emp 
	 set Did=3
	 where emp_id=6

	 update dept 
	 set deptname='admin'
	 where dept_id=4

commit transaction
end try
begin catch
	 rollback
	 print 'update failed'
end catch

--Create a stored procedure to transfer money between two accounts using explicit transactions and rollback 
--if balance is insufficient.


create procedure usptransfer
@fromtransfer int,@totransfer int ,@ammount int
as
begin
     begin try
	    begin transaction
	     update account 
		 set balance=balance-@ammount
		 where accountno=@fromtransfer

		 update account 
		 set balance=balance+@ammount
		 where accountno=@totransfer
         commit transaction
     end try

     begin catch
	      rollback transaction
           print'fund transfer failed'
     end catch
end

execute usptransfer 1,2,8000


select*from account

--Write an example using BEGIN TRANSACTION, COMMIT, and ROLLBACK for an insert operation.

begin try
 begin transaction
   insert into account values(3,'anuj',15000)
   print 'insert successful'
   commit transaction
end try

begin catch
     rollback transaction
	 print'insert failed'
end catch

--Write a transaction that deletes a record from one table and 
--inserts the same record into a log table.

begin try
 begin transaction
   insert into account values(3,'anuj',15000)
   print 'insert successful'
   commit transaction
end try

begin catch
rollback transaction
	 insert into Dberror values(ERROR_PROCEDURE(),
	 ERROR_MESSAGE(),ERROR_SEVERITY(),ERROR_LINE(),ERROR_STATE(),getdate())
	 print'insert failed'
end catch

select*from Dberror
