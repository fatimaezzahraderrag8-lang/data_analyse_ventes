create table region (
region_id int primary key,
region_name varchar(50)
);
create table customer (
 customer_id int primary key,
 customer_name varchar(50),
 segment varchar(20),
 contry varchar(30),
 city varchar(20),
 stat_e varchar(30),
 region_id int,
 foreign key (region_id) references region(region_id)
);
create table Orders(
orders_id int primary key,
orders_date date,
ship_date date,
ship_mode varchar(30),
foreign key (customer_id) references customer(customer_id),
foreign key (product_id) references product(product_id)
);
create table product(
product_id int primary key,
product_name varchar(50),
sub_category varchar(30),
sales varchar(40),
foreign key(category_id) references category(category_id)
);
create table category(
category_id int primary key,
category_name varchar(50)
);
