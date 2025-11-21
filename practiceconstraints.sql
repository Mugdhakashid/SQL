create database libraryDB

use libraryDB

create table authors
(
authorID int primary key,
authorName varchar(50) not null unique
)

create table book
(
bookID int primary key,
title varchar(50) not null,
price int check (price>0),
publishyear int check(publishyear>=1900),
category varchar(50) default 'general',
authorID int foreign key references authors(authorID)
)
drop table authors
drop table book

insert into authors values(111,'abdul kalam'),(112,'shivaji sawant')

insert into book values (1,'indai2020',200,2000,null,111),(2,'chhava',500,1980,'historical',112),(3,'mrityunjay',500,1974,'historical',112)

select*from authors
select*from book



