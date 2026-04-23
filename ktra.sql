-- Tạo Database
CREATE DATABASE day7;
USE day7;

--  Tạo bảng Users
CREATE TABLE Users (
    user_id VARCHAR(5) PRIMARY KEY,
    user_name VARCHAR(100) NOT NULL,
    user_email VARCHAR(100) UNIQUE NOT NULL,
    user_phone VARCHAR(15) UNIQUE NOT NULL
);

--  Tạo bảng Products
CREATE TABLE Products (
    product_id VARCHAR(5) PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    product_price DECIMAL(10,2) NOT NULL,
    stock_quantity INT NOT NULL
);

--  Tạo bảng Orders
CREATE TABLE Orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id VARCHAR(5),
    order_date DATE,
    total_price DECIMAL(10,2),
    order_status VARCHAR(20),
    CONSTRAINT fk_user_order FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

--  Tạo bảng Order_Details
CREATE TABLE Order_Details (
    order_detail_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id VARCHAR(5),
    quantity INT,
    unit_price DECIMAL(10,2),

    CONSTRAINT fk_order_detail FOREIGN KEY (order_id) REFERENCES Orders(order_id) ON DELETE CASCADE,
    CONSTRAINT fk_product_detail FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

-- 2. Chèn dữ liệu (Insert) [cite: 28, 29, 31, 32, 34]
INSERT INTO Users VALUES 
('U001', 'Nguyễn Văn An', 'an.nguyen@gmail.com', '0912345678'),
('U002', 'Trần Thị Bích', 'bich.tran@gmail.com', '0923456789'),
('U003', 'Lê Hoàng Minh', 'minh.le@gmail.com', '0934567890'),
('U004', 'Phạm Thu Hà', 'ha.pham@gmail.com', '0945678901'),
('U005', 'Võ Quốc Huy', 'huy.vo@gmail.com', '0956789012');

INSERT INTO Products VALUES 
('P001', 'Áo thun nam', 199000, 50),
('P002', 'Quần jean nữ', 399000, 40),
('P003', 'Giày sneaker', 899000, 30),
('P004', 'Túi xách thời trang', 599000, 20),
('P005', 'Đồng hồ đeo tay', 1299000, 15);

INSERT INTO Orders (user_id, order_date, total_price, order_status) VALUES 
('U001', '2025-03-01', 398000, 'Completed'),
('U002', '2025-03-02', 899000, 'Completed'),
('U003', '2025-03-03', 399000, 'Processing'),
('U001', '2025-03-04', 2598000, 'Cancelled'),
('U004', '2025-03-05', 1797000, 'Pending');

INSERT INTO Order_Details (order_id, product_id, quantity, unit_price) VALUES 
(1, 'P001', 2, 199000),
(2, 'P003', 1, 899000),
(3, 'P002', 1, 399000),
(4, 'P005', 2, 1299000),
(5, 'P004', 3, 599000);

UPDATE Users SET user_phone = '096532628' WHERE user_id = 'U003';
UPDATE Orders SET order_status = 'Cancelled' WHERE order_id = 3;
DELETE FROM Orders WHERE order_status = 'Cancelled' AND order_date < '2025-03-04';

SELECT order_id, order_date, order_status FROM Orders 
WHERE order_status = 'Completed' AND order_date > '2025-03-01';
SELECT user_name, user_phone, user_email FROM Users WHERE user_phone LIKE '09%';

SELECT order_id, user_id, order_date FROM Orders ORDER BY order_date DESC;
SELECT * FROM Orders WHERE order_status = 'Completed' LIMIT 3;

SELECT user_id, user_name FROM Users LIMIT 3 OFFSET 2;