-- Sử dụng database cũ
use tsubasa_session10 ;

-- B1 : Thêm 2 bảng
-- Tạo bảng employees
CREATE TABLE employees (
    id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    salary DECIMAL(10,2) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone_number VARCHAR(15)
);

-- Tạo bảng salary_log
CREATE TABLE salary_log (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    employee_id INT NOT NULL,
    old_salary DECIMAL(10, 2) NOT NULL,
    new_salary DECIMAL(10, 2) NOT NULL,
    change_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (employee_id) REFERENCES employees(id)
);

-- B2 : thêm 10 bản ghi vào bảng employees
INSERT INTO employees (first_name, last_name, salary, email, phone_number) VALUES
('Alice', 'Smith', 5000.00, 'alice@example.com', '1234567890'),
('Bob', 'Johnson', 6000.00, 'bob@example.com', '1234567891'),
('Charlie', 'Williams', 5500.00, 'charlie@example.com', '1234567892'),
('Diana', 'Brown', 4500.00, 'diana@example.com', '1234567893'),
('Edward', 'Jones', 7000.00, 'edward@example.com', '1234567894'),
('Fiona', 'Garcia', 4800.00, 'fiona@example.com', '1234567895'),
('George', 'Martinez', 5200.00, 'george@example.com', '1234567896'),
('Hannah', 'Davis', 6000.00, 'hannah@example.com', '1234567897'),
('Ian', 'Miller', 5800.00, 'ian@example.com', '1234567898'),
('Jane', 'Wilson', 7500.00, 'jane@example.com', '1234567899');

-- Tạo trigger trg_after_update_salary
DELIMITER //

CREATE TRIGGER trg_after_update_salary
AFTER UPDATE ON employees
FOR EACH ROW
BEGIN
    -- Ghi lại thông tin thay đổi vào bảng salary_log
    INSERT INTO salary_log (employee_id, old_salary, new_salary)
    VALUES (OLD.id, OLD.salary, NEW.salary);
END //

DELIMITER ;

-- Kiểm tra trigger
UPDATE employees SET salary = 6000.00 WHERE id = 1;  -- Cập nhật lương cho Alice
UPDATE employees SET salary = 7000.00 WHERE id = 2;  -- Cập nhật lương cho Bob

-- Xem kết quả
SELECT * FROM salary_log;