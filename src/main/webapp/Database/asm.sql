

CREATE DATABASE BaoOnline;
GO

USE BaoOnline;
GO

-- 2. TẠO CẤU TRÚC CÁC BẢNG
CREATE TABLE Categories (
    Id VARCHAR(20) PRIMARY KEY,       
    Name NVARCHAR(100) NOT NULL       
);

CREATE TABLE Users (
    Id INT IDENTITY(1,1) PRIMARY KEY, 
    Username VARCHAR(50) NOT NULL UNIQUE, 
    Password NVARCHAR(100) NOT NULL,  
    Fullname NVARCHAR(100),           
    Role BIT DEFAULT 0 -- 1: Admin, 0: Phóng viên/User
);

CREATE TABLE News (
    Id INT IDENTITY(1,1) PRIMARY KEY, 
    Title NVARCHAR(255) NOT NULL,     
    Content NVARCHAR(MAX) NOT NULL,   
    Image NVARCHAR(255),              
    PostedDate DATETIME DEFAULT GETDATE(), 
    Author INT FOREIGN KEY REFERENCES Users(Id), 
    ViewCount INT DEFAULT 0,          
    CategoryId VARCHAR(20) FOREIGN KEY REFERENCES Categories(Id), 
    Home BIT DEFAULT 0                
);

CREATE TABLE Newsletters (
    Email VARCHAR(100) PRIMARY KEY,   
    Enabled BIT DEFAULT 1             
);

CREATE TABLE Comments (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    NewsId INT NOT NULL,
    UserId INT NOT NULL,
    Content NVARCHAR(1000) NOT NULL,
    CreatedDate DATETIME DEFAULT GETDATE(),
    CONSTRAINT FK_Comments_News FOREIGN KEY (NewsId) REFERENCES News(Id) ON DELETE CASCADE,
    CONSTRAINT FK_Comments_Users FOREIGN KEY (UserId) REFERENCES Users(Id) ON DELETE CASCADE
);
GO

-- 3. CHÈN DANH MỤC VÀ NGƯỜI DÙNG
INSERT INTO Categories (Id, Name) VALUES 
('VH', N'Văn hóa'), ('PL', N'Pháp luật'), ('TT', N'Thể thao'), ('DS', N'Đời sống');

INSERT INTO Users (Username, Password, Fullname, Role) VALUES 
('admin', '123', N'Nguyễn Quản Trị', 1),
('pv01', '123', N'Trần Phóng Viên', 0);
GO

-- 4. CHÈN 20 BẢN TIN (PHONG CÁCH TIN TỨC NÓNG HỔI)
-- Lưu ý: Mình dùng ID 1 cho Admin và ID 2 cho Phóng viên
INSERT INTO News (Title, Content, Image, Author, CategoryId, Home, ViewCount) VALUES 
-- ⚽ THỂ THAO (TT)
(N'Các huyền thoại Bayern chỉ ngán Real Madrid', N'Cả cựu Chủ tịch Bayern Munich Uli Hoeness và huyền thoại CLB Paul Breitner đều dành sự ngưỡng mộ đặc biệt cho Real Madrid...', 'tt1.jpg', 2, 'TT', 1, 1200),
(N'Bayern thắng ngay trên sân của Real', N'Các bàn của Luis Diaz và Harry Kane giúp Bayern thắng 2-1 trên sân Real Madrid ở lượt đi tứ kết Champions League.', 'tt2.jpg', 2, 'TT', 1, 500),
(N'Báo Malaysia: Không cần nhập tịch để vượt mặt Việt Nam', N'Ajitpal nhắc đến những tranh luận đang lan rộng trên mạng xã hội Malaysia sau trận thua tại sân Thiên Trường...', 'tt3.jpg', 2, 'TT', 1, 850),
(N'Võ sĩ Mỹ xin lỗi rồi đánh ngã đối thủ', N'Deontay Wilder dường như bày tỏ sự tôn trọng trước khi đánh Derek Chisora suýt ngã khỏi võ đài tại London.', 'tt4.jpg', 2, 'TT', 0, 300),
(N'Arsenal thắng phút bù ở Champions League', N'Tiền đạo vào thay người Kai Havertz ghi bàn ở phút bù giờ, giúp Arsenal thắng chủ nhà Sporting 1-0...', 'tt5.jpg', 2, 'TT', 1, 1500),

-- 🏛️ VĂN HÓA (VH)
(N'Cá bớp chết hàng loạt ở Lý Sơn, người nuôi mất tiền tỷ', N'Khoảng 30.000 con cá bớp sắp thu hoạch ở đặc khu Lý Sơn bệnh, chết nhanh, thiệt hại ước tính hàng tỷ đồng...', 'vh1.jpg', 1, 'VH', 1, 450),
(N'Đàn bồ nông quý hiếm về Tràm Chim sau nhiều năm', N'6 con bồ nông chân xám - loài chim quý hiếm trong Sách đỏ xuất hiện tại Vườn quốc gia Tràm Chim...', 'vh2.jpg', 1, 'VH', 0, 200),
(N'Công đoàn lấy ý kiến lao động về hoán đổi nghỉ lễ', N'Tổng liên đoàn Lao động Việt Nam lấy ý kiến người lao động về các phương án hoán đổi nghỉ lễ tháng 4...', 'vh3.jpg', 1, 'VH', 1, 600),
(N'Lo ngại tâm lý đóng BHXH thấp rồi được bù khi lương hưu tăng', N'Bộ Nội vụ đang xây dựng dự thảo Nghị định điều chỉnh lương hưu, trợ cấp bảo hiểm xã hội từ 1/7...', 'vh4.jpg', 1, 'VH', 0, 120),
(N'Doanh nghiệp FDI mạnh tay chi thưởng hút công nhân', N'Giữa tháng 3, hàng ngàn lao động từ Nghệ An ra Bắc Ninh ứng tuyển vào các công ty may ở KCN Quang Châu...', 'vh5.jpg', 1, 'VH', 0, 300),

-- ⚖️ PHÁP LUẬT (PL)
(N'Kẻ vượt ngục được 12 bạn gái che chở trong 907 ngày', N'Bị kết án tù chung thân, Shim Chang-won sống xa hoa dưới sự trợ giúp của những cô bạn gái suốt thời gian đào tẩu...', 'pl1.jpg', 1, 'PL', 1, 900),
(N'Người mẫu Andrea Aybar cùng trợ lý tổ chức tiệc ma túy', N'Người mẫu An Tây bị cáo buộc nhiều lần cùng trợ lý và bạn tổ chức tiệc ma túy ở căn hộ cao cấp...', 'pl2.jpg', 1, 'PL', 0, 750),
(N'Bà Nguyễn Thị Như Loan ra tòa', N'Sáng 7/4, Tổng giám đốc Quốc Cường Gia Lai đến tòa cùng luật sư, gầy hơn nhiều so với lúc bị bắt...', 'pl3.jpg', 1, 'PL', 1, 1100),
(N'Trinh sát phục kích bắt trộm dây điện cao tốc', N'Trinh sát mật phục bắt giữ nghi phạm trộm dây điện ảnh hưởng an toàn giao thông cao tốc Bến Lức - Long Thành...', 'pl4.jpg', 1, 'PL', 0, 400),
(N'Nữ sinh tử vong vì bị bạn đánh, gia đình kiện Sở Giáo dục', N'Dù phụ huynh phản ánh nhiều lần việc con gái bị bắt nạt, trường không can thiệp dẫn đến cái chết đáng tiếc...', 'pl5.jpg', 1, 'PL', 0, 1300),

-- 🌱 ĐỜI SỐNG (DS)
(N'Sự nguy hại của hộp nhựa cũ', N'Tái sử dụng hộp nhựa dùng một lần hoặc hộp cũ trầy xước dễ làm thôi nhiễm vi nhựa, tăng rủi ro ngộ độc...', 'ds1.jpg', 2, 'DS', 1, 250),
(N'Nhiều người Mỹ giàu lên mà không biết', N'Tỷ lệ người Mỹ gia nhập nhóm trung lưu bậc cao đã tăng gấp ba lần nhờ thu nhập tăng và thói quen quản lý tài chính...', 'ds2.jpg', 2, 'DS', 0, 480),
(N'Mở truyện ma gần 10 tiếng mỗi ngày để trả đũa hàng xóm', N'Dùng loa phát truyện ma với âm lượng lách luật để trả đũa hàng xóm, hai người đàn ông bị tòa án can thiệp...', 'ds3.jpg', 2, 'DS', 1, 150),
(N'Cuộc sống không vị ngọt của gia đình mắc bệnh Pompe', N'Tròn 7 năm mang bệnh hiếm, bệnh nhân phải kiêng đường tuyệt đối và truyền thuốc chi phí nửa tỷ mỗi tháng...', 'ds4.jpg', 2, 'DS', 1, 950),
(N'6 sự thật về những giờ phút cuối đời', N'Dưới góc nhìn của chuyên gia, cái chết là hành trình tâm lý đặc biệt mà nếu thấu hiểu, chúng ta sẽ nhẹ lòng hơn...', 'ds5.jpg', 2, 'DS', 0, 700);

-- 5. CHÈN BÌNH LUẬN MẪU
INSERT INTO Comments (NewsId, UserId, Content) VALUES 
(12, 1, N'Thật không thể tin được hành động của người mẫu này.'),
(13, 2, N'Vụ án này đang được dư luận cực kỳ quan tâm.');

INSERT INTO Newsletters (Email, Enabled) VALUES ('hungnopro67@gmail.com', 1);
GO