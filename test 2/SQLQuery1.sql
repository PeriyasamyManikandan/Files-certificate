create database empFriday
use empFriday

create table Department
(
Department_ID int primary key,
Departmentr_Name varchar(50)
);
insert into Department values(101,'Computer Science');
insert into Department values(102,'Java developer');
insert into Department values(103,'C# developer');
insert into Department values(104,'Python developer');
select* from Department;


create table Employee(
Employee_ID int primary key,
Employee_name varchar(50) not null,
Department_ID INT NOT NULL,

Salary decimal(10,2) not null CHECK(Salary>0),
city varchar(50),
joining_data date,
FOREIGN KEY (Department_ID)
    REFERENCES Department(Department_ID)
);

INSERT INTO Employee VALUES
(1, 'Arun',   101, 25000.00, 'Salem',     '2022-06-10'),
(2, 'Priya',  101, 35000.00, 'Chennai',   '2023-01-15'),
(3, 'Rahul',  102, 45000.00, 'Bangalore', '2021-08-20'),
(4, 'Anitha', 102, 55000.00, 'Coimbatore','2022-11-05'),
(5, 'Karthik',103, 30000.00, 'Madurai',   '2024-02-12'),
(6, 'Divya',  103, 40000.00, 'Chennai',   '2023-07-18'),
(7, 'Vijay',  104, 60000.00, 'Mumbai',    '2020-05-25'),
(8, 'Meena',  104, 70000.00, 'Delhi',     '2021-09-10'),
(9, 'Suresh', 102, 80000.00, 'Hyderabad', '2019-03-15'),
(10,'Lakshmi',101, 90000.00, 'Pune',      '2020-12-01');
select * from Employee;

select Employee_name,Salary,city from Employee;
select Employee_name,Salary from Employee where Salary>40000;
select*from Employee where city='Chennai';

select Employee_name from Employee where Employee_name like 'A%';
select Employee_name from Employee where Employee_name like '%an%';
select*from Employee order by Salary desc;
select * from Employee order by city asc,Employee_name asc;
select count(Employee_ID) as total_number_of_employees from Employee;
select max(Salary) as Maximum from Employee;
select min(Salary) as Minimum from Employee;
select avg(Salary) as average from Employee;
select sum(Salary) as salary from Employee;

select Department_ID,count(Employee_ID) as total_number_of_employees,avg(salary) as salary from Employee group by Employee_ID ;

select e.Employee_ID,e.Employee_name,d.Departmentr_Name,e.salary,e.city from Employee e inner join Department d on e.Department_ID=d.Department_ID;

select  e.Employee_ID,e.Employee_name,d.Departmentr_Name,e.salary,e.city from Department d left join Employee e on e.Department_ID=d.Department_ID;

update Employee set salary=100000 where Employee_ID=1;
update Employee set city='Surappalli' where Employee_ID=1;
delete from Employee where Employee_ID=10;
delete from Employee where Employee_ID=1;
select * from Employee;

select Employee_name,salary,city from Employee where salary>35000 order by salary desc;

BEGIN TRANSACTION;
update Employee set salary=300000000 where Employee_ID=2;
select * from Employee where Employee_ID=2;
ROLLBACK;
select * from Employee;
BEGIN TRANSACTION;
update Employee set salary=1 where Employee_ID=3;
select* from Employee where Employee_ID=3;
commit;
select * from Employee;