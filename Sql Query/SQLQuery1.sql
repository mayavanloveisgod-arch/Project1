
create database MayavanDB
create database db1

use MayavanDB
create table T1(
Id int,
Name varchar(20),
Age int,
Place varchar(20),
Salary int)

select * from t1
select Id,Name from T1

Insert into T1(Id,Name,age,place,salary) values(2,'Bujjy',31,'Chennai',28000),(3,'Tara',26,'Mumbai',32000),
(4,'Bheem',28,'Hyderabad',27000),
(5,'Benten',15,'Ooty',9000)

-- Distinct
select * from t1
select Id,name from t1
select distinct  * from T1

--order by
select * from t1 order by age asc

select * from t1 order by    salary desc
select * from t1 order by Name asc

--where clause
select * from t1 where salary>30000
select * from t1 where  age<20

-- Logical opaertors
select * from t1 where age>20 and salary >30000
select * from t1 where age<20 and salary>20000
select * from t1 where   age>25 and age<30
 

-- between
select * from T1 where age between 20 and 30

--in 
select * from t1 where age=26
select * from T1 where age in (21,24,25,26,27)

--Aggregate functions
select sum(Salary) from t1
select avg(Salary) from t1
select * from t1 where age=(select min(age) from t1)
select max(age) from t1
select count(*) from t1

-- wild cards  _,%
select * from T1 where name like '%a'
select * from T1 where name like 'B%'
select * from T1 where name like 'B%y'
select * from T1 where name like '_a%'
select * from T1 where name like '__n%'

-- joins
Create table T2_Project(
Id int,
Name varchar(20),
Project varchar(20),
Salary int
)
insert into t2_project values(1,'Dora','E-Commerce',25000),(2,'Bujjy','Diet-app',50000),(3,'Tara','E-Commerce',20000),
(11,'Sima','Chat-app',25000),(12,'Rani','Diet-app',30000);

select * from t1
select * from t2_project
select T2_project.project,T1.name from t1 full join t2_project  on t1.id=t2_project.id
select T1.id,T1.name,T2_project.project from t1 inner join t2_project  on t1.id=t2_project.id
select T1.id,T1.name,T2_project.project from t1 left join t2_project  on t1.id=t2_project.id
select T1.id,T1.name,T2_project.project from t1 inner join t2_project  on t1.id=t2_project.id

-- union
select * from t1
select * from t2_project
select Id,name from t1  where salary>30000
union -- all
select Id,name from t2_project where salary>20000

-- Group by
select salary,count(Salary),sum(salary) from t2_project group by salary

-- exists
select * from t1
select * from T2_project
 select * from T1 where not exists (Select * from T2_Project where T1.id=T2_Project.id)

--cases
select *,
case
when salary<=10000 then 'Low salary'
when salary>10000 and salary<=30000 then 'Medium salary'
when salary>=30000 then 'High salary'
end
from t1 

-- null value
select * from T1
insert into T1(id,name,age,salary) values(6,'Tom',16,25500)
insert into T1(id,name,age,place) values(7,'Jerry',18,'Pune')
select * from T1 where place is null
select * from T1  where salary is null

-- update
update t1 set Salary=19000 where id=5 
update t1 set salary=30000 where id=7
--delete
delete from t1 where id=7
select * from t1

--truncate

select * from newtable
truncate table newtable
--select into
select * into newtable from t1
select * from t1
select * from newtable

--insert into
insert into newtable select * from T1

-- alter
alter table t1 add  email varchar(max)
select * from t1
alter table t1 drop column email

--alter datatype
alter table t1 alter column place varchar(50)
drop table newtable

--Tcl
begin transaction
delete from t1 where id=6
rollback
commit
select * from t1
 
 -- constraints  means rule
 create table Student(
 Id int  identity primary key,
 Name varchar(20) not null,
 Age int check(Age>20),
 Place varchar(20) default 'coimbatore',
 DOJ datetime default current_timestamp,
 Mobile bigint unique)

 select * from Student

 insert into student(name,age,place,mobile) values('Ajay',21,'Chennai',7845120362)

 create table Details(
 Id int foreign key references Student(id),
 Name varchar(20),
 Email varchar(20))

 select * from details

 insert into details values(3,'Sabari','sab@gmail.com')