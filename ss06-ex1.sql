create database ss06_ex1;
use ss06_ex1;

create table customer (
     customer_id int ,
     full_name varchar(255),
     city varchar(255)
);

create table orders (
     order_id int ,
     customer_id int ,
     order_date date,
     status enum('pending', 'completed', 'cancelled')
);

INSERT INTO customers
VALUES
(1, 'ngoc linh', 'TP.HCM'),
(2, 'ngoc anh', 'TP.HN'),
(3, 'ngoc mi', 'TP.TQ'),
(4, 'ngoc ha', 'TP.HN');

INSERT INTO orders
VALUES
(1, 1, 6000000, '2024-01-10', 'completed'),
(2, 2, 3000000, '2024-01-12', 'pending'),
(3, 3, 8000000, '2024-01-15', 'completed'),
(4, 4, 2000000, '2024-01-18', 'cancelled'),
(5, 1, 9000000, '2024-01-20', 'completed'),
(6, 2, 4000000, '2024-01-22', 'pending');

-- Hiển thị danh sách đơn hàng kèm  tên khách hàng
select 
    o.order_id,
    c.full_name,
    o.total_amount,
    o.order_date,
    o.status
from orders o
join customers c
on o.customer_id = c.customer_id;

-- Hiển thị mỗi khách hàng đã đặt bao nhiêu đơn hàng
select 
    c.customer_id,
    c.full_name,
    count(o.order_id) as total_orders
from customers c
left join orders o
on c.customer_id = o.customer_id
group by c.customer_id, c.full_name;

-- Chỉ hiển thị các khách hàng có  ít nhất 1 đơn hàng
select 
    c.customer_id,
    c.full_name,
    count(o.order_id) as total_orders
from customers c
join orders o
on c.customer_id = o.customer_id
group by c.customer_id, c.full_name
having count(o.order_id) >= 1;




 



