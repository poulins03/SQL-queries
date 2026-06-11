create database qtree;
use qtree;
create table customer(
cus_id int primary key,
cus_name varchar(50) not null,
city varchar(50),
email varchar(100) unique,
create_date date
);
insert into customer(cus_id,cus_name,city,email,create_date) values 
(111,'sam','coimbatore','sam@gmail.com','2010-12-23'),
(119,'kavin','erode','kavin@gmail.com','2012-09-17'),
(123,'mathew','salem','mathew@gmail.com','2010-05-12');
select * from customer;

create table product(
prod_id int primary key,
prod_name varchar(100),
category varchar(50),
price decimal(10,2),
stock int);
insert into product(prod_id,prod_name,category,price,stock) values
(011,'david','laptop',27000.45,5),
(026,'ram','phone',23000.34,8),
(017,'latha','laptop',12000.76,3),
(019,'suresh','electronics',34000.78,2);
select * from product;
CREATE TABLE orders (
order_id INT PRIMARY KEY,
cus_id INT,
order_date DATE,
total_amount DECIMAL(10,2),
FOREIGN KEY (cus_id) REFERENCES customer(cus_id)
);
insert into orders (order_id,cus_id,order_date,total_amount) values
(1001,111,'2022-10-09','25000'),
(1026,123,'2025-03-23','12500.78'),
(1012,119,'2024-08-29','23000');
select * from orders;
CREATE TABLE order_details (
order_detail_id INT PRIMARY KEY,
order_id INT,
prod_id INT,
quantity INT,
price DECIMAL(10,2),
FOREIGN KEY (order_id) REFERENCES orders(order_id),
FOREIGN KEY (prod_id) REFERENCES product(prod_id)
);
select * from order_details;
select * from product;
select * from orders;
insert into order_details (order_detail_id,order_id,prod_id,quantity,price) values
(1,1001,17,12,'23750'),
(2,1012,26,09,'12900'),
(3,1026,11,05,'10000');
select * from customer;
insert into customer ( cus_id,cus_name,city,email,create_date) values
(115,'david','coimbatore','david@gmail.com','2016-10-30'),
(200,'ramesh','bangalore','ramesh@gmail.com','2020-05-12'),
(155,'peter','ooty','peter@gmail.com','2020-07-18'),
(170,'alex','tripur','alex@gmail.com','2022-10-10'),
(145,'shanu','erode','shanu@gmail.com','2024-02-12');
select * from product;
insert into product (prod_id,prod_name,category,price,stock) values
(23,'babu','furniture','17500',3),
(10,'priya','clothes','7500',5),
(30,'lily','phone','25000.56',1),
(7,'latha','television','50000.76',5),
(25,'brijish','fan',12000,6);
delete from customer where cus_id=155;
select * from customer;
select * from product;
select * from customer order by cus_name ;
select distinct category from product;
select distinct stock from product;



