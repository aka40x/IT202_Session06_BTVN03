-- Bẫy logic: Nếu như ta đêm số đơn lẻ Hủy sẽ là một logic sai khác
-- => Vậy nên phải dùng SUM cũng như kết hợp cả CASE WHEN để có thẻ tính số lần đặt phòng bị hủy
CREATE TABLE employees (
	Employees_Id INT PRIMARY KEY AUTO_INCREMENT,
	User_Id INT,
    Status VARCHAR(80),
    Total_Number_Bookings INT
);

INSERT INTO employees (User_Id, Status, Total_Number_Bookings)
VALUES
(1, 'COMPLETED', 12),
(1, 'COMPLETED', 12),
(1, 'CANCELLED', 12),
(2, 'CANCELLED', 9),
(2, 'CANCELLED', 9),
(2, 'CANCELLED', 9),
(2, 'COMPLETED', 9),
(3, 'CANCELLED', 15),
(3, 'CANCELLED', 15),
(3, 'CANCELLED', 15),
(3, 'CANCELLED', 15),
(3, 'CANCELLED', 15),
(3, 'CANCELLED', 15),
(3, 'COMPLETED', 15),
(3, 'COMPLETED', 15),
(4, 'COMPLETED', 20),
(4, 'COMPLETED', 20),
(4, 'COMPLETED', 20),
(4, 'CANCELLED', 20),
(5, 'CANCELLED', 11),
(5, 'CANCELLED', 11),
(5, 'CANCELLED', 11),
(5, 'CANCELLED', 11),
(5, 'CANCELLED', 11),
(5, 'CANCELLED', 11),
(5, 'COMPLETED', 11);

SELECT E.User_Id, 
		SUM(CASE
				WHEN E.Status = 'CANCELLED' THEN 1
			END) AS Số_Lần_Đặt_phòng_bị_hủy,
		COUNT(*) AS Tổng_số_lần_đặt_phòng
FROM employees E
GROUP BY E.User_Id
HAVING Tổng_số_lần_đặt_phòng > 10  
   AND Số_Lần_Đặt_phòng_bị_hủy >= 5;