-- 1. Tạo database
CREATE DATABASE CustomerDB;
USE CustomerDB;

-- 2. Tạo bảng CUSTOMERS (chuẩn MySQL)
CREATE TABLE CUSTOMERS (
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    FullName VARCHAR(100),
    Email VARCHAR(100),
    City VARCHAR(50),
    LastPurchaseDate DATE,
    Status VARCHAR(20),
    Gender VARCHAR(10),
    DateOfBirth DATE,
    Points INT,
    Address VARCHAR(255)
);

-- 3. Thêm dữ liệu mẫu (có cả "bẫy dữ liệu")
INSERT INTO CUSTOMERS (FullName, Email, City, LastPurchaseDate, Status)
VALUES
('Nguyễn Văn A', 'anv@gmail.com', 'Hà Nội', '2025-05-20', 'Active'),
('Trần Thị B', 'btt@gmail.com', 'Hà Nội', '2026-02-10', 'Active'),
('Lê Văn C', NULL, 'Hà Nội', '2025-01-15', 'Active'),       -- NULL email
('Phạm Minh D', 'dpm@gmail.com', 'Hà Nội', '2024-12-01', 'Locked'), -- Locked
('Hoàng An E', 'eha@gmail.com', 'TP HCM', '2025-03-01', 'Active');

-- 4. Truy vấn khách hàng "ngủ đông"
SELECT FullName, Email
FROM CUSTOMERS
WHERE City = 'Hà Nội'
-- AND = và: phải thỏa tất cả điều kiện
    AND LastPurchaseDate < '2025-10-01'
    AND Email IS NOT NULL
    AND Status = 'Active';