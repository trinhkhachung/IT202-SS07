create database Session07_TongHop;
use Session07_TongHop;

create table customers (
    id int primary key,
    name varchar(255),
    email varchar(255)
);

create table orders (
    id int primary key,
    customer_id int,
    order_date date,
    total_amount decimal(10,2),
    constraint fk_customer foreign key (customer_id) references customers(id)
);

insert into customers values
(1, 'Nguyen Van A', 'a@test.com'),
(2, 'Tran Thi B', 'b@test.com'),
(3, 'Le Van C', 'c@test.com'),
(4, 'Pham Thi D', 'd@test.com'),
(5, 'Hoang Van E', 'e@test.com');

insert into orders values
(101, 1, '2024-01-01', 500000),  
(102, 2, '2024-01-02', 1200000), 
(103, 1, '2024-01-03', 250000),   
(104, 3, '2024-01-05', 3000000),
(105, 4, '2024-01-07', 150000),
(106, 5, '2024-01-10', 5000000),
(107, 2, '2024-01-15', 800000);

select 
    c.id, c.name, c.email,
    (select count(*) from orders o where o.customer_id = c.id) as so_don
from customers c
where id in (select customer_id from orders);

create table products (
    id int primary key,
    name varchar(255),
    price decimal(10,2)
);

create table order_items (
    order_item_id int primary key,
    product_id int,
    quantity int,
    constraint fk_product foreign key (product_id) references products(id)
);

insert into products values
(1, 'Laptop Gaming Asus', 25000000),
(2, 'Chuot Logitech G102', 450000),
(3, 'Ban phim Keychron', 1800000),
(4, 'Man hinh Dell Ultrasharp', 9500000),
(5, 'Tai nghe Sony WH-1000XM5', 6500000);

insert into order_items values
(101, 1, 1),
(102, 2, 2),
(103, 1, 1),
(104, 3, 5),
(105, 4, 2),
(106, 5, 1);

select *
from products
where id in (select product_id from order_items);

select 
    o.order_item_id,
    o.product_id,
    o.quantity,
    (o.quantity * (select price from products p where p.id = o.product_id)) as gia_tri_don
from order_items o
where (o.quantity * (select price from products p where p.id = o.product_id)) 
      > (select avg(price) from products);

select 
    c.id, c.name,
    (select count(*) from orders o where o.customer_id = c.id) as so_luong_don
from customers c;

select 
    c.id, c.name,
    (select sum(total_amount) from orders o where o.customer_id = c.id) as tong_tien
from customers c
where (select sum(total_amount) from orders o where o.customer_id = c.id)
      = (select max(tong_tien_cua_moi_nguoi)
         from (select sum(total_amount) as tong_tien_cua_moi_nguoi 
               from orders group by customer_id) as bang_tam);

select customer_id, sum(total_amount) as tong_tien_mua
from orders
group by customer_id
having sum(total_amount) > (select avg(total_amount) from orders);
