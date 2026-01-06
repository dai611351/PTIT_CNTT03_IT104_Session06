create database ss06_ex3;
use ss06_ex3;


create table orders (
    order_id int primary key auto_increment,
    order_date date,
    total_amount decimal(10,2),
    status enum('pending', 'completed', 'cancelled')
);

insert into orders (order_date, total_amount, status) values
('2024-01-10', 6000000, 'completed'),
('2024-01-10', 5000000, 'completed'),
('2024-01-11', 3000000, 'pending'),
('2024-01-11', 8000000, 'completed'),
('2024-01-12', 4000000, 'completed'),
('2024-01-12', 7000000, 'completed'),
('2024-01-13', 2000000, 'cancelled');


select order_date, sum(total_amount) as total_revenue
from orders
where status = 'completed'
group by order_date;

select order_date, count(order_id) as total_orders
from orders
where status = 'completed'
group by order_date;

select order_date, count(order_id) as total_orders,sum(total_amount) as total_revenue
from orders
where status = 'completed'
group by order_date
having sum(total_amount) > 10000000;
