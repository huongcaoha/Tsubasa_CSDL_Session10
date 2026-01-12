-- Sử dụng database và các bảng ở bài tập 1
use tsubasa_session10 ;

-- Bước 1 tạo trigger BeforeInsertProduct  
DELIMITER //
	create trigger BeforeInsertProduct  
    before insert on products
    for each row
    begin
		if new.quantity < 0 
			then signal sqlstate '45000'
				set message_text = 'Không thể thêm mới sản phâm khi quantity < 0';
        end if ;
    end ;
//
DELIMITER ;

-- Bước 3 thêm mới 1 sản phẩm để kiểm tra
INSERT INTO Products (name, quantity)
 VALUES("Iphone 20", -10);

