create database Emp6Aug
use Emp6Aug
create table Employee
(
employee_id int primary key,
name varchar(50),
months int,
salary int 
)
insert into Employee values(12228,'Rose',15,1968)
insert into Employee values(33645,'Angela',1,3443)
insert into Employee values(45692,'Frank',17,1608)
insert into Employee values(56118,'Patrick',7,1345)
insert into Employee values(59725,'Lisa',11,2330)
insert into Employee values(74197,'Kimberly',16,4372)
insert into Employee values(78454,'Bonnie',8,1771)
insert into Employee values(83565,'michael',6,2017)
insert into Employee values(98607,'Todd',5,3396)
insert into Employee values(99989,'Joe',9,3573)

select *from Employee
select name,months,salary from Employee
where salary >2000 and months<10 
order by employee_id asc

create table Triangle
(
A int,
B int,
C int
)
insert into Triangle values(20,20,23)
insert into Triangle values(20,20,20)
insert into Triangle values(20,21,22)
insert into Triangle values(13,14,30)
select *from Triangle

select A,B,C 
CAST when A=B or B=C
	then 'isoscales'
end as Triangle
