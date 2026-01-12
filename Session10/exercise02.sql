
-- Sử dụng database và các bảng ở bài tập 1
use tsubasa_session10 ;
-- Bước 1 thêm dữ liệu vào bảng Products
INSERT INTO Products (name, quantity) VALUES
('Iphone 15', 5),
('Iphone 16', 15),
('Iphone 17', 8),
('Iphone 18', 12);

-- Bước 2 tọa trigger BeforeProductDelete
DELIMITER //

CREATE TRIGGER BeforeProductDelete
BEFORE DELETE ON Products
FOR EACH ROW
BEGIN
    -- Kiểm tra số lượng sản phẩm
    IF OLD.quantity > 10 THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Cannot delete product with quantity greater than 10.';
    END IF;
END //

DELIMITER ;


-- B3 thử xóa sản phẩm với số lượng <= 10 
DELETE FROM Products WHERE name = 'Iphone 15';  -- Sẽ thành công

-- B4 thử xóa sản phẩm với số lượng > 10 
DELETE FROM Products WHERE name = 'Iphone 16';  -- Sẽ bị lỗi