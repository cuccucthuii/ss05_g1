create table customers (
    customer_id serial primary key,
    customer_name varchar(100),
    city varchar(100)
);

create table orders (
    order_id serial primary key,
    customer_id int not null,
    order_date date,
    total_price bigint
);

create table order_items (
    item_id serial primary key,
    order_id int not null ,
    product_id int not null,
    quantity int,
    price BIGINT,
    FOREIGN KEY (order_id) references orders(order_id)
);

INSERT INTO customers (customer_id, customer_name, city) VALUES
    (1, 'Nguyễn Văn A', 'Hà Nội'),
    (2, 'Trần Thị B', 'Đà Nẵng'),
    (3, 'Lê Văn C', 'Hồ Chí Minh'),
    (4, 'Phạm Thị D', 'Hà Nội');

INSERT INTO orders (order_id, customer_id, order_date, total_price) VALUES
    (101, 1, '2024-12-20', 3000),
    (102, 2, '2025-01-05', 1500),
    (103, 1, '2025-02-10', 2500),
    (104, 3, '2025-02-15', 4000),
    (105, 4, '2025-03-01', 800);

INSERT INTO order_items (item_id, order_id, product_id, quantity, price) VALUES
    (1, 101, 1, 2, 1500),
    (2, 102, 2, 1, 1500),
    (3, 103, 3, 5, 500),
    (4, 104, 2, 4, 1000);

/*
 Viết truy vấn hiển thị tổng doanh thu và tổng số đơn hàng của mỗi khách hàng:
Chỉ hiển thị khách hàng có tổng doanh thu > 2000
Dùng ALIAS: total_revenue và order_count
 */

 select c.customer_id, sum(o.total_price) as total_revenue, count(o.order_id) as order_count
 from customers c
 join orders o on c.customer_id = o.customer_id
 group by c.customer_id
 having sum(o.total_price) > 2000;

/*
 Viết truy vấn con (Subquery) để tìm doanh thu trung bình của tất cả khách hàng
Sau đó hiển thị những khách hàng có doanh thu lớn hơn mức trung bình đó
 B1. Tìm doanh thu của từng khách hàng
 B2. Trung bình doanh thu của các khách hàng
 */
select c2.customer_id,c2.customer_name, avg(o2.total_price)
    from customers c2
join orders o2 on c2.customer_id = o2.customer_id
group by c2.customer_id
having avg(o2.total_price) >= ALL (
select avg(total_revenue)
from
(select c.customer_id, sum(o.total_price) as total_revenue
 from customers c
          join orders o on c.customer_id = o.customer_id
 group by c.customer_id));


/*
 Dùng HAVING + GROUP BY để lọc ra thành phố có tổng doanh thu cao nhất
 B1. Layas doanh thu cuar cacs thanhf phoos
 B2. Lấy thông tin của thành phố có doanh thu lớn hơn hoằng bằng tất cả doanh thu cả ccasc thành phố
 */

 select c.city, sum(o.total_price) as "Tong Doanh Thu"
     from customers c
 join orders o on c.customer_id = o.customer_id
 group by c.city
 order by sum(o.total_price) DESC
 limit 1;

/*
 (Mở rộng) Hãy dùng INNER JOIN giữa customers, orders, order_items để hiển thị chi tiết:
Tên khách hàng, tên thành phố, tổng sản phẩm đã mua, tổng chi tiêu
 */
select c.customer_name, c.city, sum(oi.quantity) as tong_san_pham, sum(oi.quantity * oi.price) as tong_chi_tieu
    from customers c
join orders o on c.customer_id = o.customer_id
join order_items oi on o.order_id = oi.order_id
group by c.customer_id;
