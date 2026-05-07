create database bai5_ss7;
use bai5_ss7;

CREATE TABLE courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(200) NOT NULL,
    instructor VARCHAR(100),
    price DECIMAL(10,2)
);

-- Thêm 10 dữ liệu mẫu
INSERT INTO courses (title, instructor, price)
VALUES
('SQL Cơ Bản', 'Nguyễn Văn A', 300000),
('SQL Nâng Cao', 'Trần Thị B', 550000),
('Python Cho Người Mới', 'Lê Văn C', 450000),
('Phân Tích Dữ Liệu Với Python', 'Phạm Thị D', 700000),
('Machine Learning A-Z', 'Hoàng Văn E', 1200000),
('Thiết Kế Web HTML CSS', 'Võ Minh F', 350000),
('JavaScript Chuyên Sâu', 'Đặng Hải G', 650000),
('ReactJS Full Course', 'Bùi Quốc H', 900000),
('Lập Trình Java', 'Ngô Thanh I', 500000),
('Data Science Bootcamp', 'Phan Đức K', 1500000);


SELECT title, price, FLOOR(price - (SELECT AVG(price)
FROM courses)) AS Price_Difference
FROM courses


