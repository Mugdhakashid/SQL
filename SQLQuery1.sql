--creating new database

create database B27DB;

--deleting database

drop database B27DB;

--full backup
backup database B27DB to disk='C:\Users\mugdh\OneDrive\Desktop\DB_Bakup\B27DB'

--differential backup
backup database B27DB to disk='C:\Users\mugdh\OneDrive\Desktop\DB_Bakup\B27DB'
with differential

--drop database B27DB;

--restoring backup
restore database B27DB from disk='C:\Users\mugdh\OneDrive\Desktop\DB_Bakup\B27DB'