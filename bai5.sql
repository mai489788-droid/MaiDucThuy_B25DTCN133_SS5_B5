/*
Công cụ sử dụng để rẽ nhánh và giải quyết bài toán là case when 
CASE 
    WHEN điều_kiện THEN kết_quả
    WHEN điều_kiện THEN kết_quả
    ELSE kết_quả_khác
END

*/

/*
Bẫy dữ liệu Nếu total_orders = NULL:

total_orders < 100
kết quả không đúng sql sẽ ko rơi vào nhánh nào => kết quả có thể bị null hoặc sai logic 

cách sửa : 
	COALESCE(total_orders, 0)
    nếu null thì thay bằng 0 là được 
    
logic code : 

	500 -> kim cương 
    100-500-> vàng 
    <100 -> bạc 
    còn lại xem như 0 và trả về bạc 
    
*/
CREATE TABLE Users (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    total_orders INT
);

INSERT INTO Users (id, name, total_orders) VALUES
(1, 'Nguyen Van A', 600),
(2, 'Tran Thi B', 450),
(3, 'Le Van C', 120),
(4, 'Pham Thi D', 99),
(5, 'Hoang Van E', 50),
(6, 'Do Thi F', 10),
(7, 'Vu Van G', 0),
(8, 'Bui Thi H', NULL),
(9, 'Dang Van I', 500),
(10, 'Ngo Thi K', 501);


SELECT 
	name AS  Ten_Khach_Hang,
    CASE 
		WHEN COALESCE(total_orders, 0) > 500 THEN 'Kim Cương'
        WHEN COALESCE(total_orders, 0) >= 100 THEN 'Vàng'
		ELSE 'Bạc'
	END AS Xep_Hang
FROM Users;

