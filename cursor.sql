use B27DB2

--write a cursor to fetch name and number of character in name

select *from employees

declare @name varchar(50)
--declaring a cursor
declare EmployeeCursor cursor for select name from employees

--open a cursor
open employeeCursor

--fetching record from cursor
fetch next from employeeCursor into @name

--iterating over each records
while(@@FETCH_STATUS=0)
begin
   print @name+ ' - ' +cast(len(@name) as varchar(2))

   fetch next from employeeCursor into @name
end

--closing a cursor
close employeecursor

--de allocating a cursor
deallocate employeeCursor

--without cursor

select name,len(name) as length from employees

--cursor for empname and salary

declare @empname varchar(50),@salary int

declare  cursor_emp 
cursor for select name,salary from employees

open cursor_emp

fetch next from cursor_emp into @empname,@salary

while(@@FETCH_STATUS=0)
begin
     print 'employee name'+' -'+@empname +'  '+' empsalary'+' -'+ cast(@salary as varchar(50))

	 fetch next from cursor_emp into @empname,@salary
end

close cursoe_emp

deallocate cursor_emp