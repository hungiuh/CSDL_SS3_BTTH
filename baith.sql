CREATE DATABASE products_db;

use products_db;

CREATE TABLE products(
	productID VARCHAR(10) primary key,
    productName VARCHAR(50) NOT NULL,
    size VARCHAR(50),
    price DECIMAL(10,2) NOT NULL CHECK(price > 0)
);

-- Phần 2 : Dữ liệu thực tế
INSERT INTO products(productID, productName, size, price)
VALUES
('P01', 'Áo sơ mi trắng', 'L', 250000),
('P02', 'Quần Jean xanh', 'M', 450000),
('P03', 'Áo thun Basic', 'XL', 150000),
('P04', 'Áo hoodie', NULL, 200000);

-- Phần 3 : Thay đổi thực tế  
SET SQL_SAFE_UPDATES = 0;
UPDATE products
SET price = price * 1.1
WHERE productID IS NOT NULL;

UPDATE products
SET price = 40000
WHERE productId = 'P02';

-- Phần 4 :  Xử lý lỗi hệ thống 
DELETE FROM products
WHERE productId = 'P03';

-- Phần 5 : Truy vấn phục vụ kinh doanh (Yêu cầu từ chủ shop)
-- 1. Xem toàn bộ sản phẩm
SELECT * FROM products;

-- 2. In nhãn sản phẩm(chỉ tên: Tên, Size)
SELECT productName, size From products;

-- 3. Tìm sản phẩm giá > 300000
   SELECT * FROM products WHERE price > 30000;

