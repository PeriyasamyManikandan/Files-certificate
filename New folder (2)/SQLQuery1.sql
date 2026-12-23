--ddl
--create database databasename
create database Julydotnetbatch
--use databasename
use Julydotnetbatch
--create table tablename
--(
--columnname datatype(size),
--columnname datatype(size),
--columnname datatype(size),
--)
create table NttdataEmployees
(
portalid int primary key,
empname varchar(50),
designation varchar(50),
salary decimal
)
--to know more information about table
sp_help NttdataEmployees
create schema HR

create table HR.Account
(
portalid int primary key,
accountnumber int ,
accountname varchar(50),
IFSC varchar(50)
)
--alter table tablename add columnname datatype(size)
alter table HR.Account add place varchar(50)
--select * from tablename
select * from HR.Account
--ALTER TABLE table_name ALTER COLUMN column_name new_data_type(size);  
alter table HR.Account alter column place varchar(100)
--help to know more information
sp_help 'HR.Account'
 --alter table tablename drop column columname
 alter table HR.Account drop column place

--drop table tablename
drop table  HR.Account

create table Railways
(
pnrNumber int not null,
passName varchar(50),
sourceName varchar(50),
destName varchar(50)
)

--missing adding primary key constraint
--ALTER TABLE table_name  
--ADD CONSTRAINT [constraint_name] PRIMARY KEY ([column_name])  
alter table Railways add constraint
prn_primary primary key(pnrNumber)
sp_help Railways
--insert into tablename values(value1,value2..)
insert into Railways values(1100,'raju','pune','chennai')
insert into Railways values(1200,'rano','chennai','pune')
select * from Railways
--error
insert into Railways values(1300,'kan','chennai')
--insert into tablename(column1,column2... ) values (value1,value2)
insert into Railways(pnrNumber,passName,sourceName) values(1400,'jaya','kerala')

--update 
--update tablename set column1=value1,column2=value2 where condition
update Railways set destName='delhi' where pnrNumber=1400

--delete 
--delete from tablename where condition 
delete from Railways where pnrNumber=1400

--sqlserve login 
--create login yourloginname  with password='yourpassword'
create login maharasi with password='Nttdata@1234'

--create user username for login   yourloginname
create user guestsample for login maharasi
grant select,insert,update,delete to guestsample
alter role db_owner add member guestsample

create table Employees
(
empnumber int primary key,
empname varchar(50),
salary int,
baselocation varchar(50)
)

insert into Employees values(100,'Raji',34000,'pune')
insert into Employees values(200,'Rani',24000,'mumbai')
insert into Employees values(300,'Vijaya',54000,'chennai')

select * from Employees where salary <50000
--between
select * from Employees where salary between 20000 and 50000
--<> and != not equal operation 
select * from Employees where salary<>34000
select * from Employees where salary!=34000
--order by asc|desc
select * from Employees order by salary desc
select * from Employees order by salary asc
--like operator  starts with R
select * from Employees where empname like'R%'
select * from Employees where empname like'r%'
--like operator  ends with i
select * from Employees where empname like'%i'
--like operator  in between character an
select * from Employees where empname like'%an%'

--select 
select * from Employees
--in operator 
select * from Employees where baselocation in
('bengalaru','delhi','pune')
--not in operator 
select * from Employees where baselocation not in
('bengalaru','delhi','pune')

--aggregate function 
select avg(salary) 'average salary' from Employees
select sum(salary) 'sum salary' from Employees
select count(empname) 'total number of employees'
from Employees

--group by ->normal column,aggregate function
select empname,avg(salary) 'average salary'
from Employees group by empname
--error
select empname,avg(salary) 'average salary'
from Employees  where avg(salary)>2000 group by empname 
--having keyword ->aggregate function as condition
select empname,avg(salary) 'average salary'
from Employees group by empname   having avg(salary)>25000 

select * from Employees
--transaction 
begin tran
insert into Employees values(301,'jaya',4567,'delhi')
commit 
--rollback transaction
begin tran
insert into Employees values(302,'maha',5567,'hyderabad')
rollback 
--select query 
select * from Employees
delete from Employees
--transaction
begin transaction 
 save transaction savepoint1
  insert into Employees values(302,'maha',5567,'hyderabad')

 rollback transaction savepoint1

 create table salesperson
 (
   salesid int not null,
   salesname varchar(50)
 )
 --insert error
 insert into salesperson values(null,'jaya')
 --insert error 
  insert into salesperson(salesname) values ('raju')
  --insert 
  insert into salesperson values(123,'mani')

  create table transactiodata
  (
  productid int primary key,
  productname varchar(50),
  transactionid int unique
  )

  
  --insert 
  insert into transactiodata values(123,'appleiphone',123)
  insert into transactiodata values(124,'android',124)
    --error ->unique will not take duplicate value
  insert into transactiodata values(125,'viva',124)
  --only one null value
    insert into transactiodata values(126,'oppo',null)
	--second null value --error
	insert into transactiodata values(127,'nothing',null)

	select * from transactiodata
	--primary key->only one primary key allowed 
	--no null value for primary key column
	--no duplicate value for primary key column 
	--duplication not allowed but try to duplicate value 124
	  insert into transactiodata values(124,'nokia',125)
	  --null value not allowed for primary key 
	  insert into transactiodata values(null,'chinaphone',125)

	  create table passportindia
	  (
	  passportnumber int primary key,
	  citizenname varchar(50),
	  issuelocation varchar(50),
	  expirydate date
	  )

	  insert into passportindia values(123,'raji','pune','2036/08/10')
	  insert into passportindia values(124,'rani','kerala','2036/09/20')
	  --error because passportnumber referred in visausa table
	  delete from passportindia where passportnumber=123

	  create table visausa
	  (
	  visanumber int primary key,
	  fullname varchar(50),
	  passnumber int   foreign key references passportindia(passportnumber),
	  expirydate date
	  )
	  --passport number of visausa reference to passnumber of passportindia
	  insert into visausa values(125,'ajay',123,'2036/1/26')
	  --invalid value for foreign key 
	  insert into visausa values(126,'rani',127,'2036/1/26')
	  create table contractemployees
	  (
	  empid int primary key,
	  empname varchar(50),
	  age int check (age between 21 and 62),
	  project varchar(50) default 'free pool'
	  )

	  drop table contractemployees
	  --insert
	  insert into contractemployees values (123,'latha',45,'unisys')
	   insert into contractemployees values (124,'rajini',35,'citibank')
	   --error for age 21 and 62 
 insert into contractemployees values (125,'akilesh',18,'citibank')
 --default value free pool
  insert into contractemployees(empid,empname,age) values (126,'magesh',25)
  --select 
  select * from contractemployees

  --identity 
  create table productdetails
  (
  productid int primary key identity(2000,1),
  productname varchar(50)
  )

  --insert 
  insert into productdetails(productname) values('applephone')
  insert into productdetails(productname) values('androidphone')
  --select 
  select * from productdetails
  --rename the table 
  EXEC sp_rename 'productdetails', 'detailsproduct'
--select 
  select * from detailsproduct

  --storing tempdb-> global temp table ##
  create table ##sample
  (
  sid int primary key,
  sname varchar(50)
  )

  insert into ##sample values(1,'latha')
 
  insert into ##sample values(2,'ani')
  --select 
  select * from ##sample




  --local temporary table #
  create table #sample2
  (
  sid int primary key,
  sname varchar(50)
  )

    insert into #sample2 values(1,'latha')
 
  insert into #sample2 values(2,'ani')
  --select 
  select * from #sample2
  --products 
  create table products
  (
  pid int primary key,
  pname varchar(50),
  quantity int,
  price int,
  salesid int
  )

  insert into products values(1,'laptop',2,10000,100)
  insert into products values(2,'mobile',3,30000,200)
  insert into products values(3,'book',5,3000,400)
  select * from products
  --sales 
  create table sales
  (
 cid int primary key,
 cname varchar(50),
 salesidvalue int
  )
  insert into sales values(1100,'raji',100)
  insert into sales values(1101,'akash',200)
  insert into sales values(1102,'makila',500)

	  select * from products
	      select * from sales
	  --inner join 
	  select p.pid,p.pname,p.price,p.quantity,p.salesid,s.cid,s.cname,s.salesidvalue
	  from products p inner join sales s
	  on p.salesid=s.salesidvalue 
	  --left join
	   select p.pid,p.pname,p.price,p.quantity,p.salesid,s.cid,s.cname,s.salesidvalue
	  from products p left join sales s
	  on p.salesid=s.salesidvalue 
	   --right join
	   select p.pid,p.pname,p.price,p.quantity,p.salesid,s.cid,s.cname,s.salesidvalue
	  from products p right join sales s
	  on p.salesid=s.salesidvalue 
	  --full join
	  select p.pid,p.pname,p.price,p.quantity,p.salesid,s.cid,s.cname,s.salesidvalue
	  from products p full  join sales s
	  on p.salesid=s.salesidvalue 
	  select * from Railways
	  sp_help Railways
	  --local variable 
	  declare @empnumber int
	  set @empnumber=900
	  print @empnumber

DECLARE @sql nvarchar(max) --declare variable
DECLARE @pNumber nvarchar(max) --declare variable for parameter

set @pNumber = '1100' --assign value to parameter variable
set @sql = 'SELECT * FROM Railways WHERE pnrNumber =' + @pNumber --build query string with parameter

exec(@sql) --execute sql query

select * from Railways
--select
--scalar valued function
create function GetRailways(@pnrnumber int)
returns varchar(50)
as
begin 
declare @passname varchar(50)
 select @passname= passName from Railways where pnrNumber=@pnrnumber 
 return @passname
end

--call the function 
select dbo.GetRailways(1100) 'PassengerName'

select * from contractemployees
insert into contractemployees values(127,'anil',35,'unisys')

--select 
--table valued function 
create function GetContractDetails(@agevalue int)
returns table
as
  return 
  (
  select  * from contractemployees where age=@agevalue
  )



  --call the function 
select * from dbo.GetContractDetails(35)


--products table
select * from products
--aggregate function
create function GetProductss(@salesid int)
returns int
as
begin 
declare @total int
 select @total= sum(price) from products where salesid=@salesid
 return @total
end

--call the function 
 select  dbo.GetProductss(100)  as 'sum of price'

 drop function  dbo.GetProductDetails

 --multivalued statement 
 CREATE  FUNCTION dbo.GetProductDetails()
RETURNS @ProductInfo Table
(
    productid int, 
    pname varchar(50)
)
AS
BEGIN
 Insert into @ProductInfo Select pid,pname from products

 delete from @ProductInfo where productid > 2; --delete other productsinfo

return
end 


--call the function 
select * from  dbo.GetProductDetails()

--procedure no input and no output parameter 
create procedure GetDetails
as
Begin
 select * from products
 select * from sales
End


--call the stored procedure
exec GetDetails

--stored procedure with input parameters 
create procedure InsertProcedure
(
@cid int,
@cname varchar(50),
@salesid int
)
as
begin
insert into sales(cid,cname,salesidvalue) values(@cid,@cname,@salesid)
select * from sales
end

--call the stored procedure
exec InsertProcedure 1103,'ajay',400
--input and output parameter stored procedure
create proc GetSalesdetails
(
@salesidvalue int,
@cnamme varchar(50) output
)
as
begin 
  select @cnamme=cname from sales where salesidvalue=@salesidvalue

end

--call the stored procedure
declare @cname varchar(50)
exec GetSalesdetails 100,@cname output
print @cname
--input and optional parameter
create procedure InsertProcedureValues
(
@cid int,
@cname varchar(50),
@salesid int=0
)
as
begin
insert into sales(cid,cname,salesidvalue) values(@cid,@cname,@salesid)
select * from sales
end

--call the stored procedure 
exec InsertProcedureValues 1104,'gan'
-- sales value 
exec InsertProcedureValues 1105,'kanthi',9000

select * from Employees
insert into Employees values(100,'latha',50000,'bengalaru')
insert into Employees values(200,'mani',60000,'mysore')

create view empview
as
select empnumber,empname from Employees 

--call the veiew
select * from empview
--with out encryption 
sp_helptext empview

--view with encryption and check 
create view empview2
with encryption
as
select empnumber,empname from Employees 
where empnumber>100
with check option
--read the view 
sp_helptext empview2

--insert 
insert into empview2 values(500,'jay')
--select
select * from Employees
----insert error check option
insert into empview2 values(50,'kani')

DECLARE @mySalary INT = 5000,@avgSalary  int = 4000;

IF @mySalary > @avgSalary
	PRINT 'My Salary is above the average salary.';
ELSE
	PRINT 'My Salary is less than the average salary.';

DECLARE @StudentMarks INT = 85;

IF (@StudentMarks > 80)
	BEGIN
		IF @StudentMarks > 90
			PRINT 'A+';
		ELSE
			PRINT 'A-';
	END	
ELSE 
	PRINT 'Below A grade'


	DECLARE @i INT = 10;
WHILE @i <= 30
	BEGIN
   		SET @i = @i + 10;
		PRINT (@i); 
		
		IF @i = 10 CONTINUE;
	END;


DECLARE @i INT = 10, @j INT = 1;
 WHILE @i <= 30
	BEGIN
		PRINT CONCAT ('i = ', @i); 
  		
		WHILE @j <=3
			BEGIN
				PRINT CONCAT ('j = ', @j); 
				SET @j = @j + 1;
	  		END
		SET @i = @i + 10;
	END;
	--string
	select len('NTTDATA') 'total characters'
	select left('Bengalaru',4) 'left 4 characters'
	select right('Bengalaru',4) 'right 4 characters'
	--date function 
	select GETDATE() 'today date and time'
	select EOMONTH('2026/08/06') 'last date'
	--math function 
	select square(4) 'square value'
	select POWER(2,5) 'power concept'


	SELECT IIF(500<1000, 'YES', 'NO');




	--try catch
	
 insert into Products values(7000,'nothing','blr',200)


 CREATE TABLE Products3 (
    ProductID INT PRIMARY KEY ,
    ProductName NVARCHAR(100),
    Price DECIMAL(10, 2)
);

create procedure insertproducts 
  @id int,
  @name nvarchar(100),
  @price decimal(10,2)
as
begin 
  set nocount on;
  begin try 
     insert into Products3 (ProductID,ProductName,Price) values(@id,@name,@price)
	 print 'success product added successfully'
  end try 
  begin catch 
     select 
	    ERROR_NUMBER() as ErrorNumber,
		ERROR_SEVERITY() as ErrorSeverity,
		ERROR_STATE() as ErrorState,
		ERROR_PROCEDURE() ErrorProcedure,
		ERROR_MESSAGE() as ErrorMessage
	 print 'Error Transaction failed,see resultset for more details'
  end catch 
end
--call stored procedure 
exec insertproducts  1,'Laptop',1200.00

--call stored procedure 
exec insertproducts  1,'HP',120077.00
--correlated and non correlated
-- Create Tables
CREATE TABLE Departments (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50)
);

CREATE TABLE Employees2 (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    Salary DECIMAL(10, 2),
    DeptID INT FOREIGN KEY REFERENCES Departments(DeptID)
);

-- Insert Sample Data
INSERT INTO Departments VALUES (101, 'IT'), (102, 'HR'), (103, 'Sales');

INSERT INTO Employees2 VALUES 
(1, 'Alice', 70000, 101),
(2, 'Bob', 85000, 101),
(3, 'Charlie', 50000, 102),
(4, 'David', 65000, 102),
(5, 'Eve', 90000, 103);


select * from Employees2
select * from Departments
SELECT AVG(Salary) FROM Employees2


--non correlated 
--Goal: Find all employees whose salary is higher than 
--the overall company average.
SELECT EmpName, Salary 
FROM Employees2 
WHERE Salary > (
    -- This inner query runs ONCE and returns the 
	--company average
    SELECT AVG(Salary) FROM Employees2
);

--correlated subquery 
--Goal: Find employees who earn more than the 
--average salary within their own department.
SELECT e1.EmpName, e1.Salary, e1.DeptID
FROM Employees2 e1
WHERE e1.Salary > (
    -- This inner query depends on the DeptID of 
	--the current row in the outer query
    SELECT AVG(e2.Salary) 
    FROM Employees2 e2 
    WHERE e2.DeptID = e1.DeptID
);

SELECT AVG(e2.Salary) 
    FROM Employees2 e2 
    WHERE e2.DeptID=101
	SELECT AVG(e2.Salary) 
    FROM Employees2 e2 
    WHERE e2.DeptID=102
SELECT AVG(e2.Salary) 
    FROM Employees2 e2 
    WHERE e2.DeptID=103

create table amazondata
(
orderid int,
productdata varchar(50),
startdate date
)


--clustered index 
create clustered index amaindex on amazondata(orderid)

--error
create clustered index amaindex2 on amazondata(productdata)



--nonclustered 
create nonclustered index amaindex2 on amazondata(productdata)

select * from amazondata 

select @@SERVERNAME