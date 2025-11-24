CREATE DATABASE IF NOT EXISTS LibraryManagement;
USE LibraryManagement;
CREATE TABLE Books(
  BookId VARCHAR(10) PRIMARY KEY,
  Title VARCHAR(100) NOT NULL,
  Author VARCHAR(100),
  Price DECIMAL(10,2),
  Quantity INT

);

CREATE TABLE Readers(
  ReaderId VARCHAR(10) PRIMARY KEY,
  ReaderName VARCHAR(100) NOT NULL,
  PhoneNumber VARCHAR(15) UNIQUE,
  Address VARCHAR(255)
);

CREATE TABLE BorrowRecords(
  ReaderId VARCHAR(10),
  BookId VARCHAR(10),
  BorrowDate DATE,
  ReturnDate DATE, 
  BorrowedQuantity INT NOT NULL,
  PRIMARY KEY (ReaderId, BookId),
  FOREIGN KEY (ReaderId) REFERENCES Readers(ReaderId),
  FOREIGN KEY (BookId) REFERENCES Books(BookId)

);


INSERT INTO Books
VALUES 
('S001', 'Dac Nhan Tam', 'Dale Carnegie', 80000, 20),
('S002', 'Nha Gia Kim', 'Paulo Coelho', 75000, 15),
('S003', 'De Men Phieu Luu Ky', 'To Hoai', 50000, 30);

INSERT INTO Readers
VALUES
('DG01', 'Nguyen Thi Hue', '0987654321', 'Ha Noi'),
('DG02', 'Tran Van Nam', '0981122334', 'Hai Duong'),
('DG03', 'Le Thi Lan', '0989988776', 'Ha Noi'),
('DG04', 'Pham Minh Khoi', '0912345678', 'Da Nang'),
('DG05', 'Hoang Van Dat', '0905123456', 'Ha Noi');

INSERT INTO BorrowRecords
VALUES 
('DG01', 'S001', '2023-11-01', '2023-11-08', 1),
('DG01', 'S002', '2023-11-05', '2023-11-12', 2),
('DG02', 'S001', '2023-11-10', NULL, 1),
('DG03', 'S003', '2023-11-15', '2023-11-20', 3),
('DG04', 'S002', '2023-11-15', NULL, 1),
('DG04', 'S003', '2023-11-18', NULL, 2),
('DG05', 'S001', '2023-11-20', '2023-11-25', 1);


-- Cập nhật giá tiền (Price) của sách 'S001' thành 90000.
UPDATE Books
SET Price = 90000
WHERE BookId = 'S001';

-- Cập nhật ngày trả (ReturnDate) cho độc giả 'DG02' mượn sách 'S001' thành '2023-11-17'.
UPDATE BorrowRecords
SET ReturnDate = '2023-11-17'
WHERE ReaderId = 'DG02' 
AND BookId = 'S001';
-- Xóa thông tin mượn sách của độc giả 'DG05' với sách 'S001'.
DELETE FROM BorrowRecords
WHERE ReaderId = 'DG05' 
AND BookId = 'S001';
-- Lấy ra danh sách các sách (BookId, Title, Author) của tác giả 'To Hoai'.
select BookId, Title, Author 
from books 
where Author = 'To Hoai';
-- Lấy ra danh sách các độc giả (ReaderId, ReaderName) có địa chỉ tại 'Ha Noi'.
select ReaderId, ReaderName
from readers
where Address = 'Ha Noi';
-- Lấy ra danh sách mượn sách (ReaderId, BookId, BorrowDate) mà chưa có ngày trả.
select ReaderId, BookId, BorrowDate
from BorrowRecords
where ReturnDate is null;
-- Tìm các sách có tên (Title) chứa từ "Nhan".
select *
from books
where Title like '%Nhan%';
-- Lấy ra danh sách mượn sách, sắp xếp theo Số lượng sách mượn (BorrowedQuantity) giảm dần.
select *
from borrowrecords
order by BorrowedQuantity desc;
-- Lấy ra thông tin của 1 cuốn sách có giá tiền cao nhất.
select *
from Books
order by Price desc
limit 1;

-- Thống kê tổng số lượng sách đã được mượn cho mỗi mã sách (BookId) dựa trên bảng BorrowRecords.
SELECT BookId, SUM(BorrowedQuantity) AS TotalBorrowed
FROM BorrowRecords
GROUP BY BookId;

-- Đếm số lần mượn sách của từng độc giả (ReaderId). Hiển thị: ReaderId, BorrowedTimes.
SELECT ReaderId, COUNT(*) AS BorrowedTimes
FROM BorrowRecords
GROUP BY ReaderId;
-- Tìm những độc giả (ReaderId) đã mượn tổng cộng ít nhất 3 cuốn sách.
SELECT ReaderId, SUM(BorrowedQuantity) AS TotalBooks
FROM BorrowRecords
GROUP BY ReaderId
HAVING SUM(BorrowedQuantity) >= 3;





