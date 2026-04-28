/*
    Vấn Đề : Dữ liệu Canceled chung bảng với Completed -> chậm truy vấn.
    Giải pháp: 
    - Sử dụng dùng Status / IsDeleted để lọc
	- Tách Canceled bảng riêng
    So sánh:
    Tiêu chí	 |  Soft Delete		|  Tách bảng
	Dung lượng	 |  Tăng			|  Giảm
	Tốc độ	     |  Chậm dần	    |  Nhanh
	Độ phức tạp	 |  Thấp	        |  Cao
*/
-- Sửa Code
create database session3_bt4;
use session3_bt4;
CREATE TABLE ORDERS (
    OrderID INT PRIMARY KEY   auto_increment,  
    CustomerName VARCHAR(100),
    OrderDate DATETIME,
    TotalAmount DECIMAL(18, 2),
    Status VARCHAR(20),
    IsDeleted BIT DEFAULT 0
);
INSERT INTO ORDERS (CustomerName, OrderDate, TotalAmount, Status) VALUES
('Nguyễn Văn A', '2023-01-10', 500000, 'Completed'),
('Khách hàng vãng lai', '2023-02-15', 1200000, 'Canceled'),
('Trần Thị B', '2023-05-20', 300000, 'Canceled'),
('Lê Văn C', '2024-01-05', 850000, 'Completed');

update ORDERS
set IsDeleted = 1 where Status = 'Canceled';
SELECT * 
FROM ORDERS 
WHERE Status = 'Completed';