CREATE DATABASE tsubasa_session10;
USE tsubasa_session10;

-- Bước 1 tạo bảng Products
CREATE TABLE Products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    quantity INT NOT NULL
);

-- Bước 1 tạo bảng InventoryChanges
CREATE TABLE InventoryChanges (
    id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT NOT NULL,
    old_quantity INT NOT NULL,
    new_quantity INT NOT NULL,
    change_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (product_id) REFERENCES Products(id)
);


-- Bước 3 tạo trigger AfterProductUpdate
DELIMITER //

CREATE TRIGGER AfterProductUpdate
AFTER UPDATE ON Products
FOR EACH ROW
BEGIN
    -- Ghi lại thông tin thay đổi vào bảng InventoryChanges
    INSERT INTO InventoryChanges (product_id, old_quantity, new_quantity)
    VALUES (NEW.id, OLD.quantity, NEW.quantity);
END //

DELIMITER ;

-- Bước 4 thêm dữ liệu vào bảng Products

INSERT INTO Products (name, quantity) VALUES
('Product A', 100),
('Product B', 150),
('Product C', 200);

-- Bước 5 
-- Cập nhật số lượng cho Product A từ 100 sang 120
UPDATE Products SET quantity = 120 WHERE name = 'Product A';

-- Cập nhật số lượng cho Product B từ 150 sang 130
UPDATE Products SET quantity = 130 WHERE name = 'Product B';


-- Bước 6 : Kiểm tra kết quả
SELECT * FROM InventoryChanges;

