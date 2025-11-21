use B27DB2

create table bank(acc_no int,balance int)

   insert into bank values(1,5000),(2,7000),(3,2000)

   select*from bank

--transaction 1

begin transaction
   update bank
   set balance=3000
   where acc_no=3


   rollback transaction

   
   --lost update
begin transaction
 update bank
 set balance=10000 
 where acc_no=3

 waitfor delay'00:00:15'

 commit transaction

 set transaction isolation level serializable

 
 use b27db
 --save point transaction

 begin try
   begin transaction
   insert into product values(4,'washing machine',20000)
   insert into product values(5,'frige',15000)
   save transaction always--save point
   insert into product values(6,'ac',20000)
   insert into product values(7,'kichen trolly','30000')
 end try
 begin catch
     print'error occured'
	 rollback transaction always
 end catch


 select*from product--'30000' atomaticaly convet into int


 
   begin transaction
   insert into product values(8,'p8',20000)
   insert into product values(9,'p9',15000)
   save transaction mandatory--save point
   insert into product values(10,'p10',20000)
   insert into product values(11,'p11','abcd')
 

	 rollback transaction mandatory --rollback to save point
	 commit transaction
 

 select*from product


