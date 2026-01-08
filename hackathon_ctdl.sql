create database hackathon1_ctdl;
 create table Customer (
	customer_id varchar(5) primary key,
    customer_name varchar(100),
    customer_email varchar(100),
    customer_phone varchar(15),
    customer_address varchar(255)
 );
 
 create table Product (
	product_id varchar(5) primary key,
    product_name varchar(50),
    product_price decimal(10,2),
    category varchar(20),
    stock_quantity int
 );
 
 create table Orders (
	order_id int primary key auto_increment,
    customer_id varchar(5),
    product_id varchar(5),
	order_date date,
	order_quantity int,
	total_amount decimal(10,2),
	foreign key (customer_id) references Customer(customer_id),
	foreign key (product_id) references Product(product_id)
 );
 
 create table Payment (
	payment_id int primary key auto_increment,
    order_id int,
    foreign key (order_id) references orders(order_id),
    payment_method varchar(50),
    payment_date date,
    payment_status varchar(50)
 );
 

insert into Customer(customer_id,customer_name,customer_email,customer_phone,customer_address) value
 ('C001','Nguyen Anh Tu','tu.nguyen@example.com','0987654321','Ha noi'),
 ('C002','Tran Thi Mai','mai.tran@example.com','0987654321','Ho Chi Minh'),
 ('C003','Le Minh Hoang','hoang.le@example.com','0987654321','Da Nang'),
 ('C004','Pham Hoang Nam','nam.pham@example.com','0987654321','Hue'),
 ('C005','Vu Minh Thu','thu.vu@example.com','0987654321','Hai Phong');
 
 insert into Product(product_id,product_name,category,product_price,stock_quantity) value
 ('P001','Laptop Dell','Electronics','15000.00','10'),
 ('P002','iPhone 15','Electronics','200000.00','5'),
 ('P003','T-Shirt','Clothing','200.00','50'),
 ('P004','Running Shoes','Footwear','1500.00','20'),
 ('P005','Table Lamp','Furniture','500.00','15');
 
 insert into Orders(order_id,customer_id,product_id,order_date,order_quantity,total_amount) value
 (1,'C001','P001','2025-06-01',1,15000.00),
 (2,'C002','P003','2025-06-02',2,400.00),
 (3,'C003','P002','2025-06-03',1,20000.00),
 (4,'C001','P004','2025-06-03',1,15000.00),
 (5,'C005','P001','2025-06-04',2,30000.00);
 
 insert into Payment(payment_id,order_id,payment_date,payment_method,payment_status) value
 (1,1,'2025-06-01','Banking','paid'),
 (2,2,'2025-06-02','Cash','paid'),
 (3,3,'2025-06-03','Credit Card','paid'),
 (4,4,'2025-06-04','Banking','pending'),
 (5,5,'2025-06-05','Credit Card','paid');
 
 -- P2

select product_id, product_name, product_price
from product 
where category = 'Electronics' and product_price > 10000;

select customer_name, customer_email, customer_address 
from customer 
where customer_name like 'Nguyen%';

select order_id, order_date, total_amount 
from orders order by total_amount desc;

select * 
from orders order by order_date desc limit 3;

select * 
from product limit 3 offset 2;

-- P3
delete from payment where payment_method = 'Banking';
select o.order_id, c.customer_name , p.product_name ,o.total_amount
from orders o 
join customer c on c.customer_id = o.customer_id
join product p on p.product_id = o.customer_id
where total_amount > 10000;

select p.product_id, p.product_name, o.order_id from orders o right join product p on o.product_id = p.product_id;
select o.order_id, c.customer_name, t.total_amount from orders o join orders on o.customer_id = c.customer_id where o.total_amount > (select avg(total_amount) from orders);
 
 
 