create database ss06_ex6;
use ss06_ex6;

create table product (
    product_id int primary key auto_increment,
    product_name varchar(255),
    price decimal(10,2)
);

create table orders (
    order_id int primary key auto_increment,
    order_date date
);

create table order_detail (
    order_detail_id int primary key auto_increment,
    order_id int,
    product_id int,
    quantity int,
    unit_price decimal(10,2),
    foreign key (order_id) references orders(order_id),
    foreign key (product_id) references product(product_id)
);


insert into product (product_name, price) values
('Áo thun', 200000),
('Quần jean', 400000),
('Giày sneaker', 800000),
('Áo khoác', 600000),
('Mũ lưỡi trai', 150000),
('Túi xách', 700000);

insert into orders (order_date) values
('2024-01-01'),
('2024-01-02'),
('2024-01-03'),
('2024-01-04'),
('2024-01-05');

insert into order_detail (order_id, product_id, quantity, unit_price) values
(1, 1, 5, 200000),
(1, 2, 3, 400000),
(1, 3, 2, 800000),

(2, 1, 4, 200000),
(2, 3, 3, 800000),
(2, 4, 2, 600000),

(3, 1, 6, 200000),
(3, 2, 4, 400000),
(3, 5, 5, 150000),

(4, 3, 4, 800000),
(4, 4, 3, 600000),
(4, 6, 2, 700000),

(5, 1, 5, 200000),
(5, 2, 6, 400000),
(5, 3, 3, 800000);

-- =================================================
-- BÁO CÁO KINH DOANH TỔNG HỢP
-- Điều kiện:
--  + Bán ít nhất 10 sản phẩm
--  + Sắp xếp theo doanh thu giảm dần
--  + Lấy TOP 5 sản phẩm
-- =================================================
select p.product_name,sum(od.quantity) as total_quantity_sold,sum(od.quantity * od.unit_price) as total_revenue, avg(od.unit_price) as avg_price
from product p
join order_detail od
on p.product_id = od.product_id
group by p.product_id, p.product_name
having sum(od.quantity) >= 10
order by total_revenue desc
limit 5;
