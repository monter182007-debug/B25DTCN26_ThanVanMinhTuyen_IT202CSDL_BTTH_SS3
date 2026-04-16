-- Tao database
create database product_management;
use product_management;

-- 1.Tao bang 
create table products(
	productId varchar(10) primary key not null,
    productName varchar(200) not null,
    size varchar(10),
	price decimal(15,2) check(price>=0)
); 

-- 2. Du lieu thuc te
insert into products
values('P01', 'Áo sơ mi trắng', 'L', 250000),
	  ('P02', 'Quần Jean xanh', 'M', 450000),
      ('P03', 'Áo thun Basic', 'XL', 150000),
	  ('P04', 'Áo hoodie', NULL, 200000);
      
-- 3 Thay doi thuc te
-- Thay gia san pham 2
update products set price=400000 where productId='P02';

-- Tang gia tat ca san pham
update products set price=price*1.1 where true;

-- 4 Xoa san pham 3
delete from products
where productId='P03';

-- 5. Truy van 
select * from products;
select productName, size from products;
select *from products where price> 300000;


