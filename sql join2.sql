create database sql_join;
use sql_join;
create table customers (
customer_id int,
customername  varchar (50),
city varchar (50));

insert into customers (customer_id, customername, city )
values
(1, 'John smith', 'New york'),
(2, 'Mary Johnson', 'Chicago'),
(3,'Peter Adams', 'Los Angeles'),
(4, 'Nancy Miller', 'Houston'),
(5, 'Robert White', 'Miami');

create table orders(
Order_id int,
customer_id int,
OrderDate date,
amount int);

insert into orders( Order_id, customer_id, OrderDate , amount)
values
(101, 1, '2024-10-01',250),
(102, 2, '2024-10-05', 300 ),
(103, 1, '2024-10-07', 150),
(104, 3, '2024-10-10', 450),
(105, 6, '2024-10-12',400);

create table payments(
payment_id varchar (50),
customer_id int,
payment_date date,
amount int);

insert into payments(payment_id, customer_id, payment_date, amount)
values
('P001', 1, '2024-10-02', 250),
('P002', 2, '2024-10-06', 300),
('P003', 3, '2024-10-11', 450),
('P004', 4, '2024-10-15', 200);

create table employees(
employee_id int,
employee_name varchar (50),
manager_id varchar(50));

insert into employees(employee_id, employee_name, manager_id)
values
(1, 'Alex Green', 'NULL'),
(2, 'Brian Lee', 1),
(3, 'Carol Ray', 1),
(4, 'David Kim', 2),
(5, 'Eva Smith', 2);


/*Retrieve all customers who have placed at least one order.*/

select distinct c. *
from customers as c  inner join orders as o on c.customer_id = o.customer_id;

/* Retrieve all customers and their orders, including customers who have not placed any orders*/

select c.*, o.* 
from customers c left join orders o on c. customer_id = o.customer_id;

/* Retrieve all orders and their corresponding customers, including orders placed by unknown
customers.*/

select o.* , c.* 
from orders o left join customers c on o. customer_id = c. customer_id;

/* Display all customers and orders, whether matched or not.*/

select c.* ,o.* 
from customers c left join orders o on c. customer_id = o. customer_id union
select c.* ,o.* 
from customers c right join orders o on c. customer_id = o. customer_id;

/*  Find customers who have not placed any orders.*/

select c.* from customers c left join orders o on c. customer_id = o. customer_id
where o. order_id is null;

/*  Retrieve customers who made payments but did not place any orders.*/

select distinct c.* from customers c inner join payments p on c. customer_id = p. customer_id 
 left join orders o on c. customer_id = o. customer_id where o. order_id is null;
 
 /* Generate a list of all possible combinations between Customers and Orders.*/
 
 select c. *, o.* from customers c cross join orders o;
 
 /*  Show all customers along with order and payment amounts in one table.*/
 
 select c. customer_id, c.  customername, o. amount, p. amount 
 from customers c left join orders o on c. customer_id = o. customer_id left join payments p on c. customer_id = p. customer_id;
 
 /* Retrieve all customers who have both placed orders and made payments.*/
 
 select distinct c.* from customers c 
 inner join orders o on c. customer_id =o.customer_id inner join payments p on c. customer_id = p. custoer_id;
 