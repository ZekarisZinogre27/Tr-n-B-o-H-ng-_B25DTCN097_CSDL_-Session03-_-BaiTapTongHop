CREATE DATABASE db_cuahang;
USE db_cuahang;

CREATE TABLE products (
	id_item VARCHAR(10) PRIMARY KEY,
    nameitem VARCHAR(100) NOT NULL,
    size ENUM('L', 'M', 'XL', 'NULL'),
    price DECIMAL (10,2) NOT NULL
);

INSERT INTO products (id_item,nameitem,size,price)
VALUES 
	('P01', 'Áo sơ mi trắng', 'L', 250000),
	('P02', 'Quần Jean xanh', 'M', 450000),
    ('P03', 'Áo thun Basic', 'XL', 150000),
    ('P04', 'Áo hoodie', 'NULL', -200000);

UPDATE products
	set price = 400000
WHERE id_item = 'P02';

UPDATE products
	set price = price * 1.1;

DELETE FROM products
WHERE id_item = 'P03'