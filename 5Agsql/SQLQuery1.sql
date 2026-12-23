--1. DDL

create database MiniShopLab1
 
use MiniShopLab1
 
create table customers

(

customerid int primary key identity (1,1),

fullname varchar(100) not null,

email varchar(150) not null,

city varchar(60) not null,

CreatedAt DATETIME2 not null default GETDATE()

)

select * from customers
 
insert into customers values ( 'Likhith', 'likhith@gmail.com', 'Hyderabad','2026/08/05')

insert into customers values ( 'Manikandan', 'manikandan@gmail.com', 'Tamilnadu','2024/07/26')

insert into customers values ( 'Prasad', 'prasad@gmail.com', 'pune','2027/02/09')

insert into customers values ( 'Chaitanya', 'chaitanya@gmail.com', 'Mumbai','2026/06/11')

insert into customers values ( 'charan', 'charan@gmail.com', 'delhi','2030/12/30')
 
 
create table products

(

productid int primary key identity (1,1),

productname varchar(120) not null,

category varchar(60) not null,

price decimal(10,2) not null check(price>0),

isative bit not null default 1

)

select * from products
 
insert into products values ('Mouse', 'Electronics', 600.00, 1)

insert into products values ('Hammer', 'Hardware', 200.00, 1)

insert into products values ('Pen', 'Stationary', 20.00, 1)

insert into products values ('Keyboard', 'Electronics', 700.00, 1)

insert into products values ('Tester', 'Hardware', 70.00, 1)

insert into products values ('Book', 'Stationary', 100.00, 1)

insert into products values ('CPU', 'Electronics',18000.00, 1)

insert into products values ('Bulb', 'Electronics', 60.00, 1)
 
 
create table orders

(

orderid int primary key identity (1,1),

customerid int not null foreign key references customers(customerid),

orderdate DATETIME2 not null default GETDATE(),

status varchar(20) not null default 'NEW'

)
 
select * from orders
 
insert into orders (customerid, status) values (3, 'ordered')

insert into orders (customerid, status) values (4, 'pending')

insert into orders (customerid, status) values (5, 'ordered')

insert into orders (customerid) values (6)

insert into orders (customerid, status) values (2, 'pending')

insert into orders (customerid) values (4)
 
 
create table orderitems

(

orderitemid int primary key identity (1,1),

orderid int not null foreign key references orders(orderid),

productid int not null foreign key references products(productid),

quantity int not null check(quantity>0),

unitprice decimal(10,2) not null check(unitprice>0)

)
 
select * from orderitems
 
insert into orderitems (orderid, productid, quantity, unitprice) values (1,1,2,900.00)

insert into orderitems (orderid, productid, quantity, unitprice) values (1,4,2,120.00)

insert into orderitems (orderid, productid, quantity, unitprice) values (1,6,1,150.00)
 
insert into orderitems(orderid, productid, quantity, unitprice) values (2,2,1, 6000.00)

insert into orderitems (orderid, productid, quantity, unitprice) values (2,5,3,45.00)
 
insert into orderitems (orderid, productid, quantity, unitprice) values (3,3,1, 1000.00)

insert into orderitems (orderid, productid, quantity, unitprice) values (3,8,2,220.00)

insert into orderitems (orderid, productid, quantity, unitprice) values (3,4,1,120.00)
 
insert into orderitems (orderid, productid, quantity, unitprice) values (4,6,2,150.00)

insert into orderitems (orderid, productid, quantity, unitprice) values (4,5,2,45.00)
 
insert into orderitems (orderid, productid, quantity, unitprice) values (8,2,1,200.00)

insert into orderitems (orderid, productid, quantity, unitprice) values (8,7,1,850.00)

insert into orderitems (orderid, productid, quantity, unitprice) values (8,8,1,220.00)
 
insert into orderitems (orderid, productid, quantity, unitprice) values (8,1,1,900.00)

insert into orderitems (orderid, productid, quantity, unitprice) values (8,1,1,55.00)

insert into orderitems (orderid, productid, quantity, unitprice) values (8,5,2,45.00)
 
 
--3. Select

select productname, category, price from products

where isative = 1 order by category , price desc
 
--4 IN, NOT IN

select fullname, city from customers where city in ('Hyderabad')

select fullname, city from customers where city not in ('Hyderabad')
 
--5. LIKE

select productname, category from products where productname like 'B%'

select productname, category from products where productname like '%boa%'
 
--6 Aggeration: count by category

select category, count(*) 'total_product' from products group by category order by category
 
--7 DML: UPDATE with condition

update products set price = price*1.10 where category = 'Electronics'
 
select * from products
 
 
 
 