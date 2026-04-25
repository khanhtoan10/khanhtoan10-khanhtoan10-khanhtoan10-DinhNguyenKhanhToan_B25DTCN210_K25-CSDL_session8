CREATE DATABASE bvn;
USE bvn;

CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE,
    address VARCHAR(255),
    customer_type ENUM('Normal', 'VIP') DEFAULT 'Normal'
);

CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(150) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10, 2) CHECK (price > 0),
    stock INT DEFAULT 0 CHECK (stock >= 0)
);

CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    status ENUM('completed', 'cancelled') DEFAULT 'completed',
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_details (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT CHECK (quantity > 0),
    total_price DECIMAL(15, 2),
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO customers (full_name, phone, address, customer_type) VALUES
('Nguyen Van A', '0912345678', 'Hà Nội', 'VIP'),
('Tran Thi B', '0987654321', 'Hải Phòng', 'VIP'),
('Le Van C', '0901122334', 'Đà Nẵng', 'Normal'),
('Pham Minh D', '0933445566', 'TP.HCM', 'Normal'),
('Hoang Anh E', '0944556677', 'Cần Thơ', 'Normal'),
('Doan Thu F', '0955667788', 'Hà Nội', 'Normal'),
('Bui Quang G', '0966778899', 'Hải Dương', 'Normal');

INSERT INTO products (product_name, category, price, stock) VALUES
('Sữa tươi', 'Thực phẩm', 15000, 50),
('Bánh mì', 'Thực phẩm', 10000, 20),
('Mì tôm', 'Thực phẩm', 5000, 100),
('Nước giặt', 'Hóa mỹ phẩm', 150000, 15),
('Dầu gội', 'Hóa mỹ phẩm', 80000, 0),
('Sữa tắm', 'Hóa mỹ phẩm', 95000, 25),
('Vở kẻ ngang', 'Văn phòng phẩm', 12000, 200),
('Bút bi', 'Văn phòng phẩm', 5000, 500),
('Thước kẻ', 'Văn phòng phẩm', 7000, 50),
('Tẩy chì', 'Văn phòng phẩm', 3000, 10);

INSERT INTO orders (customer_id, status) VALUES
(1, 'completed'),
(2, 'completed'),
(3, 'cancelled'),
(4, 'completed'),
(5, 'completed');

INSERT INTO order_details (order_id, product_id, quantity, total_price) VALUES
(1, 1, 2, 30000), (1, 2, 1, 10000), (1, 3, 5, 25000), 
(2, 4, 1, 150000), (2, 6, 1, 95000),                 
(3, 10, 2, 6000),                                    
(4, 7, 10, 120000), (4, 8, 5, 25000), (4, 9, 2, 14000), 
(5, 1, 1, 15000), (5, 2, 2, 20000), (5, 3, 3, 15000);   

UPDATE products 
SET stock = stock - 5 
WHERE id = 1;

SELECT * FROM products WHERE id = 1;