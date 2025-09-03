drop database if exists onlineclothingstore;
create database onlineclothingstore;
use onlineclothingstore;

create table item
(id int not null auto_increment primary key,
name varchar (30) not null,
size ENUM ('XS', 'S', 'M', 'L', 'XL', 'XXL') not null,
color varchar (30) not null,
brand varchar (30) not null,
price int not null,
stockQty int not null,
created TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
lastUpdated TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP);

create table category
(id int not null auto_increment primary key,
description varchar (30) not null,
created TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
lastUpdated TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP);

create table itemCategory
(id int not null auto_increment primary key,
itemId int not null,
categoryId int not null,
created TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
lastUpdated TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
foreign key (itemId) references item(id) on delete cascade,
foreign key (categoryId) references category(id) on delete cascade);

create table customer
(id int not null auto_increment primary key,
firstName varchar (30) not null,
lastName varchar (30) not null,
address varchar (60) not null,
city varchar (30) not null,
phone int not null,
email varchar (60) not null,
created TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
lastUpdated TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP);

create table shoppingCart
(id int not null auto_increment primary key,
customerId int null,
orderDate date not null,
created TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
lastUpdated TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
foreign key (customerId) references customer(id) on delete set null);

create table orderItems
(id int not null auto_increment primary key,
itemId int not null,
quantity int not null,
shoppingCartId int not null,
foreign key (itemId) references item(id) on delete cascade,
foreign key (shoppingCartId) references shoppingCart(id) on delete cascade,
created TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
lastUpdated TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP);



insert into item (name, size, color, brand, price, stockQty) values
('Shirt', 'XL', 'Black', 'Dressman', 199, 125),
('Dress', 'M', 'Yellow','Kappahl', 750, 23),
('Dress', 'XS', 'Striped', 'H&M', 600, 75),
('Trousers', 'L', 'Beige', 'Levis', 900, 31),
('Shirt', 'M', 'White', 'Dressman', 499, 1000),
('T-shirt', 'XXL', 'Rainbow', 'Kappahl', 150, 17),
('Knitted sweater', 'S','Gray', 'Kappahl', 1200, 23),
('Jumper', 'M', 'Brown', 'H&M', 300, 450),
('Dress', 'L', 'White', 'Gucci', 5700, 12),
('Leggings', 'XS', 'Purple', 'Stadium', 599, 55),
('WinterJacket', 'L', 'Black', 'Stadium', 1499, 38),
('Trousers', 'M', 'Black', 'Sweetpants', 399, 12);

select * from item;


insert into category (description) values
('Trousers'), ('Jumpers'),('T-Shirts'), ('Knitted'),('dresses'),
('Jackets'), ('Leggings'), ('Shirts'), ('Autumn'), ('Festive');

select * from category;


insert into itemCategory (CategoryId, ItemId) values
-- 1, trousers
(1, 4), (1, 10), (1, 12),
-- 2, jumpers
(2, 7), (2, 8),
-- 3, t-shirt
(3, 6),
-- 4, Knitted
(4, 7),
-- 5, Dresses
(5, 2), (5, 3), (5, 9), 
-- 6, Jackets
(6, 11),
-- 7, Leggings
(7, 10),
-- 8, Shirts
(8, 1), (8, 5),
-- 9, Autumn
(9, 1), (9, 3), (9, 4), (9, 7), (9, 8), (9, 12),
-- 10 Festive
(10, 2), (10, 4), (10, 5), (10, 9);

select * from itemCategory;


insert into customer (firstName, lastName, address, city, phone, email) values
('Simon', 'Snygg', 'Sveavägen', 'Stockholm', 070111111, 'snygg@nu.se'),
('Mikael', 'Musiksson', 'Himelen', 'Överallt', 070222222, 'pappa@nu.se'),
('Glenn', 'Glennson', 'Avenyn', 'Göteborg', 070333333, 'gbg@nu.se'),
('Fialotta', 'Sjöman', 'Kaptensgatan', 'Stockholm', 070444444, 'havet@nu.se'),
('Minderårig', 'Pappaskonto', 'Hemma', 'Innerstan', 070555555, 'pappasflicka@nu.se');

select * from customer;


insert into shoppingCart (customerId, orderDate) values
(1, '2025-12-14'), (2, '2025-08-18'), (3, '2025-08-19'), 
(4, '2025-10-01'), (5, '2025-07-06'), (2, '2025-12-22');

select * from shoppingCart;


insert into orderItems (itemId, quantity, shoppingCartId) values
(1, 3, 1), (8, 1, 1), (4, 1, 1), (6, 12, 2), (7, 1, 3), (5, 1, 3),
(2, 1, 4), (3, 2, 4), (7, 1, 4), (10, 1, 4), (9, 1, 5), (12, 1, 5);

select * from orderItems;

-- Indexering
create index customerLastName on Customer(lastName);














