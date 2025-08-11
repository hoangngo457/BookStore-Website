use master
if exists (select * from sysdatabases where name = 'Book_Store')
	drop database Book_Store
go
create database Book_Store
go
use Book_Store
go



CREATE TABLE Category
(
  IdCate INT IDENTITY(1,1),
  name NVARCHAR(100) ,
  PRIMARY KEY (IdCate)
);

CREATE TABLE Author
(
  IdAu INT IDENTITY(1,1),
  name NVARCHAR(50) ,
  phone CHAR(10) ,
  address NVARCHAR(50) ,
  story NVARCHAR(max) ,
  PRIMARY KEY (IdAu)
);
CREATE TABLE Users
(
  IdUser INT IDENTITY(1,1),
  username VARCHAR(20) ,
  password VARCHAR(max) ,
  role NVARCHAR(20) ,
  name NVARCHAR(50) ,
  address NVARCHAR(50) ,
  email VARCHAR(50) ,
  phone CHAR(10) ,
  PRIMARY KEY (IdUser),
);


CREATE TABLE Orders
(
  IdOrder INT IDENTITY(1,1),
  status NVARCHAR(50) ,
  totalAmount float,
  oderDate DATE ,
  MaKH INT ,
  payment nvarchar(100),
  PRIMARY KEY (IdOrder),
  FOREIGN KEY (MaKH) REFERENCES Users(IdUser)
);



CREATE TABLE Publisher--Nhà xuất bản
(
  IdPub INT IDENTITY(1,1),
  name NVARCHAR(50) ,
  phone CHAR(10) ,
  address NVARCHAR(50) ,
  PRIMARY KEY (IdPub)
);

CREATE TABLE Book
(
  IdBook INT IDENTITY(1,1),
  nameBook NVARCHAR(500) ,
  description NVARCHAR(max) ,
  price INT ,
  quality INT ,
  IdCate INT ,
  IdPub INT ,
  PRIMARY KEY (IdBook),
  FOREIGN KEY (IdCate) REFERENCES Category(IdCate),
  FOREIGN KEY (IdPub) REFERENCES Publisher(IdPub)
);

CREATE TABLE Book_Image
(
  IdImg INT IDENTITY(1,1),
  Image nvarchar(max) ,
  IdBook INT ,
  PRIMARY KEY (IdImg),
  FOREIGN KEY (IdBook) REFERENCES Book(IdBook),
);


CREATE TABLE OrderDetail
(
  IdBook INT ,
  IdOrder INT ,
  quantity INT ,
  price INT ,
  PRIMARY KEY (IdBook, IdOrder),
  FOREIGN KEY (IdBook) REFERENCES Book(IdBook),
  FOREIGN KEY (IdOrder) REFERENCES Orders(IdOrder)
);

CREATE TABLE Cart
(
  IdCart INT IDENTITY(1,1),
  IdUser INT ,
  IdProd INT ,
  quantity INT ,
  PRIMARY KEY (IdCart),
  FOREIGN KEY (IdUser) REFERENCES Users(IdUser),
  FOREIGN KEY (IdProd) REFERENCES Book(IdBook)
);


CREATE TABLE Discount
(
  IdDis INT IDENTITY(1,1),
  Code Varchar(100),
  quantity INT ,
  date_from date ,
  date_to date,
  PRIMARY KEY (IdDis)
);

INSERT INTO Category (name) VALUES
(N'Tiểu thuyết'),
(N'Kinh dị'),
(N'Khoa học'),
(N'Lịch sử');

INSERT INTO Author (name, phone, address, story) VALUES
(N'Nguyễn Nhật Ánh', '0912345678', N'Hồ Chí Minh', N'Tác giả nổi tiếng với truyện tuổi học trò.'),
(N'Bùi Anh Tấn', '0987654321', N'Hà Nội', N'Tác giả của nhiều truyện trinh thám.'),
(N'Trịnh Hồng Sơn', '0933333333', N'Đà Nẵng', N'Tác giả sách y học.'),
(N'Lê Hoàng', '0944444444', N'Cần Thơ', N'Chuyên viết sách lịch sử.');


INSERT INTO Users (username, password, role, name, address, email, phone) VALUES
('admin', 'admin123', N'admin', N'Nguyễn Văn A', N'Hà Nội', 'admin@example.com', '0900000000'),
('user1', 'user123', N'user', N'Trần Thị B', N'Hồ Chí Minh', 'user1@example.com', '0911111111'),
('user2', 'user456', N'user', N'Phạm Văn C', N'Đà Nẵng', 'user2@example.com', '0922222222');

INSERT INTO Publisher (name, phone, address) VALUES
(N'NXB Trẻ', '0901234567', N'Hồ Chí Minh'),
(N'NXB Kim Đồng', '0912345678', N'Hà Nội'),
(N'NXB Giáo Dục', '0923456789', N'Đà Nẵng');

INSERT INTO Book (nameBook, description, price, quality, IdCate, IdPub) VALUES
(N'Mắt biếc', N'Tiểu thuyết tình cảm học trò', 80000, 100, 1, 1),
(N'Người gác mộ', N'Truyện kinh dị nổi tiếng', 90000, 80, 2, 2),
(N'Vũ trụ trong hạt dẻ', N'Sách khoa học của Stephen Hawking', 120000, 60, 3, 3),
(N'Lịch sử Việt Nam', N'Tổng quan lịch sử Việt', 100000, 70, 4, 3),
(N'Cho tôi xin một vé đi tuổi thơ', N'Sách dành cho lứa tuổi học trò', 75000, 120, 1, 1),
(N'Bên kia đường có đứa dở hơi', N'Truyện ngắn hiện đại pha chút hài hước', 65000, 90, 1, 2),
(N'Đảo mộng mơ', N'Truyện phiêu lưu hư cấu', 72000, 80, 1, 1),
(N'Chuyện xưa tích cũ', N'Truyền thuyết dân gian Việt Nam', 58000, 60, 4, 3),
(N'Đừng nói với anh ấy tôi vẫn còn yêu', N'Truyện ngắn tình cảm nhẹ nhàng', 69000, 85, 1, 2),
(N'Bí ẩn Ai Cập cổ đại', N'Sách khoa học & lịch sử Ai Cập', 110000, 55, 3, 3),
(N'Bộ não – Cỗ máy kỳ diệu', N'Khám phá bí mật não bộ con người', 99000, 50, 3, 3),
(N'Nỗi sợ hãi cuối cùng', N'Truyện trinh thám kinh dị', 89000, 65, 2, 2),
(N'Người lạ trong gương', N'Truyện trinh thám hiện đại', 92000, 70, 2, 1),
(N'Chuyến tàu định mệnh', N'Truyện phiêu lưu – kinh dị', 97000, 60, 2, 2),
(N'Khởi nghiệp tinh gọn', N'Sách kỹ năng kinh doanh', 130000, 40, 3, 3),
(N'Lược sử thời gian', N'Sách vật lý – thiên văn của Stephen Hawking', 150000, 45, 3, 3),
(N'Cà phê cùng Tony', N'Sách truyền cảm hứng, hài hước', 88000, 100, 1, 1),
(N'Thám tử lừng danh Conan Tập 1', N'Truyện tranh trinh thám nổi tiếng Nhật Bản', 35000, 200, 2, 2),
(N'One Piece Tập 1', N'Truyện tranh phiêu lưu nổi tiếng', 35000, 200, 1, 2),
(N'Lịch sử thế giới', N'Sách lịch sử thế giới tổng quát', 99000, 70, 4, 3),
(N'Triết học phương Tây', N'Sách nghiên cứu về triết học', 105000, 30, 4, 3),
(N'Marketing giỏi phải kiếm được tiền', N'Sách kỹ năng marketing thực chiến', 98000, 55, 3, 1),
(N'Nhà giả kim', N'Truyện ngắn triết lý – truyền cảm hứng', 87000, 80, 1, 1),
(N'Không gia đình', N'Truyện nước ngoài cảm động', 88000, 60, 1, 2),
(N'Đắc nhân tâm', N'Sách kỹ năng sống – giao tiếp', 89000, 75, 3, 1),
(N'Tuổi trẻ đáng giá bao nhiêu', N'Sách self-help, dành cho người trẻ', 92000, 90, 1, 1),
(N'Mỗi lần vấp ngã là một lần trưởng thành', N'Sách truyền động lực sống', 89000, 70, 1, 1),
(N'Trong chớp mắt', N'Sách khoa học thần kinh, phản xạ', 99000, 45, 3, 3),
(N'Mật mã Da Vinci', N'Truyện trinh thám lịch sử', 108000, 65, 2, 1),
(N'Giết con chim nhại', N'Truyện xã hội Mỹ, phản ánh bất công', 95000, 50, 1, 1);


INSERT INTO Book_Image (Image, IdBook) VALUES
(N'/images/mat_biec.jpg', 1),
(N'/images/nguoi_gac_mo.jpg', 2),
(N'/images/vu_tru.jpg', 3),
(N'/images/lich_su.jpg', 4);

INSERT INTO Orders (status, totalAmount, oderDate, MaKH, payment) VALUES
(N'Đã thanh toán', 160000, '2025-05-10', 2, N'Chuyển khoản'),
(N'Chờ xác nhận', 120000, '2025-05-12', 3, N'Tiền mặt');

INSERT INTO OrderDetail (IdBook, IdOrder, quantity, price) VALUES
(1, 1, 1, 80000),
(2, 1, 1, 80000),
(3, 2, 1, 120000);

INSERT INTO Cart (IdUser, IdProd, quantity) VALUES
( 2, 4, 2),
( 3, 1, 1);

INSERT INTO Discount (Code, quantity, date_from, date_to) VALUES
('SALE50', 10, '2025-05-01', '2025-05-31'),
('NEWUSER10', 100, '2025-01-01', '2025-12-31');

