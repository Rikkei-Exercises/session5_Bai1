create schema bt1 ;

create table bt1.products(
    product_id serial primary key ,
    product_name varchar(30) not null,
    category varchar(20) not null
);

create table orders(
    order_id serial ,
    product_id int,
    foreign key (product_id) references bt1.products(product_id),
    quantity int not null check ( quantity > 0 ),
    total_price int
);

INSERT INTO bt1.products (product_id, product_name, category)
VALUES
    (1, 'Laptop Dell', 'Electronics'),
    (2, 'IPhone 15', 'Electronics'),
    (3, 'Bàn học gỗ', 'Furniture'),
    (4, 'Ghế xoay', 'Furniture');


INSERT INTO orders (order_id, product_id, quantity, total_price)
VALUES
    (101, 1, 2, 2200),
    (102, 2, 3, 3300),
    (103, 3, 5, 2500),
    (104, 4, 4, 1600),
    (105, 1, 1, 1100);

-- Viết truy vấn hiển thị tổng doanh thu và số lượng sản phẩm bán được cho từng nhóm danh mục

select sum(o.total_price) total_sales, sum(o.quantity), p.category
from orders o
join bt1.products p
on p.product_id = o.product_id
group by p.category
having sum(o.total_price) > 2000
order by total_sales desc ;



