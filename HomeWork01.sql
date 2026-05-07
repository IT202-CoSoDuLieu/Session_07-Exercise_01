-- 1. Phân tích nguyên nhân lỗi
-- Bản chất toán học của toán tử =
-- Trong SQL, toán tử = là một Scalar Operator (Toán tử vô hướng). Nó yêu cầu sự tương quan 1:1.

-- Vế trái: Một giá trị đơn lẻ (cột price của dòng đang xét).

-- Vế phải: Phải là một giá trị đơn lẻ (Scalar value).

-- Tại sao hệ thống bị "sập"?
-- Khi ông A chỉ có 1 khóa học, Subquery trả về 1 con số duy nhất (ví dụ: 500.000). Phép so sánh price = 500000 là hợp lệ.

-- Tuy nhiên, khi ông A có 2 khóa học trở lên với các mức giá khác nhau (ví dụ: 500.000 và 1.000.000), Subquery trả về một danh sách (Set). Về mặt toán học, bạn không thể nói "Giá này bằng với {Tập hợp A}" mà phải nói "Giá này thuộc Tập hợp A". Do đó, SQL báo lỗi vì không biết phải so sánh giá trị hiện tại với con số nào trong danh sách trả về.

-- 2. Thiết lập Database mẫu (DDL & DML)

CREATE DATABASE IF NOT EXISTS HomeWork01_Session07_db;
USE HomeWork01_Session07_db;

CREATE TABLE Instructors (
    instructor_id INT PRIMARY KEY,
    instructor_name NVARCHAR(100)
);

CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    title NVARCHAR(200),
    price DECIMAL(18, 2),
    instructor_id INT,
    CONSTRAINT FK_Instructor FOREIGN KEY (instructor_id) 
    REFERENCES Instructors(instructor_id)
);

INSERT INTO Instructors (instructor_id, instructor_name) 
VALUES (5, N'Trần Văn A'), (1, N'Giảng viên khác');

INSERT INTO Courses (course_id, title, price, instructor_id) VALUES 
(1, N'SQL Cơ bản', 500000, 5),
(2, N'SQL Nâng cao', 1000000, 5),
(3, N'Python Entry', 500000, 1),
(4, N'Java Web', 1200000, 1),
(5, N'Data Analysis', 1000000, 1);

SELECT title, price
FROM Courses
WHERE price IN (
    SELECT price 
    FROM Courses 
    WHERE instructor_id = 5
);