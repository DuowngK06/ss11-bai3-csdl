CREATE DATABASE HospitalDB;
USE HospitalDB;

DELIMITER //

-- Tạo procedure
CREATE PROCEDURE CalculateBill(
    IN patient_type VARCHAR(20),
    IN total_cost DECIMAL(10,2),
    OUT final_cost DECIMAL(10,2),
    OUT message VARCHAR(100)
)
BEGIN

    -- Kiểm tra chi phí âm
    IF total_cost < 0 THEN
        SET final_cost = 0;
        SET message = 'Lỗi: Chi phí không hợp lệ';

    -- BHYT: trả 20%
    ELSEIF patient_type = 'BHYT' THEN
        SET final_cost = total_cost * 0.2;
        SET message = 'Đã tính toán xong';

    -- VIP: giảm 10%
    ELSEIF patient_type = 'VIP' THEN
        SET final_cost = total_cost * 0.9;
        SET message = 'Đã tính toán xong';

    -- THUONG: trả 100%
    ELSE
        SET final_cost = total_cost;
        SET message = 'Đã tính toán xong';

    END IF;

END //

DELIMITER ;





-- BHYT
CALL CalculateBill('BHYT', 1000000, @money, @msg);
SELECT @money, @msg;

-- VIP
CALL CalculateBill('VIP', 1000000, @money, @msg);
SELECT @money, @msg;

-- THUONG
CALL CalculateBill('THUONG', 1000000, @money, @msg);
SELECT @money, @msg;

-- Chi phí âm
CALL CalculateBill('VIP', -500000, @money, @msg);
SELECT @money, @msg;