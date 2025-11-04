CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10,2) NOT NULL CHECK (price >= 0),
    stock INTEGER NOT NULL DEFAULT 0 CHECK (stock >= 0)
);
INSERT INTO products (name, category, price, stock) VALUES
    ('Laptop Dell', 'Electronics', 1500.00, 5),
    ('Chuột Logitech', 'Electronics', 25.50, 50),
    ('Bàn phím Razer', 'Electronics', 120.00, 20),
    ('Tủ lạnh LG', 'Home Appliances', 800.00, 3),
    ('Máy giặt Samsung', 'Home Appliances', 600.00, 2);
SELECT * FROM products;
-- YÊU CẦU 1: THÊM SẢN PHẨM MỚI
INSERT INTO products (name, category, price, stock) VALUES
    ('Điều hòa Panasonic', 'Home Appliances', 400.00, 10);
-- YÊU CẦU 2: CẬP NHẬT STOCK CỦA 'LAPTOP DELL'

UPDATE products
SET stock = 7
WHERE name = 'Laptop Dell';
-- YÊU CẦU 3: XÓA CÁC SẢN PHẨM CÓ STOCK BẰNG 0
DELETE FROM products
WHERE stock = 0;
-- YÊU CẦU 4: LIỆT KÊ TẤT CẢ SẢN PHẨM THEO GIÁ TĂNG DẦN
select * from products order by price asc;
-- YÊU CẦU 5: LIỆT KÊ DANH MỤC DUY NHẤT (DISTINCT)
select distinct category from products 
order by category asc;
-- YÊU CẦU 6: LIỆT KÊ SẢN PHẨM CÓ GIÁ TỪ 100 ĐẾN 1000
select * from products where price between 100 and 1000
order by price asc;
-- YÊU CẦU 7: LIỆT KÊ SẢN PHẨM CÓ TÊN CHỨA 'LG' HOẶC 'SAMSUNG'
select * from products where name ilike '%LG%' or name ilike 'samsung'
order by name ;
-- YÊU CẦU 8: HIỂN THỊ 2 SẢN PHẨM ĐẦU TIÊN
select * from products
order by price desc
limit 2;
SELECT * FROM products
ORDER BY price DESC
LIMIT 2 OFFSET 1;
