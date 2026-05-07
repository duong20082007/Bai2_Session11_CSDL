DELIMITER //
CREATE PROCEDURE AddInventory(
	IN p_item_id INT, 
    IN p_quantity INT
)
BEGIN
	UPDATE Inventory
	SET stock_quantity = stock_quantity + p_quantity
	WHERE item_id = p_item_id;
	END //
DELIMITER ;

-- A
CALL AddInventory(10, -500);
-- Giải thích :
-- Khi tham số truyền vào là một số âm, phép cộng số âm sẽ biến thành phép trừ, dẫn đến việc hệ thống tự động trừ đi 500 sản phẩm trong kho thay vì cộng thêm vào

-- B
DROP PROCEDURE AddInventory;
-- Viết lại
DELIMITER //

CREATE PROCEDURE AddInventory(
    IN p_item_id INT, 
    IN p_quantity INT
)
BEGIN
    IF p_quantity > 0 THEN
        UPDATE Inventory
        SET stock_quantity = stock_quantity + p_quantity
        WHERE item_id = p_item_id;
    END IF;
    
END //

DELIMITER ;
