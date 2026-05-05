-- Tạo View bảo mật
CREATE VIEW Reception_Patient_View AS
SELECT 
    Patient_ID,
    Full_Name,
    Age,
    Room_Number
FROM Patients
WHERE Age >= 0
WITH CHECK OPTION;

-- Kiểm thử dữ liệu
		-- Thực hiện truy vấn SELECT qua View để xác nhận các cột nhạy cảm đã bị ẩn.
        SELECT * FROM Reception_Patient_View;
        -- Thực hiện cập nhật tuổi hợp lệ (> 0) 
        UPDATE Reception_Patient_View
		SET Age = 35
		WHERE Patient_ID = 1;
        -- Không hợp lệ
        UPDATE Reception_Patient_View
		SET Age = -5
		WHERE Patient_ID = 1;