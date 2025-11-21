--session 2
use B27DB2

select*from bank

set transaction isolation level read uncommitted


--lost update problem

begin transaction
 update bank
 set balance=1000
 where acc_no=3
