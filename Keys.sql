-- Primary Keys
-- EVERY VALUE IS UNIQUE IN CLOUMN
-- NO VALUE IS NULL
drop table if exists transactions;
create table transactions(
transaction_id int primary key,
    amount decimal(5,2)
);
 
insert into transactions ( transaction_id,amount) values (101,5.67);
 
-- null values not supported for pk
insert into transactions ( transaction_id,amount) values (null,5.67);
 
-- AUTO INCREMENT
drop table transactions;
create table transactions (
transaction_id INT primary key auto_increment,
amount decimal(5,2));
insert into transactions (amount) values (5.99);
select * from transactions;
 
alter table transactions auto_increment = 1000;
 
 
-- foreign keys
-- foreign keys create like between tables and help store invalid or redundant data
 
drop table if exists customers;
create table customers(
customer_id INT primary key,
first_name varchar(50),
last_name varchar(50));
 
insert into customers values 
(1,"thomas","carpenter"),
(2,"keanu","crocker"),
(3,"jordan","klemm"),
(4,"dakota","kuhn");
 
drop table if exists transactions;
create table transactions(
transaction_id INT primary key,
amount decimal(5,2),
customer_id INT,
-- IMPORTANT
foreign key (customer_id) references customers(customer_id));
 
insert into transactions values (1,5.67,3),(2,8.99,4);
select * from transactions;
 
insert into transactions values (3,87.00,99);
-- Error Code: 1452. Cannot add or update a child row: a foreign key constraint fails (`cmp_thcarpenter`.`transactions`, CONSTRAINT `transactions_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`))
 