-- ============================================================================
-- DỮ LIỆU MẪU TOÀN DIỆN (SEED DATA) - KARNEL TRAVEL GUIDE
-- Tương thích 100% với cấu trúc 25 bảng trong KarnelTravelGuide_Schema_v3.sql
-- Bao gồm:
--   - 22 Tài khoản (Users): 1 Admin (doananhkiet832002@gmail.com),
--     1 User chính (gohanadesu12345@gmail.com) + 20 User thành viên khác
--   - 63 Tỉnh/Thành phố (Locations) & 5 Loại hình du lịch (CategoryTypes)
--   - Toàn bộ 315 Điểm du lịch (TouristSpots) trích xuất từ DataSet.xlsx
--   - 99 Khách sạn / Resort / Nhà hàng (ServiceProviders) trải đều 63 tỉnh thành
--   - 198 Hạng phòng / Bàn tiệc (ServiceItems) có quy mô số lượng & giá USD
--   - 6 Đội xe du lịch (Vehicles) + 62 Tuyến xe liên tỉnh (TransportRoutes) + 124 Chuyến xe mở bán (Schedules)
--   - 10 Gói Tour trọn gói đa thời lượng (2N1Đ, 3N2Đ) kèm Lịch trình từng ngày,
--     Điểm tham quan, Khách sạn + Xe đi kèm, Lịch khởi hành & Khuyến mãi giới hạn suất.
-- ============================================================================

USE KarnelTravelGuideDB;
GO

SET NOCOUNT ON;
GO

-- 1. DỮ LIỆU NGƯỜI DÙNG (1 Admin + 21 User = 22 tài khoản)
INSERT INTO Users (username, password_hash, full_name, email, phone, address, role) VALUES
('admin_kiet', '$2a$11$KarnelAdminHash2026$DoanAnhKiet', N'Đoàn Anh Kiệt', 'doananhkiet832002@gmail.com', '0901832002', N'Quận Hoàn Kiếm, Hà Nội', N'Admin'),
('gohanadesu', '$2a$11$KarnelUserHash2026$Gohanadesu', N'Nguyễn Gia Hân', 'gohanadesu12345@gmail.com', '0912345678', N'Quận 1, TP. Hồ Chí Minh', N'User'),
('minhanh_ng', '$2a$11$KarnelUserHash2026$User01', N'Nguyễn Minh Anh', 'minhanh.nguyen@gmail.com', '0913111001', N'Quận Cầu Giấy, Hà Nội', N'User'),
('hoangnam_tr', '$2a$11$KarnelUserHash2026$User02', N'Trần Hoàng Nam', 'hoangnam.tran@gmail.com', '0913111002', N'Quận Hải Châu, Đà Nẵng', N'User'),
('thuha_le', '$2a$11$KarnelUserHash2026$User03', N'Lê Thu Hà', 'thuha.le@gmail.com', '0913111003', N'Quận Ba Đình, Hà Nội', N'User'),
('quocbao_ph', '$2a$11$KarnelUserHash2026$User04', N'Phạm Quốc Bảo', 'quocbao.pham@gmail.com', '0913111004', N'Quận 3, TP. Hồ Chí Minh', N'User'),
('thanhthao_vu', '$2a$11$KarnelUserHash2026$User05', N'Vũ Thanh Thảo', 'thanhthao.vu@gmail.com', '0913111005', N'TP. Nha Trang, Khánh Hòa', N'User'),
('ducanh_ho', '$2a$11$KarnelUserHash2026$User06', N'Hồ Đức Anh', 'ducanh.ho@gmail.com', '0913111006', N'Quận Ninh Kiều, Cần Thơ', N'User'),
('ngocmai_do', '$2a$11$KarnelUserHash2026$User07', N'Đỗ Ngọc Mai', 'ngocmai.do@gmail.com', '0913111007', N'TP. Hạ Long, Quảng Ninh', N'User'),
('tuanminh_bui', '$2a$11$KarnelUserHash2026$User08', N'Bùi Tuấn Minh', 'tuanminh.bui@gmail.com', '0913111008', N'Quận Đống Đa, Hà Nội', N'User'),
('khanhlinh_ng', '$2a$11$KarnelUserHash2026$User09', N'Ngô Khánh Linh', 'khanhlinh.ngo@gmail.com', '0913111009', N'TP. Đà Lạt, Lâm Đồng', N'User'),
('vantrung_dg', '$2a$11$KarnelUserHash2026$User10', N'Dương Văn Trung', 'vantrung.duong@gmail.com', '0913111010', N'Quận Sơn Trà, Đà Nẵng', N'User'),
('phuongthao_ly', '$2a$11$KarnelUserHash2026$User11', N'Lý Phương Thảo', 'phuongthao.ly@gmail.com', '0913111011', N'Quận Bình Thạnh, TP. Hồ Chí Minh', N'User'),
('quanghuy_tr', '$2a$11$KarnelUserHash2026$User12', N'Trịnh Quang Huy', 'quanghuy.trinh@gmail.com', '0913111012', N'TP. Huế, Thừa Thiên Huế', N'User'),
('baotram_vo', '$2a$11$KarnelUserHash2026$User13', N'Võ Bảo Trâm', 'baotram.vo@gmail.com', '0913111013', N'TP. Vũng Tàu, Bà Rịa - Vũng Tàu', N'User'),
('hainam_dinh', '$2a$11$KarnelUserHash2026$User14', N'Đinh Hải Nam', 'hainam.dinh@gmail.com', '0913111014', N'Quận Ngô Quyền, Hải Phòng', N'User'),
('hongnhung_phan', '$2a$11$KarnelUserHash2026$User15', N'Phan Hồng Nhung', 'hongnhung.phan@gmail.com', '0913111015', N'TP. Vinh, Nghệ An', N'User'),
('anhkhoa_dang', '$2a$11$KarnelUserHash2026$User16', N'Đặng Anh Khoa', 'anhkhoa.dang@gmail.com', '0913111016', N'Quận 7, TP. Hồ Chí Minh', N'User'),
('myduyen_chau', '$2a$11$KarnelUserHash2026$User17', N'Châu Mỹ Duyên', 'myduyen.chau@gmail.com', '0913111017', N'TP. Phú Quốc, Kiên Giang', N'User'),
('giabao_lam', '$2a$11$KarnelUserHash2026$User18', N'Lâm Gia Bảo', 'giabao.lam@gmail.com', '0913111018', N'TP. Biên Hòa, Đồng Nai', N'User'),
('thuytrang_mai', '$2a$11$KarnelUserHash2026$User19', N'Mai Thùy Trang', 'thuytrang.mai@gmail.com', '0913111019', N'Quận Thanh Xuân, Hà Nội', N'User'),
('hoangphuc_ta', '$2a$11$KarnelUserHash2026$User20', N'Tạ Hoàng Phúc', 'hoangphuc.ta@gmail.com', '0913111020', N'TP. Buôn Ma Thuột, Đắk Lắk', N'User');
GO

-- 2. DỮ LIỆU 63 TỈNH / THÀNH PHỐ (Locations)
INSERT INTO Locations (location_name, region, thumbnail_url, description) VALUES
(N'An Giang', N'Miền Nam', 'https://s.net.vn/PSFP', N'An Giang - Tỉnh/Thành phố thuộc khu vực Miền Nam, sôi động với đô thị hiện đại, biển đảo nhiệt đới và miệt vườn sông nước Cửu Long.'),
(N'Bà Rịa - Vũng Tàu', N'Miền Nam', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQK5hQDfkci2z3IWc-qBxtVU6KPcIMwYRc7lQ&s', N'Bà Rịa - Vũng Tàu - Tỉnh/Thành phố thuộc khu vực Miền Nam, sôi động với đô thị hiện đại, biển đảo nhiệt đới và miệt vườn sông nước Cửu Long.'),
(N'Bình Dương', N'Miền Nam', 'https://bizweb.dktcdn.net/100/405/413/articles/ngoi-chua-tay-tang-thu-dau-mot-binh-duong.jpg?v=1695654021547', N'Bình Dương - Tỉnh/Thành phố thuộc khu vực Miền Nam, sôi động với đô thị hiện đại, biển đảo nhiệt đới và miệt vườn sông nước Cửu Long.'),
(N'Bình Phước', N'Miền Nam', 'https://media.baobinhphuoc.com.vn/upload/news/3_2021/b5_12320005032021.jpg', N'Bình Phước - Tỉnh/Thành phố thuộc khu vực Miền Nam, sôi động với đô thị hiện đại, biển đảo nhiệt đới và miệt vườn sông nước Cửu Long.'),
(N'Bình Thuận', N'Miền Trung', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRxa7SzvqYuT8ZjhCcm7N3DyjfMyTL3BdJUuw&s', N'Bình Thuận - Tỉnh/Thành phố thuộc dải đất Miền Trung - Tây Nguyên, hội tụ bờ biển quyến rũ, di sản thế giới và cao nguyên đại ngàn.'),
(N'Bình Định', N'Miền Trung', 'https://quynhontourist.com/wp-content/uploads/2019/01/kinh-nghiem-du-lich-quy-nhon-1-ngay-quy-nhon-tourist.jpg', N'Bình Định - Tỉnh/Thành phố thuộc dải đất Miền Trung - Tây Nguyên, hội tụ bờ biển quyến rũ, di sản thế giới và cao nguyên đại ngàn.'),
(N'Bạc Liêu', N'Miền Nam', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR3TOKOlNtvhExvWc2nlN8dZ6yeyH9KKd1kPw&s', N'Bạc Liêu - Tỉnh/Thành phố thuộc khu vực Miền Nam, sôi động với đô thị hiện đại, biển đảo nhiệt đới và miệt vườn sông nước Cửu Long.'),
(N'Bắc Giang', N'Miền Bắc', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRS1BhO9oORxURb02dkvJIwVfm1Fy4TQFzJdg&s', N'Bắc Giang - Tỉnh/Thành phố thuộc vùng Miền Bắc Việt Nam, nổi bật với cảnh quan núi non, di sản văn hóa lâu đời và ẩm thực đặc sắc.'),
(N'Bắc Kạn', N'Miền Bắc', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQrQ6YAFJJdX2oBI1bRf6xLlQoBezJNbvWUyw&s', N'Bắc Kạn - Tỉnh/Thành phố thuộc vùng Miền Bắc Việt Nam, nổi bật với cảnh quan núi non, di sản văn hóa lâu đời và ẩm thực đặc sắc.'),
(N'Bắc Ninh', N'Miền Bắc', 'https://owa.bestprice.vn/images/destinations/uploads/chua-phat-tich-600fc98393ec1.jpg', N'Bắc Ninh - Tỉnh/Thành phố thuộc vùng Miền Bắc Việt Nam, nổi bật với cảnh quan núi non, di sản văn hóa lâu đời và ẩm thực đặc sắc.'),
(N'Bến Tre', N'Miền Nam', 'https://gaohouse.vn/wp-content/uploads/2023/07/khu_du_lich_con_phung_de3cc60e04844e7da58abea32a4ddecd_grande.jpg', N'Bến Tre - Tỉnh/Thành phố thuộc khu vực Miền Nam, sôi động với đô thị hiện đại, biển đảo nhiệt đới và miệt vườn sông nước Cửu Long.'),
(N'Cao Bằng', N'Miền Bắc', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR8q5L6WXqDFFhtORzBnJg_oAuNoZL_HOk12A&s', N'Cao Bằng - Tỉnh/Thành phố thuộc vùng Miền Bắc Việt Nam, nổi bật với cảnh quan núi non, di sản văn hóa lâu đời và ẩm thực đặc sắc.'),
(N'Cà Mau', N'Miền Nam', 'https://diemdenantoan.sgtiepthi.vn/wp-content/uploads/2023/08/muicamau-9.jpg', N'Cà Mau - Tỉnh/Thành phố thuộc khu vực Miền Nam, sôi động với đô thị hiện đại, biển đảo nhiệt đới và miệt vườn sông nước Cửu Long.'),
(N'Cần Thơ', N'Miền Nam', 'https://vemekong.com/wp-content/uploads/2021/04/can-tho-bridge-vietnam-7a-1024x576.jpg', N'Cần Thơ - Tỉnh/Thành phố thuộc khu vực Miền Nam, sôi động với đô thị hiện đại, biển đảo nhiệt đới và miệt vườn sông nước Cửu Long.'),
(N'Gia Lai', N'Miền Trung', 'https://sakos.vn/wp-content/uploads/2024/08/1-18.jpg', N'Gia Lai - Tỉnh/Thành phố thuộc dải đất Miền Trung - Tây Nguyên, hội tụ bờ biển quyến rũ, di sản thế giới và cao nguyên đại ngàn.'),
(N'Hà Giang', N'Miền Bắc', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSigfgZFV4EvIXqI5SCa9MfMv9bGaePC9_0VQ&s', N'Hà Giang - Tỉnh/Thành phố thuộc vùng Miền Bắc Việt Nam, nổi bật với cảnh quan núi non, di sản văn hóa lâu đời và ẩm thực đặc sắc.'),
(N'Hà Nam', N'Miền Bắc', 'https://www.kynghidongduong.vn/images/product/img2/du-lich-chua-tam-chuc-kynghidongduong-004.jpg', N'Hà Nam - Tỉnh/Thành phố thuộc vùng Miền Bắc Việt Nam, nổi bật với cảnh quan núi non, di sản văn hóa lâu đời và ẩm thực đặc sắc.'),
(N'Hà Nội', N'Miền Bắc', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRMHx0pkR_hUf4DaJq8ywbEqYONg2J014vbnw&s', N'Hà Nội - Tỉnh/Thành phố thuộc vùng Miền Bắc Việt Nam, nổi bật với cảnh quan núi non, di sản văn hóa lâu đời và ẩm thực đặc sắc.'),
(N'Hà Tĩnh', N'Miền Trung', 'https://lh5.googleusercontent.com/proxy/sF7ugItIUxhPD4gRthgCfsONGinLrN4hEqo_HzazT8C3WqdNtM-xAkxSX-huljbHsrCQLUpdXEgl5zs6Ne7fTaq__2Y', N'Hà Tĩnh - Tỉnh/Thành phố thuộc dải đất Miền Trung - Tây Nguyên, hội tụ bờ biển quyến rũ, di sản thế giới và cao nguyên đại ngàn.'),
(N'Hòa Bình', N'Miền Bắc', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQYz1fmShZLDoqjX0N9o-8uDiP5fvlaUGP4Ow&s', N'Hòa Bình - Tỉnh/Thành phố thuộc vùng Miền Bắc Việt Nam, nổi bật với cảnh quan núi non, di sản văn hóa lâu đời và ẩm thực đặc sắc.'),
(N'Hưng Yên', N'Miền Bắc', 'https://media.thanhtra.com.vn/public/data/images/0/2022/02/19/travan/pho%CC%82%CC%81-hie%CC%82%CC%81n-1.jpeg', N'Hưng Yên - Tỉnh/Thành phố thuộc vùng Miền Bắc Việt Nam, nổi bật với cảnh quan núi non, di sản văn hóa lâu đời và ẩm thực đặc sắc.'),
(N'Hải Dương', N'Miền Bắc', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRpzhFtGutS_W02Fr-0hiSq89Y7JzA_vKdnSA&s', N'Hải Dương - Tỉnh/Thành phố thuộc vùng Miền Bắc Việt Nam, nổi bật với cảnh quan núi non, di sản văn hóa lâu đời và ẩm thực đặc sắc.'),
(N'Hải Phòng', N'Miền Bắc', 'https://vietrapro.com/wp-content/uploads/2017/05/bai-bien-do-son-hai-phong.jpg', N'Hải Phòng - Tỉnh/Thành phố thuộc vùng Miền Bắc Việt Nam, nổi bật với cảnh quan núi non, di sản văn hóa lâu đời và ẩm thực đặc sắc.'),
(N'Hậu Giang', N'Miền Nam', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRCuDRxQuW4UyoIJKAcItE_ahWHE3_moYpOXg&s', N'Hậu Giang - Tỉnh/Thành phố thuộc khu vực Miền Nam, sôi động với đô thị hiện đại, biển đảo nhiệt đới và miệt vườn sông nước Cửu Long.'),
(N'Khánh Hòa', N'Miền Trung', 'https://www.uncovervietnam.com/wp-content/uploads/2021/06/bai-dai-beach-cam-ranh-vietnam.jpg', N'Khánh Hòa - Tỉnh/Thành phố thuộc dải đất Miền Trung - Tây Nguyên, hội tụ bờ biển quyến rũ, di sản thế giới và cao nguyên đại ngàn.'),
(N'Kiên Giang', N'Miền Nam', 'https://vietnam.travel/sites/default/files/inline-images/du-lich-phu-quoc-thang-10-.jpeg', N'Kiên Giang - Tỉnh/Thành phố thuộc khu vực Miền Nam, sôi động với đô thị hiện đại, biển đảo nhiệt đới và miệt vườn sông nước Cửu Long.'),
(N'Kon Tum', N'Miền Trung', 'https://tse1.mm.bing.net/th?id=OIP.RzH7A5ksQ9692U5WrfW10gHaFu&pid=Api&P=0&h=220', N'Kon Tum - Tỉnh/Thành phố thuộc dải đất Miền Trung - Tây Nguyên, hội tụ bờ biển quyến rũ, di sản thế giới và cao nguyên đại ngàn.'),
(N'Lai Châu', N'Miền Bắc', 'https://www.kynghidongduong.vn/userfiles/images/Vietnam/Sapa/deo-o-quy-ho-sapa-kynghidongduong.vn%20(02).jpg', N'Lai Châu - Tỉnh/Thành phố thuộc vùng Miền Bắc Việt Nam, nổi bật với cảnh quan núi non, di sản văn hóa lâu đời và ẩm thực đặc sắc.'),
(N'Long An', N'Miền Nam', 'https://disantrangan.vn/wp-content/uploads/2021/05/lang_noi_tan_lap_18-1600x1066.jpg', N'Long An - Tỉnh/Thành phố thuộc khu vực Miền Nam, sôi động với đô thị hiện đại, biển đảo nhiệt đới và miệt vườn sông nước Cửu Long.'),
(N'Lào Cai', N'Miền Bắc', 'https://limtravel.vn/wp-content/uploads/2020/10/tour-leo-nui-fansipan-3-1.jpg', N'Lào Cai - Tỉnh/Thành phố thuộc vùng Miền Bắc Việt Nam, nổi bật với cảnh quan núi non, di sản văn hóa lâu đời và ẩm thực đặc sắc.'),
(N'Lâm Đồng', N'Miền Trung', 'https://tse3.mm.bing.net/th?id=OIP.chmIO_bl-TWTEivpGFWdCAHaFj&pid=Api&P=0&h=220', N'Lâm Đồng - Tỉnh/Thành phố thuộc dải đất Miền Trung - Tây Nguyên, hội tụ bờ biển quyến rũ, di sản thế giới và cao nguyên đại ngàn.'),
(N'Lạng Sơn', N'Miền Bắc', 'https://cdn.vntrip.vn/cam-nang/wp-content/uploads/2017/03/Tam-Thanh.jpg', N'Lạng Sơn - Tỉnh/Thành phố thuộc vùng Miền Bắc Việt Nam, nổi bật với cảnh quan núi non, di sản văn hóa lâu đời và ẩm thực đặc sắc.'),
(N'Nam Định', N'Miền Bắc', 'https://photo-cms-vovworld.zadn.vn/w500/Uploaded/vovworld/yzfsm/2020_01_10/kpvn014_AXJU.jpg', N'Nam Định - Tỉnh/Thành phố thuộc vùng Miền Bắc Việt Nam, nổi bật với cảnh quan núi non, di sản văn hóa lâu đời và ẩm thực đặc sắc.'),
(N'Nghệ An', N'Miền Trung', 'https://tse3.mm.bing.net/th?id=OIP.3gHvKfVcK1kovpdqLo2OtwAAAA&pid=Api&P=0&h=220', N'Nghệ An - Tỉnh/Thành phố thuộc dải đất Miền Trung - Tây Nguyên, hội tụ bờ biển quyến rũ, di sản thế giới và cao nguyên đại ngàn.'),
(N'Ninh Bình', N'Miền Bắc', 'https://dulichninhbinh.com.vn/mypicture/images/2020/10/Trang-An-2.jpg', N'Ninh Bình - Tỉnh/Thành phố thuộc vùng Miền Bắc Việt Nam, nổi bật với cảnh quan núi non, di sản văn hóa lâu đời và ẩm thực đặc sắc.'),
(N'Ninh Thuận', N'Miền Trung', 'https://tse1.mm.bing.net/th?id=OIP.1gJ08quIQVapIDmYLV1GRgHaE7&pid=Api&P=0&h=220', N'Ninh Thuận - Tỉnh/Thành phố thuộc dải đất Miền Trung - Tây Nguyên, hội tụ bờ biển quyến rũ, di sản thế giới và cao nguyên đại ngàn.'),
(N'Phú Thọ', N'Miền Bắc', 'https://tse4.mm.bing.net/th?id=OIP.14_huh2INyBfjWTu11d8hAHaDX&pid=Api&P=0&h=220', N'Phú Thọ - Tỉnh/Thành phố thuộc vùng Miền Bắc Việt Nam, nổi bật với cảnh quan núi non, di sản văn hóa lâu đời và ẩm thực đặc sắc.'),
(N'Phú Yên', N'Miền Trung', 'https://tse4.mm.bing.net/th?id=OIP.wBFmyTIu6USelBkHI5SOBQHaE7&pid=Api&P=0&h=220', N'Phú Yên - Tỉnh/Thành phố thuộc dải đất Miền Trung - Tây Nguyên, hội tụ bờ biển quyến rũ, di sản thế giới và cao nguyên đại ngàn.'),
(N'Quảng Bình', N'Miền Trung', 'https://tse4.mm.bing.net/th?id=OIP.JdKfzuou2kznDok9wau7EQHaD8&pid=Api&P=0&h=220', N'Quảng Bình - Tỉnh/Thành phố thuộc dải đất Miền Trung - Tây Nguyên, hội tụ bờ biển quyến rũ, di sản thế giới và cao nguyên đại ngàn.'),
(N'Quảng Nam', N'Miền Trung', 'http://surl.li/tocerf', N'Quảng Nam - Tỉnh/Thành phố thuộc dải đất Miền Trung - Tây Nguyên, hội tụ bờ biển quyến rũ, di sản thế giới và cao nguyên đại ngàn.'),
(N'Quảng Ngãi', N'Miền Trung', 'http://surl.li/xvbmjs', N'Quảng Ngãi - Tỉnh/Thành phố thuộc dải đất Miền Trung - Tây Nguyên, hội tụ bờ biển quyến rũ, di sản thế giới và cao nguyên đại ngàn.'),
(N'Quảng Ninh', N'Miền Bắc', 'http://surl.li/oadeki', N'Quảng Ninh - Tỉnh/Thành phố thuộc vùng Miền Bắc Việt Nam, nổi bật với cảnh quan núi non, di sản văn hóa lâu đời và ẩm thực đặc sắc.'),
(N'Quảng Trị', N'Miền Trung', 'http://surl.li/mebyuu', N'Quảng Trị - Tỉnh/Thành phố thuộc dải đất Miền Trung - Tây Nguyên, hội tụ bờ biển quyến rũ, di sản thế giới và cao nguyên đại ngàn.'),
(N'Sóc Trăng', N'Miền Nam', 'http://surl.li/sgckjk', N'Sóc Trăng - Tỉnh/Thành phố thuộc khu vực Miền Nam, sôi động với đô thị hiện đại, biển đảo nhiệt đới và miệt vườn sông nước Cửu Long.'),
(N'Sơn La', N'Miền Bắc', 'http://surl.li/dzxuss', N'Sơn La - Tỉnh/Thành phố thuộc vùng Miền Bắc Việt Nam, nổi bật với cảnh quan núi non, di sản văn hóa lâu đời và ẩm thực đặc sắc.'),
(N'TP. Hồ Chí Minh', N'Miền Nam', 'http://surl.li/xyzzzd', N'TP. Hồ Chí Minh - Tỉnh/Thành phố thuộc khu vực Miền Nam, sôi động với đô thị hiện đại, biển đảo nhiệt đới và miệt vườn sông nước Cửu Long.'),
(N'Thanh Hóa', N'Miền Trung', 'http://surl.li/fpkeqm', N'Thanh Hóa - Tỉnh/Thành phố thuộc dải đất Miền Trung - Tây Nguyên, hội tụ bờ biển quyến rũ, di sản thế giới và cao nguyên đại ngàn.'),
(N'Thái Bình', N'Miền Bắc', 'http://surl.li/ivqjww', N'Thái Bình - Tỉnh/Thành phố thuộc vùng Miền Bắc Việt Nam, nổi bật với cảnh quan núi non, di sản văn hóa lâu đời và ẩm thực đặc sắc.'),
(N'Thái Nguyên', N'Miền Bắc', 'http://surl.li/uizspq', N'Thái Nguyên - Tỉnh/Thành phố thuộc vùng Miền Bắc Việt Nam, nổi bật với cảnh quan núi non, di sản văn hóa lâu đời và ẩm thực đặc sắc.'),
(N'Thừa Thiên Huế', N'Miền Trung', 'http://surl.li/hwchra', N'Thừa Thiên Huế - Tỉnh/Thành phố thuộc dải đất Miền Trung - Tây Nguyên, hội tụ bờ biển quyến rũ, di sản thế giới và cao nguyên đại ngàn.'),
(N'Tiền Giang', N'Miền Nam', 'http://surl.li/rvmwpj', N'Tiền Giang - Tỉnh/Thành phố thuộc khu vực Miền Nam, sôi động với đô thị hiện đại, biển đảo nhiệt đới và miệt vườn sông nước Cửu Long.'),
(N'Trà Vinh', N'Miền Nam', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRDwAYvrczPEgIMA3BxZk7FuuDVdr_85Y0Sbg&s', N'Trà Vinh - Tỉnh/Thành phố thuộc khu vực Miền Nam, sôi động với đô thị hiện đại, biển đảo nhiệt đới và miệt vườn sông nước Cửu Long.'),
(N'Tuyên Quang', N'Miền Bắc', 'https://mia.vn/media/uploads/blog-du-lich/thac-ban-ba-04-1699834746.jpeg', N'Tuyên Quang - Tỉnh/Thành phố thuộc vùng Miền Bắc Việt Nam, nổi bật với cảnh quan núi non, di sản văn hóa lâu đời và ẩm thực đặc sắc.'),
(N'Tây Ninh', N'Miền Nam', 'http://surl.li/zaoqyj', N'Tây Ninh - Tỉnh/Thành phố thuộc khu vực Miền Nam, sôi động với đô thị hiện đại, biển đảo nhiệt đới và miệt vườn sông nước Cửu Long.'),
(N'Vĩnh Long', N'Miền Nam', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSo8bVAfvIhdi7Rohc1LwF3awMwhDQ6U-yUKw&s', N'Vĩnh Long - Tỉnh/Thành phố thuộc khu vực Miền Nam, sôi động với đô thị hiện đại, biển đảo nhiệt đới và miệt vườn sông nước Cửu Long.'),
(N'Vĩnh Phúc', N'Miền Bắc', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRprv_3BsUfM_Bu9DQrCo3VUSDatb5a73--PQ&s', N'Vĩnh Phúc - Tỉnh/Thành phố thuộc vùng Miền Bắc Việt Nam, nổi bật với cảnh quan núi non, di sản văn hóa lâu đời và ẩm thực đặc sắc.'),
(N'Yên Bái', N'Miền Bắc', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRK66m6GnUSJ7OdjdD2BIgcEkNxillIq3zJeg&s', N'Yên Bái - Tỉnh/Thành phố thuộc vùng Miền Bắc Việt Nam, nổi bật với cảnh quan núi non, di sản văn hóa lâu đời và ẩm thực đặc sắc.'),
(N'Điện Biên', N'Miền Bắc', 'https://dienbientv.vn/dataimages/201907/original/images2790806_29.jpg', N'Điện Biên - Tỉnh/Thành phố thuộc vùng Miền Bắc Việt Nam, nổi bật với cảnh quan núi non, di sản văn hóa lâu đời và ẩm thực đặc sắc.'),
(N'Đà Nẵng', N'Miền Trung', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTM6kdP5kHtS7vvCKTyaUeiWlHxo7LRW9HAeg&s', N'Đà Nẵng - Tỉnh/Thành phố thuộc dải đất Miền Trung - Tây Nguyên, hội tụ bờ biển quyến rũ, di sản thế giới và cao nguyên đại ngàn.'),
(N'Đắk Lắk', N'Miền Trung', 'https://cdn.tgdd.vn/Files/2023/09/28/1549550/du-lich-buon-don-dak-lak-7-dia-diem-khong-the-bo-lo-202309282152153920.jpg', N'Đắk Lắk - Tỉnh/Thành phố thuộc dải đất Miền Trung - Tây Nguyên, hội tụ bờ biển quyến rũ, di sản thế giới và cao nguyên đại ngàn.'),
(N'Đắk Nông', N'Miền Trung', 'https://vcdn1-dulich.vnecdn.net/2023/09/18/thac-lieng-nung-ha-the-bao-169-4064-1297-1695029127.jpg?w=1200&h=0&q=100&dpr=1&fit=crop&s=PEGSVxss36taUtg2gGqjxA', N'Đắk Nông - Tỉnh/Thành phố thuộc dải đất Miền Trung - Tây Nguyên, hội tụ bờ biển quyến rũ, di sản thế giới và cao nguyên đại ngàn.'),
(N'Đồng Nai', N'Miền Nam', 'https://cattiennationalpark.com.vn/wp-content/uploads/2023/03/word-image-6772-3-768x512.jpeg', N'Đồng Nai - Tỉnh/Thành phố thuộc khu vực Miền Nam, sôi động với đô thị hiện đại, biển đảo nhiệt đới và miệt vườn sông nước Cửu Long.'),
(N'Đồng Tháp', N'Miền Nam', 'https://tainguyenvamoitruong.vn/images/news/lg-danh-gia-tac-dong-cua-nguoi-dan-den-khu-vuc-vuon-quoc-gia-tram-chim-tai-xa-phu-tho-phu-duc-huyen-tam-nong-tinh-dong-thap_566.jpg', N'Đồng Tháp - Tỉnh/Thành phố thuộc khu vực Miền Nam, sôi động với đô thị hiện đại, biển đảo nhiệt đới và miệt vườn sông nước Cửu Long.');
GO

-- 3. DỮ LIỆU LOẠI HÌNH DU LỊCH (CategoryTypes)
INSERT INTO CategoryTypes (category_name, description) VALUES
(N'Biển đảo & Nghỉ dưỡng', N'Các bãi biển đẹp, vịnh đảo, suối khoáng và khu nghỉ dưỡng cao cấp'),
(N'Văn hóa & Di tích lịch sử', N'Phố cổ, đền chùa, nhà thờ, bảo tàng, lăng tẩm và di tích cách mạng'),
(N'Sinh thái & Khám phá thiên nhiên', N'Rừng quốc gia, hang động, thác nước, đèo núi và miệt vườn sông nước'),
(N'Ẩm thực & Chợ truyền thống', N'Chợ đêm, chợ phiên vùng cao, chợ nổi miền Tây và làng nghề truyền thống'),
(N'Khu vui chơi & Giải trí', N'Công viên giải trí, tổ hợp du lịch hiện đại và điểm check-in nổi bật');
GO

-- 4. DỮ LIỆU TOÀN BỘ 315 ĐIỂM DU LỊCH TỪ DATASET.XLSX (TouristSpots)
INSERT INTO TouristSpots (location_id, category_id, spot_name, thumbnail_url, short_summary, detailed_article, opening_hours, ticket_price_info, address_detail, is_featured) VALUES
(25, 1, N'Bãi Dài Cam Ranh', 'https://www.uncovervietnam.com/wp-content/uploads/2021/06/bai-dai-beach-cam-ranh-vietnam.jpg', N'Bãi biển hoang sơ với vẻ đẹp tự nhiên, lý tưởng để thư giãn và tắm biển', N'Bãi biển hoang sơ với vẻ đẹp tự nhiên, lý tưởng để thư giãn và tắm biển

- Đánh giá từ du khách: 4.8/5.0 sao.
- Địa phương: Khánh Hòa (Miền Trung).
- Đặc trưng nổi bật: biển, vui chơi, chụp ảnh, nghĩ dưỡng.', N'Mở cửa tự do cả ngày', N'Miễn phí tham quan', N'Tỉnh/Thành phố Khánh Hòa, Việt Nam', 1),
(25, 2, N'Tháp Bà Ponagar', 'https://tse4.mm.bing.net/th?id=OIP.OHY4mpZ7m_uKpGiC1e9D8wHaF7&pid=Api&P=0&h=220', N'Công trình kiến trúc Chăm cổ, nơi du khách có thể tìm hiểu về lịch sử và văn hóa Chăm', N'Công trình kiến trúc Chăm cổ, nơi du khách có thể tìm hiểu về lịch sử và văn hóa Chăm

- Đánh giá từ du khách: 4.5/5.0 sao.
- Địa phương: Khánh Hòa (Miền Trung).
- Đặc trưng nổi bật: tham quan, tháp, chụp ảnh, di tích, văn hóa.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Khánh Hòa, Việt Nam', 0),
(25, 2, N'Thành cổ Diên Khánh', 'https://tse2.mm.bing.net/th?id=OIP.BzA87w8zdYgM0o41HtKQCQHaFj&pid=Api&P=0&h=220', N'Di tích lịch sử với kiến trúc thành cổ độc đáo, được xây dựng từ thời Nguyễn.', N'Di tích lịch sử với kiến trúc thành cổ độc đáo, được xây dựng từ thời Nguyễn.

- Đánh giá từ du khách: 4.5/5.0 sao.
- Địa phương: Khánh Hòa (Miền Trung).
- Đặc trưng nổi bật: tham quan, di tích, lịch sử, chụp ảnh, văn hóa.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Khánh Hòa, Việt Nam', 0),
(25, 5, N'VinWonders Nha Trang', 'https://tse1.mm.bing.net/th?id=OIP.5z6-9r5crvDbj01RkeQO2gHaDv&pid=Api&P=0&h=220', N'Công viên giải trí trên đảo Hòn Tre, nổi bật với nhiều trò chơi và hoạt động hấp dẫn.', N'Công viên giải trí trên đảo Hòn Tre, nổi bật với nhiều trò chơi và hoạt động hấp dẫn.

- Đánh giá từ du khách: 4.6/5.0 sao.
- Địa phương: Khánh Hòa (Miền Trung).
- Đặc trưng nổi bật: công viên, vui chơi, giải trí, chụp ảnh.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Khánh Hòa, Việt Nam', 0),
(25, 3, N'Suối Ba Hồ', 'https://cdn1.nhatrangtoday.vn/images/photos/kdl-ba-ho-nha-trang-2.jpg', N'Gồm ba hồ nước trong xanh nằm trên núi, thích hợp cho trekking và tắm suối', N'Gồm ba hồ nước trong xanh nằm trên núi, thích hợp cho trekking và tắm suối

- Đánh giá từ du khách: 4.3/5.0 sao.
- Địa phương: Khánh Hòa (Miền Trung).
- Đặc trưng nổi bật: suối, chụp ảnh, vui chơi.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Khánh Hòa, Việt Nam', 0),
(26, 1, N'Đảo Phú Quốc', 'https://vietnam.travel/sites/default/files/inline-images/du-lich-phu-quoc-thang-10-.jpeg', N'Là điểm du lịch nổi tiếng nhất Kiên Giang, được mệnh danh là "Đảo Ngọc" với nhiều bãi biển đẹp và dịch vụ cao cấp', N'Là điểm du lịch nổi tiếng nhất Kiên Giang, được mệnh danh là "Đảo Ngọc" với nhiều bãi biển đẹp và dịch vụ cao cấp

- Đánh giá từ du khách: 4.8/5.0 sao.
- Địa phương: Kiên Giang (Miền Nam).
- Đặc trưng nổi bật: đảo, biển, chụp ảnh, nghĩ dưỡng, vui chơi, ăn uống.', N'Mở cửa tự do cả ngày', N'Miễn phí tham quan', N'Tỉnh/Thành phố Kiên Giang, Việt Nam', 1),
(26, 1, N'Biển Mũi Nai', 'https://tse1.mm.bing.net/th?id=OIP.Ya_axd_TszOeEk3QppjKMwHaFj&pid=Api&P=0&h=220', N'Bãi biển hiền hòa, nơi lý tưởng để thư giãn và ngắm cảnh hoàng hôn', N'Bãi biển hiền hòa, nơi lý tưởng để thư giãn và ngắm cảnh hoàng hôn

- Đánh giá từ du khách: 4.7/5.0 sao.
- Địa phương: Kiên Giang (Miền Nam).
- Đặc trưng nổi bật: biển, vui chơi, chụp ảnh, nghĩ dưỡng.', N'Mở cửa tự do cả ngày', N'Miễn phí tham quan', N'Tỉnh/Thành phố Kiên Giang, Việt Nam', 0),
(26, 2, N'Chùa Láng Cát', 'https://tse4.mm.bing.net/th?id=OIP.8FZLE40kihfcd4nTAkjEZQHaFj&pid=Api&P=0&h=220', N'Ngôi chùa cổ kính mang đậm dấu ấn Phật giáo.', N'Ngôi chùa cổ kính mang đậm dấu ấn Phật giáo.

- Đánh giá từ du khách: 4.4/5.0 sao.
- Địa phương: Kiên Giang (Miền Nam).
- Đặc trưng nổi bật: chùa, tham quan, văn hóa.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Kiên Giang, Việt Nam', 0),
(26, 3, N'Vườn quốc gia U Minh Thượng', 'https://nucuoimekong.com/wp-content/uploads/vuon-quoc-gia-u-minh-thuong-toan-canh.jpg', N'Rừng ngập mặn với hệ sinh thái phong phú, là nơi lý tưởng để khám phá thiên nhiên hoang dã và tham quan bằng thuyền', N'Rừng ngập mặn với hệ sinh thái phong phú, là nơi lý tưởng để khám phá thiên nhiên hoang dã và tham quan bằng thuyền

- Đánh giá từ du khách: 4.6/5.0 sao.
- Địa phương: Kiên Giang (Miền Nam).
- Đặc trưng nổi bật: rừng, tham quan, chụp ảnh.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Kiên Giang, Việt Nam', 0),
(26, 2, N'Mộ chị Sứ', 'https://tse2.mm.bing.net/th?id=OIP.TzRGCJsnEfeGXnPqQQFTLgHaFj&pid=Api&P=0&h=220', N'Khu di tích lịch sử nổi tiếng, gắn liền với cuộc kháng chiến chống Pháp.', N'Khu di tích lịch sử nổi tiếng, gắn liền với cuộc kháng chiến chống Pháp.

- Đánh giá từ du khách: 4.4/5.0 sao.
- Địa phương: Kiên Giang (Miền Nam).
- Đặc trưng nổi bật: di tích, lịch sử.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Kiên Giang, Việt Nam', 0),
(27, 2, N'Nhà Thờ Gỗ Kon Tum', 'https://tse1.mm.bing.net/th?id=OIP.RzH7A5ksQ9692U5WrfW10gHaFu&pid=Api&P=0&h=220', N'Một biểu tượng của Kon Tum mang kiến trúc độc đáo pha trộn giữa phong cách Roman và nét văn hóa Tây Nguyên', N'Một biểu tượng của Kon Tum mang kiến trúc độc đáo pha trộn giữa phong cách Roman và nét văn hóa Tây Nguyên

- Đánh giá từ du khách: 4.4/5.0 sao.
- Địa phương: Kon Tum (Miền Trung).
- Đặc trưng nổi bật: tôn giáo, tham quan, chụp ảnh, văn hóa.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Kon Tum, Việt Nam', 0),
(27, 3, N'Cầu Treo Kon Klor', 'https://kontumtrip.com/wp-content/uploads/2021/03/cau-treo-kon-klor-%E2%80%98dai-lua-mau-cam-ben-dong-dak-bla-1615296514-600x600.jpg', N'Cây cầu treo lớn và đẹp nhất ở Kon Tum, bắc qua sông Đăk Bla, được bao quanh bởi những cánh đồng lúa và núi rừng xanh mát', N'Cây cầu treo lớn và đẹp nhất ở Kon Tum, bắc qua sông Đăk Bla, được bao quanh bởi những cánh đồng lúa và núi rừng xanh mát

- Đánh giá từ du khách: 4.6/5.0 sao.
- Địa phương: Kon Tum (Miền Trung).
- Đặc trưng nổi bật: cầu treo, chụp ảnh, tham quan.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Kon Tum, Việt Nam', 0),
(27, 3, N'Vườn Quốc Gia Chư Mom Ray', 'https://tse3.mm.bing.net/th?id=OIP.QOcHIfacwNqsrxuaNNlZ4gHaEr&pid=Api&P=0&h=220', N'Là khu bảo tồn thiên nhiên lớn nhất Việt Nam, nổi bật với hệ sinh thái phong phú, những cánh rừng nguyên sinh và động vật quý hiếm', N'Là khu bảo tồn thiên nhiên lớn nhất Việt Nam, nổi bật với hệ sinh thái phong phú, những cánh rừng nguyên sinh và động vật quý hiếm

- Đánh giá từ du khách: 4.5/5.0 sao.
- Địa phương: Kon Tum (Miền Trung).
- Đặc trưng nổi bật: rừng, tham quan, chụp ảnh.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Kon Tum, Việt Nam', 0),
(27, 3, N'Đỉnh Ngọc Linh', 'https://tse4.mm.bing.net/th?id=OIP.yYzLVlMeUpU6vk_7d0gLjAHaE8&pid=Api&P=0&h=220', N'Ngọn núi cao nhất ở Tây Nguyên, thuộc dãy Trường Sơn, là nơi sinh sống của nhiều loài động thực vật quý hiếm.', N'Ngọn núi cao nhất ở Tây Nguyên, thuộc dãy Trường Sơn, là nơi sinh sống của nhiều loài động thực vật quý hiếm.

- Đánh giá từ du khách: 4.4/5.0 sao.
- Địa phương: Kon Tum (Miền Trung).
- Đặc trưng nổi bật: núi, thám hiểm, chụp ảnh.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Kon Tum, Việt Nam', 0),
(27, 3, N'Thác Đắk Tô', 'https://cdn.tgdd.vn/Files/2023/09/11/1546829/du-lich-dak-to-kon-tum-di-dau-5-dia-diem-duoc-yeu-thich-202309112252096063.jpg', N'Nằm gần thị trấn Đắk Tô, thác nước này hoang sơ và yên bình, là địa điểm lý tưởng để thư giãn giữa thiên nhiên', N'Nằm gần thị trấn Đắk Tô, thác nước này hoang sơ và yên bình, là địa điểm lý tưởng để thư giãn giữa thiên nhiên

- Đánh giá từ du khách: 4.3/5.0 sao.
- Địa phương: Kon Tum (Miền Trung).
- Đặc trưng nổi bật: thác, suối, tham quan, chụp ảnh.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Kon Tum, Việt Nam', 0),
(28, 2, N'Đèo Ô Quy Hồ', 'https://www.kynghidongduong.vn/userfiles/images/Vietnam/Sapa/deo-o-quy-ho-sapa-kynghidongduong.vn%20(02).jpg', N'Một trong "Tứ đại đỉnh đèo" của Tây Bắc, Đèo Ô Quy Hồ nối liền Lào Cai và Lai Châu, nổi tiếng với cảnh sắc tuyệt đẹp và độ cao hùng vĩ', N'Một trong "Tứ đại đỉnh đèo" của Tây Bắc, Đèo Ô Quy Hồ nối liền Lào Cai và Lai Châu, nổi tiếng với cảnh sắc tuyệt đẹp và độ cao hùng vĩ

- Đánh giá từ du khách: 4.5/5.0 sao.
- Địa phương: Lai Châu (Miền Bắc).
- Đặc trưng nổi bật: đèo, tham quan, chụp ảnh.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Lai Châu, Việt Nam', 0),
(28, 3, N'Đỉnh Pu Ta Leng', 'https://tse4.mm.bing.net/th?id=OIP.BiJgl7PpikStQvCnsbFBnQHaEc&pid=Api&P=0&h=220', N'Đỉnh núi cao thứ hai Việt Nam (3.049m), thuộc dãy Hoàng Liên Sơn, được mệnh danh là "nóc nhà thứ hai" của Đông Dương.', N'Đỉnh núi cao thứ hai Việt Nam (3.049m), thuộc dãy Hoàng Liên Sơn, được mệnh danh là "nóc nhà thứ hai" của Đông Dương.

- Đánh giá từ du khách: 4.6/5.0 sao.
- Địa phương: Lai Châu (Miền Bắc).
- Đặc trưng nổi bật: núi, thám hiểm, chụp ảnh, khám phá.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Lai Châu, Việt Nam', 0),
(28, 2, N'Cánh đồng Mường Than', 'https://tse2.mm.bing.net/th?id=OIP.9LboGnBOwneYQW4KMBKl9gHaEK&pid=Api&P=0&h=220', N'Vào mùa lúa chín, cánh đồng Mường Than rực rỡ sắc vàng, tạo nên một bức tranh thiên nhiên thơ mộng', N'Vào mùa lúa chín, cánh đồng Mường Than rực rỡ sắc vàng, tạo nên một bức tranh thiên nhiên thơ mộng

- Đánh giá từ du khách: 4.7/5.0 sao.
- Địa phương: Lai Châu (Miền Bắc).
- Đặc trưng nổi bật: cánh đồng, chụp ảnh, tham quan.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Lai Châu, Việt Nam', 0),
(28, 2, N'Hồ Thủy Điện Lai Châu', 'https://tse2.mm.bing.net/th?id=OIP.l_QHXHqnrJUG2mNIawZdzAHaFj&pid=Api&P=0&h=220', N'Hồ nước nhân tạo khổng lồ được tạo nên từ công trình Thủy điện Lai Châu, nằm giữa khung cảnh núi non thơ mộng.', N'Hồ nước nhân tạo khổng lồ được tạo nên từ công trình Thủy điện Lai Châu, nằm giữa khung cảnh núi non thơ mộng.

- Đánh giá từ du khách: 4.5/5.0 sao.
- Địa phương: Lai Châu (Miền Bắc).
- Đặc trưng nổi bật: hồ thủy điện, tham quan, chụp ảnh.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Lai Châu, Việt Nam', 0),
(28, 4, N'Chợ phiên Sìn Hồ', 'https://tse3.mm.bing.net/th?id=OIP.DttHClSeqyAUJH2yDY5JVAHaE7&pid=Api&P=0&h=220', N'Nơi diễn ra các hoạt động mua bán nhộn nhịp của các dân tộc Thái, H’Mông, Dao, Lự...', N'Nơi diễn ra các hoạt động mua bán nhộn nhịp của các dân tộc Thái, H’Mông, Dao, Lự...

- Đánh giá từ du khách: 4.3/5.0 sao.
- Địa phương: Lai Châu (Miền Bắc).
- Đặc trưng nổi bật: chợ, ăn uống, tham quan, văn hóa.', N'Mở cửa tự do cả ngày', N'Miễn phí tham quan', N'Tỉnh/Thành phố Lai Châu, Việt Nam', 0),
(31, 3, N'Hồ Xuân Hương', 'https://tse3.mm.bing.net/th?id=OIP.chmIO_bl-TWTEivpGFWdCAHaFj&pid=Api&P=0&h=220', N'Biểu tượng của Đà Lạt, hồ nằm ngay trung tâm thành phố, bao quanh bởi rừng thông và những vườn hoa.', N'Biểu tượng của Đà Lạt, hồ nằm ngay trung tâm thành phố, bao quanh bởi rừng thông và những vườn hoa.

- Đánh giá từ du khách: 4.7/5.0 sao.
- Địa phương: Lâm Đồng (Miền Trung).
- Đặc trưng nổi bật: Hồ, chụp ảnh, tham quan, vui chơi.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Lâm Đồng, Việt Nam', 1),
(31, 2, N'Thiền Viện Trúc Lâm', 'https://tse1.mm.bing.net/th?id=OIP.0pUp5Fpj3xerMHL6wzKj_QHaFj&pid=Api&P=0&h=220', N'Một thiền viện nổi tiếng tọa lạc gần Hồ Tuyền Lâm, mang kiến trúc thanh tịnh và không gian yên bình.', N'Một thiền viện nổi tiếng tọa lạc gần Hồ Tuyền Lâm, mang kiến trúc thanh tịnh và không gian yên bình.

- Đánh giá từ du khách: 4.6/5.0 sao.
- Địa phương: Lâm Đồng (Miền Trung).
- Đặc trưng nổi bật: chùa, tham quan, văn hóa.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Lâm Đồng, Việt Nam', 0),
(31, 4, N'Chợ Đêm Đà Lạt', 'https://tse3.mm.bing.net/th?id=OIP.nBiR1UiYs6NlbrXhm_FL5wHaE6&pid=Api&P=0&h=220', N'Chợ đêm Đà Lạt là nơi bạn có thể thưởng thức đặc sản như bánh tráng nướng, sữa đậu nành và mua quà lưu niệm.', N'Chợ đêm Đà Lạt là nơi bạn có thể thưởng thức đặc sản như bánh tráng nướng, sữa đậu nành và mua quà lưu niệm.

- Đánh giá từ du khách: 4.8/5.0 sao.
- Địa phương: Lâm Đồng (Miền Trung).
- Đặc trưng nổi bật: chợ, ăn uống, tham quan, văn hóa.', N'Mở cửa tự do cả ngày', N'Miễn phí tham quan', N'Tỉnh/Thành phố Lâm Đồng, Việt Nam', 0),
(31, 2, N'Dinh Bảo Đại', 'https://tse3.mm.bing.net/th?id=OIP.FGJV3cBpn9MxjuFGoEEKZAHaE8&pid=Api&P=0&h=220', N'Một trong ba dinh thự của vua Bảo Đại tại Đà Lạt, mang phong cách kiến trúc Pháp tinh tế.', N'Một trong ba dinh thự của vua Bảo Đại tại Đà Lạt, mang phong cách kiến trúc Pháp tinh tế.

- Đánh giá từ du khách: 4.5/5.0 sao.
- Địa phương: Lâm Đồng (Miền Trung).
- Đặc trưng nổi bật: di tích, lịch sử, văn hóa, tham quan, chụp ảnh.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Lâm Đồng, Việt Nam', 0),
(31, 3, N'Thác Voi', 'https://agotourist.com/wp-content/uploads/2022/05/thac-voi-duoc-chung-nhan-la-thang-canh-quoc-gia.jpg', N'Tọa lạc ở Nam Ban, thác Voi hùng vĩ và hoang sơ, là nơi lý tưởng cho những ai yêu thích khám phá thiên nhiên.', N'Tọa lạc ở Nam Ban, thác Voi hùng vĩ và hoang sơ, là nơi lý tưởng cho những ai yêu thích khám phá thiên nhiên.

- Đánh giá từ du khách: 4.5/5.0 sao.
- Địa phương: Lâm Đồng (Miền Trung).
- Đặc trưng nổi bật: thác, suối, tham quan, chụp ảnh.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Lâm Đồng, Việt Nam', 0),
(32, 2, N'Động Tam Thanh', 'https://cdn.vntrip.vn/cam-nang/wp-content/uploads/2017/03/Tam-Thanh.jpg', N'Được mệnh danh là "Đệ nhất bát cảnh Xứ Lạng"các nhũ đá kỳ thú và nhiều di tích cổ như tượng Phật A Di Đà cao 2m được tạc từ thế kỷ 15.', N'Được mệnh danh là "Đệ nhất bát cảnh Xứ Lạng"các nhũ đá kỳ thú và nhiều di tích cổ như tượng Phật A Di Đà cao 2m được tạc từ thế kỷ 15.

- Đánh giá từ du khách: 4.2/5.0 sao.
- Địa phương: Lạng Sơn (Miền Bắc).
- Đặc trưng nổi bật: động, tham quan, thám hiểm, chụp ảnh.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Lạng Sơn, Việt Nam', 0),
(32, 4, N'Chợ Đông Kinh', 'https://tse2.mm.bing.net/th?id=OIP.jIAxzffR49430SWWKToE6wHaEx&pid=Api&P=0&h=220', N'Là trung tâm thương mại lớn nhất ở Lạng Sơn, nổi tiếng với các mặt hàng phong phú', N'Là trung tâm thương mại lớn nhất ở Lạng Sơn, nổi tiếng với các mặt hàng phong phú

- Đánh giá từ du khách: 4.5/5.0 sao.
- Địa phương: Lạng Sơn (Miền Bắc).
- Đặc trưng nổi bật: chợ, ăn uống, tham quan, văn hóa, mua sắm.', N'Mở cửa tự do cả ngày', N'Miễn phí tham quan', N'Tỉnh/Thành phố Lạng Sơn, Việt Nam', 0),
(32, 3, N'Cửa khẩu Hữu Nghị', 'https://tse1.mm.bing.net/th?id=OIP.Wf6JQTisUsMbq6-2euQeKQHaFj&pid=Api&P=0&h=220', N'Đây là cửa khẩu quốc tế lớn giữa Việt Nam và Trung Quốc, nằm trên tuyến quốc lộ 1A.', N'Đây là cửa khẩu quốc tế lớn giữa Việt Nam và Trung Quốc, nằm trên tuyến quốc lộ 1A.

- Đánh giá từ du khách: 4.7/5.0 sao.
- Địa phương: Lạng Sơn (Miền Bắc).
- Đặc trưng nổi bật: tham quan, mua sắm, văn hóa, chụp ảnh.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Lạng Sơn, Việt Nam', 0),
(32, 2, N'Đèo Bông Lau', 'https://tse4.mm.bing.net/th?id=OIP.bjd29nTPNt90j6mM3SC0qAHaEX&pid=Api&P=0&h=220', N'Là một cung đèo đẹp với những khúc cua uốn lượn và khung cảnh thiên nhiên ngoạn mục.', N'Là một cung đèo đẹp với những khúc cua uốn lượn và khung cảnh thiên nhiên ngoạn mục.

- Đánh giá từ du khách: 4.2/5.0 sao.
- Địa phương: Lạng Sơn (Miền Bắc).
- Đặc trưng nổi bật: tham quan, chụp ảnh.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Lạng Sơn, Việt Nam', 0),
(32, 2, N'Chùa Tiên', 'https://tse2.mm.bing.net/th?id=OIP.FxWdyg8edX5JSQPZPlZ8dwHaE7&pid=Api&P=0&h=220', N'Chùa Tiên nằm trên núi Đại Tượng, gắn liền với nhiều câu chuyện huyền thoại và mang đậm dấu ấn Phật giáo.', N'Chùa Tiên nằm trên núi Đại Tượng, gắn liền với nhiều câu chuyện huyền thoại và mang đậm dấu ấn Phật giáo.

- Đánh giá từ du khách: 4.3/5.0 sao.
- Địa phương: Lạng Sơn (Miền Bắc).
- Đặc trưng nổi bật: chùa, tham quan, văn hóa.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Lạng Sơn, Việt Nam', 0),
(30, 3, N'Đỉnh Núi Fansipan', 'https://limtravel.vn/wp-content/uploads/2020/10/tour-leo-nui-fansipan-3-1.jpg', N'Fansipan được mệnh danh là “Nóc nhà Đông Dương” với độ cao 3.147m.', N'Fansipan được mệnh danh là “Nóc nhà Đông Dương” với độ cao 3.147m.

- Đánh giá từ du khách: 4.8/5.0 sao.
- Địa phương: Lào Cai (Miền Bắc).
- Đặc trưng nổi bật: núi, tham quan, thám hiểm, chụp ảnh.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Lào Cai, Việt Nam', 1),
(30, 2, N'Cổng Trời Ô Quy Hồ', 'https://media.techcity.cloud/vietnam.vn/2023/09/cong-troi-o-quy-ho-sapa_26-09-2022_175234433.jpg', N'Đèo Ô Quy Hồ là một trong "Tứ đại đỉnh đèo" của Tây Bắc, nối liền Lào Cai và Lai Châu.', N'Đèo Ô Quy Hồ là một trong "Tứ đại đỉnh đèo" của Tây Bắc, nối liền Lào Cai và Lai Châu.

- Đánh giá từ du khách: 4.5/5.0 sao.
- Địa phương: Lào Cai (Miền Bắc).
- Đặc trưng nổi bật: đèo, tham quan, chụp ảnh.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Lào Cai, Việt Nam', 0),
(30, 4, N'Chợ phiên Bắc Hà', 'https://tse1.mm.bing.net/th?id=OIP.4K8zaZgInJkSkftXRLz_-wHaFA&pid=Api&P=0&h=220', N'Chợ phiên Bắc Hà nổi tiếng với các mặt hàng thổ cẩm, nông sản và các món ăn đặc trưng của người dân tộc H’Mông, Dao.', N'Chợ phiên Bắc Hà nổi tiếng với các mặt hàng thổ cẩm, nông sản và các món ăn đặc trưng của người dân tộc H’Mông, Dao.

- Đánh giá từ du khách: 4.3/5.0 sao.
- Địa phương: Lào Cai (Miền Bắc).
- Đặc trưng nổi bật: chợ, tham quan, ăn uống, mua sắm.', N'Mở cửa tự do cả ngày', N'Miễn phí tham quan', N'Tỉnh/Thành phố Lào Cai, Việt Nam', 0),
(30, 2, N'Thác Tình Yêu', 'https://docmiendatnuoc.com/wp-content/uploads/2019/07/thac-tinh-yeu-sapa-1.jpg', N'Là một điểm đến lãng mạn với dòng nước trong xanh chảy qua rừng nguyên sinh.', N'Là một điểm đến lãng mạn với dòng nước trong xanh chảy qua rừng nguyên sinh.

- Đánh giá từ du khách: 4.5/5.0 sao.
- Địa phương: Lào Cai (Miền Bắc).
- Đặc trưng nổi bật: thác, suối, tham quan, chụp ảnh.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Lào Cai, Việt Nam', 0),
(30, 2, N'Đền Thượng', 'https://52hz.vn/wp-content/uploads/2023/01/31-den-thuong-lao-cai-chinh-dien.jpg', N'Là nơi thờ Trần Hưng Đạo, vị tướng tài ba trong lịch sử Việt Nam.', N'Là nơi thờ Trần Hưng Đạo, vị tướng tài ba trong lịch sử Việt Nam.

- Đánh giá từ du khách: 4.3/5.0 sao.
- Địa phương: Lào Cai (Miền Bắc).
- Đặc trưng nổi bật: đền, tham quan, chụp ảnh, lịch sử.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Lào Cai, Việt Nam', 0),
(29, 3, N'Làng nổi Tân Lập', 'https://disantrangan.vn/wp-content/uploads/2021/05/lang_noi_tan_lap_18-1600x1066.jpg', N'Là khu rừng tràm ngập nước rộng lớn, nổi tiếng với con đường xuyên rừng dài gần 5km.', N'Là khu rừng tràm ngập nước rộng lớn, nổi tiếng với con đường xuyên rừng dài gần 5km.

- Đánh giá từ du khách: 4.4/5.0 sao.
- Địa phương: Long An (Miền Nam).
- Đặc trưng nổi bật: rừng, tham quan, chụp ảnh.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Long An, Việt Nam', 0),
(29, 2, N'Nhà cổ Trăm Cột', 'https://tse4.mm.bing.net/th?id=OIP.E5QmqrexARskIuVpHN_f3wHaFR&pid=Api&P=0&h=220', N'Là một ngôi nhà cổ độc đáo với 120 cột gỗ quý được chạm khắc tinh xảo.', N'Là một ngôi nhà cổ độc đáo với 120 cột gỗ quý được chạm khắc tinh xảo.

- Đánh giá từ du khách: 4.5/5.0 sao.
- Địa phương: Long An (Miền Nam).
- Đặc trưng nổi bật: tham quan, chụp ảnh, văn hóa, di tích.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Long An, Việt Nam', 0),
(29, 2, N'Chùa Tôn Thạnh', 'https://tse4.mm.bing.net/th?id=OIP.4g4eE5ZOp5g9_9DlwrJZrwHaEw&pid=Api&P=0&h=220', N'Ngôi chùa này là nơi cụ Nguyễn Đình Chiểu từng ở và sáng tác bài văn tế "Văn tế nghĩa sĩ Cần Giuộc".', N'Ngôi chùa này là nơi cụ Nguyễn Đình Chiểu từng ở và sáng tác bài văn tế "Văn tế nghĩa sĩ Cần Giuộc".

- Đánh giá từ du khách: 4.6/5.0 sao.
- Địa phương: Long An (Miền Nam).
- Đặc trưng nổi bật: chùa, tham quan, văn hóa.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Long An, Việt Nam', 0),
(29, 3, N'Sông Vàm Cỏ', 'https://tse2.mm.bing.net/th?id=OIP.ZorRqKgh2xWA02dJByJFpQHaEK&pid=Api&P=0&h=220', N'Hai dòng sông lớn chảy qua Long An tạo nên vẻ đẹp sông nước đặc trưng.', N'Hai dòng sông lớn chảy qua Long An tạo nên vẻ đẹp sông nước đặc trưng.

- Đánh giá từ du khách: 4.2/5.0 sao.
- Địa phương: Long An (Miền Nam).
- Đặc trưng nổi bật: sông, tham quan, chụp ảnh.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Long An, Việt Nam', 0),
(29, 4, N'Chợ đêm Tân An', 'https://tse1.mm.bing.net/th?id=OIP.pqR8Xckg_RDQQn2YZLpmegHaEK&pid=Api&P=0&h=220', N'Là nơi lý tưởng để thưởng thức ẩm thực địa phương và mua sắm các đặc sản Long An', N'Là nơi lý tưởng để thưởng thức ẩm thực địa phương và mua sắm các đặc sản Long An

- Đánh giá từ du khách: 4.7/5.0 sao.
- Địa phương: Long An (Miền Nam).
- Đặc trưng nổi bật: chợ, tham quan, ăn uống, mua sắm.', N'Mở cửa tự do cả ngày', N'Miễn phí tham quan', N'Tỉnh/Thành phố Long An, Việt Nam', 0),
(33, 2, N'Nhà thờ Phú Nhai', 'https://photo-cms-vovworld.zadn.vn/w500/Uploaded/vovworld/yzfsm/2020_01_10/kpvn014_AXJU.jpg', N'Là một trong những nhà thờ lớn và cổ kính nhất Việt Nam, mang phong cách kiến trúc Gothic đặc sắc.', N'Là một trong những nhà thờ lớn và cổ kính nhất Việt Nam, mang phong cách kiến trúc Gothic đặc sắc.

- Đánh giá từ du khách: 4.5/5.0 sao.
- Địa phương: Nam Định (Miền Bắc).
- Đặc trưng nổi bật: nhà thờ, tham quan, chụp ảnh.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Nam Định, Việt Nam', 0),
(33, 2, N'Đền Trần', 'https://tse3.mm.bing.net/th?id=OIP.CNccGQUyOTTpBixYdfCL5wHaE7&pid=Api&P=0&h=220', N'Nằm tại phường Lộc Vượng, thành phố Nam Định, đền Trần thờ các vua nhà Trần, gắn liền với lịch sử hào hùng của triều đại này.', N'Nằm tại phường Lộc Vượng, thành phố Nam Định, đền Trần thờ các vua nhà Trần, gắn liền với lịch sử hào hùng của triều đại này.

- Đánh giá từ du khách: 4.3/5.0 sao.
- Địa phương: Nam Định (Miền Bắc).
- Đặc trưng nổi bật: đền, tham quan, chụp ảnh, lịch sử.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Nam Định, Việt Nam', 0),
(33, 3, N'Vườn quốc gia Xuân Thủy', 'https://tse4.mm.bing.net/th?id=OIP.DfkyYRBhnuiU-rR43dUeJAHaFS&pid=Api&P=0&h=220', N'Đây là khu bảo tồn thiên nhiên nằm ở huyện Giao Thủy, thuộc vùng hạ lưu sông Hồng.', N'Đây là khu bảo tồn thiên nhiên nằm ở huyện Giao Thủy, thuộc vùng hạ lưu sông Hồng.

- Đánh giá từ du khách: 4.6/5.0 sao.
- Địa phương: Nam Định (Miền Bắc).
- Đặc trưng nổi bật: rừng, tham quan, chụp ảnh.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Nam Định, Việt Nam', 0),
(33, 4, N'Chợ Viềng', 'https://phuday.com/wp-content/uploads/2020/01/cho-vieng-phu-day-nam-dinh-768x432.jpg', N'Là phiên chợ đặc biệt chỉ diễn ra một lần trong năm vào đêm mùng 7, rạng sáng mùng 8 tháng Giêng âm lịch.', N'Là phiên chợ đặc biệt chỉ diễn ra một lần trong năm vào đêm mùng 7, rạng sáng mùng 8 tháng Giêng âm lịch.

- Đánh giá từ du khách: 4.6/5.0 sao.
- Địa phương: Nam Định (Miền Bắc).
- Đặc trưng nổi bật: chợ, tham quan, ăn uống, mua sắm.', N'Mở cửa tự do cả ngày', N'Miễn phí tham quan', N'Tỉnh/Thành phố Nam Định, Việt Nam', 0),
(33, 2, N'Hồ Vị Xuyên', 'https://tse3.mm.bing.net/th?id=OIP.mrQZh6uVh3jWDHuvlXNjHwHaFj&pid=Api&P=0&h=220', N'Hồ nằm trong thành phố Nam Định, là một địa điểm lý tưởng để thư giãn, đi dạo, thưởng thức không gian xanh và yên bình.', N'Hồ nằm trong thành phố Nam Định, là một địa điểm lý tưởng để thư giãn, đi dạo, thưởng thức không gian xanh và yên bình.

- Đánh giá từ du khách: 4.5/5.0 sao.
- Địa phương: Nam Định (Miền Bắc).
- Đặc trưng nổi bật: hồ, tham quan, chụp ảnh.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Nam Định, Việt Nam', 0),
(34, 2, N'Làng Sen', 'https://tse3.mm.bing.net/th?id=OIP.3gHvKfVcK1kovpdqLo2OtwAAAA&pid=Api&P=0&h=220', N'Là một ngôi nhà tranh đơn sơ, giếng Cốc, và những kỷ vật gắn liền với thời thơ ấu của Bác.', N'Là một ngôi nhà tranh đơn sơ, giếng Cốc, và những kỷ vật gắn liền với thời thơ ấu của Bác.

- Đánh giá từ du khách: 4.7/5.0 sao.
- Địa phương: Nghệ An (Miền Trung).
- Đặc trưng nổi bật: lịch sử, tham quan, di tích, văn hóa.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Nghệ An, Việt Nam', 1),
(34, 2, N'Bãi biển Cửa Lò', 'https://tse1.mm.bing.net/th?id=OIP.hzSUzcdB1G9w2e52jf6HHAHaD-&pid=Api&P=0&h=220', N'Một trong những bãi biển đẹp nhất miền Trung, Cửa Lò thu hút du khách với cát trắng mịn, nước biển trong xanh và hải sản tươi ngon.', N'Một trong những bãi biển đẹp nhất miền Trung, Cửa Lò thu hút du khách với cát trắng mịn, nước biển trong xanh và hải sản tươi ngon.

- Đánh giá từ du khách: 4.6/5.0 sao.
- Địa phương: Nghệ An (Miền Trung).
- Đặc trưng nổi bật: biển, vui chơi, chụp ảnh, nghĩ dưỡng.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Nghệ An, Việt Nam', 0),
(34, 2, N'Khu di tích Truông Bồn', 'https://tse3.mm.bing.net/th?id=OIP.XdhDVeaTTt6NYVOiOOHpSAHaEK&pid=Api&P=0&h=220', N'Là một di tích lịch sử quan trọng, nơi tưởng nhớ các anh hùng liệt sĩ đã hy sinh trong cuộc kháng chiến chống Mỹ.', N'Là một di tích lịch sử quan trọng, nơi tưởng nhớ các anh hùng liệt sĩ đã hy sinh trong cuộc kháng chiến chống Mỹ.

- Đánh giá từ du khách: 4.5/5.0 sao.
- Địa phương: Nghệ An (Miền Trung).
- Đặc trưng nổi bật: lịch sử, tham quan, di tích, văn hóa.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Nghệ An, Việt Nam', 0),
(34, 1, N'Đồi chè Thanh Chương', 'https://cdn.vntrip.vn/cam-nang/wp-content/uploads/2017/08/doi-che-thanh-chuong.jpg', N'Được mệnh danh là "đảo chè", đồi chè Thanh Chương là địa điểm lý tưởng để chụp ảnh và tận hưởng không khí trong lành.', N'Được mệnh danh là "đảo chè", đồi chè Thanh Chương là địa điểm lý tưởng để chụp ảnh và tận hưởng không khí trong lành.

- Đánh giá từ du khách: 4.5/5.0 sao.
- Địa phương: Nghệ An (Miền Trung).
- Đặc trưng nổi bật: đồi, tham quan, chụp ảnh.', N'Mở cửa tự do cả ngày', N'Miễn phí tham quan', N'Tỉnh/Thành phố Nghệ An, Việt Nam', 0),
(34, 2, N'Hang Thẩm Ồm', 'https://tse1.mm.bing.net/th?id=OIP.dqYi6NCHovDo0Srdp6NMwQHaE8&pid=Api&P=0&h=220', N'Là một hang động lớn, với nhiều thạch nhũ kỳ ảo, hình thù độc đáo.', N'Là một hang động lớn, với nhiều thạch nhũ kỳ ảo, hình thù độc đáo.

- Đánh giá từ du khách: 4.3/5.0 sao.
- Địa phương: Nghệ An (Miền Trung).
- Đặc trưng nổi bật: hang động, thám hiểm, chụp ảnh.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Nghệ An, Việt Nam', 0);
GO
INSERT INTO TouristSpots (location_id, category_id, spot_name, thumbnail_url, short_summary, detailed_article, opening_hours, ticket_price_info, address_detail, is_featured) VALUES
(35, 2, N'Tràng An', 'https://dulichninhbinh.com.vn/mypicture/images/2020/10/Trang-An-2.jpg', N'Là Di sản Văn hóa và Thiên nhiên thế giới, Tràng An nổi bật với cảnh núi non hùng vĩ và hệ thống hang động độc đáo.', N'Là Di sản Văn hóa và Thiên nhiên thế giới, Tràng An nổi bật với cảnh núi non hùng vĩ và hệ thống hang động độc đáo.

- Đánh giá từ du khách: 4.6/5.0 sao.
- Địa phương: Ninh Bình (Miền Bắc).
- Đặc trưng nổi bật: tham quan, chụp ảnh, văn hóa, di tích.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Ninh Bình, Việt Nam', 0),
(35, 2, N'Tam Cốc', 'https://tse2.mm.bing.net/th?id=OIP.e1wQWQ7OBNItnMauRi6uwgHaEo&pid=Api&P=0&h=220', N'Được mệnh danh là "vịnh Hạ Long trên cạn", với cảnh sắc thiên nhiên tuyệt đẹp của núi đá vôi, cánh đồng lúa, và dòng sông Ngô Đồng.', N'Được mệnh danh là "vịnh Hạ Long trên cạn", với cảnh sắc thiên nhiên tuyệt đẹp của núi đá vôi, cánh đồng lúa, và dòng sông Ngô Đồng.

- Đánh giá từ du khách: 4.7/5.0 sao.
- Địa phương: Ninh Bình (Miền Bắc).
- Đặc trưng nổi bật: tham quan, chụp ảnh, văn hóa, di tích.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Ninh Bình, Việt Nam', 0),
(35, 2, N'Cố đô Hoa Lư', 'https://tse3.mm.bing.net/th?id=OIP.HKYPnw54Dsgh0XZTqKPKyQHaE7&pid=Api&P=0&h=220', N'Là kinh đô của nước Đại Cồ Việt dưới triều Đinh và Tiền Lê, Hoa Lư lưu giữ nhiều di tích lịch sử quan trọng', N'Là kinh đô của nước Đại Cồ Việt dưới triều Đinh và Tiền Lê, Hoa Lư lưu giữ nhiều di tích lịch sử quan trọng

- Đánh giá từ du khách: 4.5/5.0 sao.
- Địa phương: Ninh Bình (Miền Bắc).
- Đặc trưng nổi bật: lịch sử, tham quan, di tích, văn hóa.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Ninh Bình, Việt Nam', 0),
(35, 3, N'Vườn quốc gia Cúc Phương', 'https://tse2.mm.bing.net/th?id=OIP.V7YRaVEqqQndhpDcL0tNSQHaD8&pid=Api&P=0&h=220', N'Là vườn quốc gia đầu tiên của Việt Nam với hệ động thực vật phong phú, những cây cổ thụ nghìn năm tuổi và các hang động tiền sử.', N'Là vườn quốc gia đầu tiên của Việt Nam với hệ động thực vật phong phú, những cây cổ thụ nghìn năm tuổi và các hang động tiền sử.

- Đánh giá từ du khách: 4.8/5.0 sao.
- Địa phương: Ninh Bình (Miền Bắc).
- Đặc trưng nổi bật: rừng, tham quan, chụp ảnh.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Ninh Bình, Việt Nam', 0),
(35, 2, N'Hồ Đồng Chương', 'https://dulichdiaphuong.com/imgs/tinh-ninh-binh/ho-dong-chuong.jpg', N'Hồ Đồng Chương là một hồ nước tự nhiên nằm giữa rừng thông, rất yên bình và thơ mộng.', N'Hồ Đồng Chương là một hồ nước tự nhiên nằm giữa rừng thông, rất yên bình và thơ mộng.

- Đánh giá từ du khách: 4.3/5.0 sao.
- Địa phương: Ninh Bình (Miền Bắc).
- Đặc trưng nổi bật: Hồ, chụp ảnh, tham quan, vui chơi.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Ninh Bình, Việt Nam', 0),
(36, 2, N'Vịnh Vĩnh Hy', 'https://tse1.mm.bing.net/th?id=OIP.1gJ08quIQVapIDmYLV1GRgHaE7&pid=Api&P=0&h=220', N'Một trong bốn vịnh đẹp nhất Việt Nam, Vĩnh Hy gây ấn tượng bởi nước biển trong xanh, bãi cát trắng mịn, và các rạn san hô rực rỡ.', N'Một trong bốn vịnh đẹp nhất Việt Nam, Vĩnh Hy gây ấn tượng bởi nước biển trong xanh, bãi cát trắng mịn, và các rạn san hô rực rỡ.

- Đánh giá từ du khách: 4.6/5.0 sao.
- Địa phương: Ninh Thuận (Miền Trung).
- Đặc trưng nổi bật: vịnh, tham quan, chụp ảnh, nghĩ dưỡng, vui chơi.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Ninh Thuận, Việt Nam', 0),
(36, 3, N'Vườn quốc gia Núi Chúa', 'https://media.mia.vn/uploads/blog-du-lich/vuon-quoc-gia-nui-chua-khu-du-tru-sinh-quyen-moi-cua-the-gioi-1-1658800083.jpg', N'Là khu bảo tồn thiên nhiên với hệ sinh thái rừng khô hạn độc đáo, được UNESCO công nhận là Khu dự trữ sinh quyển thế giới.', N'Là khu bảo tồn thiên nhiên với hệ sinh thái rừng khô hạn độc đáo, được UNESCO công nhận là Khu dự trữ sinh quyển thế giới.

- Đánh giá từ du khách: 4.7/5.0 sao.
- Địa phương: Ninh Thuận (Miền Trung).
- Đặc trưng nổi bật: rừng, tham quan, chụp ảnh.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Ninh Thuận, Việt Nam', 0),
(36, 2, N'Tháp Po Klong Garai', 'https://tse3.mm.bing.net/th?id=OIP.LO2tIYILI_ngw7Kxfq0L7AHaE5&pid=Api&P=0&h=220', N'Đây là nơi thờ vua Po Klong Garai, thể hiện kiến trúc và nghệ thuật điêu khắc tinh xảo của người Chăm.', N'Đây là nơi thờ vua Po Klong Garai, thể hiện kiến trúc và nghệ thuật điêu khắc tinh xảo của người Chăm.

- Đánh giá từ du khách: 4.5/5.0 sao.
- Địa phương: Ninh Thuận (Miền Trung).
- Đặc trưng nổi bật: tháp, tham quan, chụp ảnh, di tích.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Ninh Thuận, Việt Nam', 0),
(36, 4, N'Vườn nho Ninh Thuận', 'https://tse2.mm.bing.net/th?id=OIP.6FjDfpDUcJ0jZrJAVJKVGQHaEK&pid=Api&P=0&h=220', N'Là các vườn nho nổi tiếng với nhiều sản phầm nho được sản xuất tại đây', N'Là các vườn nho nổi tiếng với nhiều sản phầm nho được sản xuất tại đây

- Đánh giá từ du khách: 4.2/5.0 sao.
- Địa phương: Ninh Thuận (Miền Trung).
- Đặc trưng nổi bật: tham quan, ăn uống, mua sắm, chụp ảnh.', N'Mở cửa tự do cả ngày', N'Miễn phí tham quan', N'Tỉnh/Thành phố Ninh Thuận, Việt Nam', 0),
(36, 3, N'Đầm Nại', 'https://mia.vn/media/uploads/blog-du-lich/dam-nai-tri-thuy-buc-tranh-thien-nhien-binh-yen-giua-nui-doi-11-1658130042.jpg', N'Là đầm nước mặn lớn ở Ninh Thuận, nơi sinh sống của nhiều loài thủy sản có giá trị kinh tế cao', N'Là đầm nước mặn lớn ở Ninh Thuận, nơi sinh sống của nhiều loài thủy sản có giá trị kinh tế cao

- Đánh giá từ du khách: 4.5/5.0 sao.
- Địa phương: Ninh Thuận (Miền Trung).
- Đặc trưng nổi bật: Đầm, chụp ảnh, tham quan, vui chơi.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Ninh Thuận, Việt Nam', 0),
(37, 2, N'Đền Hùng', 'https://tse4.mm.bing.net/th?id=OIP.14_huh2INyBfjWTu11d8hAHaDX&pid=Api&P=0&h=220', N'Là khu di tích lịch sử quốc gia đặc biệt, nơi thờ các vua Hùng – những người dựng nước đầu tiên của dân tộc Việt Nam.', N'Là khu di tích lịch sử quốc gia đặc biệt, nơi thờ các vua Hùng – những người dựng nước đầu tiên của dân tộc Việt Nam.

- Đánh giá từ du khách: 4.7/5.0 sao.
- Địa phương: Phú Thọ (Miền Bắc).
- Đặc trưng nổi bật: đền, tham quan, chụp ảnh, lịch sử.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Phú Thọ, Việt Nam', 1),
(37, 2, N'Làng cổ Hùng Lô', 'https://tse1.mm.bing.net/th?id=OIP.PuN6PGPDxH26j32lV3PDNwHaFj&pid=Api&P=0&h=220', N'Nổi tiếng với các ngôi nhà cổ hàng trăm năm tuổi, cùng các nghề truyền thống như làm bánh chưng, bánh giầy.', N'Nổi tiếng với các ngôi nhà cổ hàng trăm năm tuổi, cùng các nghề truyền thống như làm bánh chưng, bánh giầy.

- Đánh giá từ du khách: 4.5/5.0 sao.
- Địa phương: Phú Thọ (Miền Bắc).
- Đặc trưng nổi bật: làng cổ, tham quan, lịch sử, chụp ảnh.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Phú Thọ, Việt Nam', 0),
(37, 5, N'Đảo Ngọc Xanh', 'https://tse1.mm.bing.net/th?id=OIP.7efND2yzFvvpeKQnvS52ygHaEb&pid=Api&P=0&h=220', N'Là khu du lịch sinh thái kết hợp nghỉ dưỡng, với cảnh quan thiên nhiên trong lành, công viên nước, trò chơi cảm giác mạnh và khu suối nước nóng', N'Là khu du lịch sinh thái kết hợp nghỉ dưỡng, với cảnh quan thiên nhiên trong lành, công viên nước, trò chơi cảm giác mạnh và khu suối nước nóng

- Đánh giá từ du khách: 4.7/5.0 sao.
- Địa phương: Phú Thọ (Miền Bắc).
- Đặc trưng nổi bật: tham quan, chụp ảnh, nghĩ dưỡng, vui chơi, ăn uống.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Phú Thọ, Việt Nam', 0),
(37, 2, N'Vườn quốc gia Xuân Sơn', 'https://tse2.mm.bing.net/th?id=OIP.P0f3XiQklTZTeh11_svtbwHaFt&pid=Api&P=0&h=220', N'Là một trong những khu bảo tồn thiên nhiên lớn nhất miền Bắc, nổi bật với hệ sinh thái rừng nhiệt đới và các loài động, thực vật phong phú', N'Là một trong những khu bảo tồn thiên nhiên lớn nhất miền Bắc, nổi bật với hệ sinh thái rừng nhiệt đới và các loài động, thực vật phong phú

- Đánh giá từ du khách: 4.6/5.0 sao.
- Địa phương: Phú Thọ (Miền Bắc).
- Đặc trưng nổi bật: rừng, tham quan, chụp ảnh.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Phú Thọ, Việt Nam', 0),
(37, 1, N'Suối nước nóng Thanh Thủy', 'https://tuongtaccongdong.s3.amazonaws.com/a4c1ca5a-cbd3-4f89-a276-0a70527ffa7a/79554a07-25ed-475e-b814-d62ae7bd06ea.jpg', N'Là khu vực có các dịch vụ nghỉ dưỡng và trị liệu hiện đại.', N'Là khu vực có các dịch vụ nghỉ dưỡng và trị liệu hiện đại.

- Đánh giá từ du khách: 4.5/5.0 sao.
- Địa phương: Phú Thọ (Miền Bắc).
- Đặc trưng nổi bật: suối, chụp ảnh, vui chơi, nghĩ dưỡng.', N'Mở cửa tự do cả ngày', N'Miễn phí tham quan', N'Tỉnh/Thành phố Phú Thọ, Việt Nam', 0),
(38, 2, N'Gành Đá Đĩa', 'https://tse4.mm.bing.net/th?id=OIP.wBFmyTIu6USelBkHI5SOBQHaE7&pid=Api&P=0&h=220', N'Một kỳ quan thiên nhiên độc đáo, Gành Đá Đĩa nổi bật với những cột đá bazan xếp chồng lên nhau như những chiếc đĩa.', N'Một kỳ quan thiên nhiên độc đáo, Gành Đá Đĩa nổi bật với những cột đá bazan xếp chồng lên nhau như những chiếc đĩa.

- Đánh giá từ du khách: 4.7/5.0 sao.
- Địa phương: Phú Yên (Miền Trung).
- Đặc trưng nổi bật: biển, vui chơi, chụp ảnh, tham quan.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Phú Yên, Việt Nam', 1),
(38, 2, N'Hòn Yến', 'https://tse2.mm.bing.net/th?id=OIP.5r-1v-qQkq4A7RZF8ZALHgHaE7&pid=Api&P=0&h=220', N'Là một hòn đảo nhỏ với cảnh quan hoang sơ, nổi bật với những rạn san hô tuyệt đẹp.', N'Là một hòn đảo nhỏ với cảnh quan hoang sơ, nổi bật với những rạn san hô tuyệt đẹp.

- Đánh giá từ du khách: 4.6/5.0 sao.
- Địa phương: Phú Yên (Miền Trung).
- Đặc trưng nổi bật: tham quan, chụp ảnh, vui chơi.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Phú Yên, Việt Nam', 0),
(38, 1, N'Hải đăng Đại Lãnh', 'https://tse1.mm.bing.net/th?id=OIP.Q7kI4toZEEYCxS-pM3yRfgHaDX&pid=Api&P=0&h=220', N'Là điểm cực Đông của Việt Nam, nơi đón ánh bình minh đầu tiên trên đất liền', N'Là điểm cực Đông của Việt Nam, nơi đón ánh bình minh đầu tiên trên đất liền

- Đánh giá từ du khách: 4.5/5.0 sao.
- Địa phương: Phú Yên (Miền Trung).
- Đặc trưng nổi bật: biển, tham quan, chụp ảnh.', N'Mở cửa tự do cả ngày', N'Miễn phí tham quan', N'Tỉnh/Thành phố Phú Yên, Việt Nam', 0),
(38, 2, N'Suối nước nóng Triêm Đức', 'https://tripmap.vn/wp-content/uploads/2021/07/suoi-nuoc-khoang-triem-duc-1626245826513.jpg', N'Là một điểm đến thú vị để thư giãn và ngâm mình trong làn nước khoáng ấm áp.', N'Là một điểm đến thú vị để thư giãn và ngâm mình trong làn nước khoáng ấm áp.

- Đánh giá từ du khách: 4.6/5.0 sao.
- Địa phương: Phú Yên (Miền Trung).
- Đặc trưng nổi bật: suối, tham quan, nghĩ dưỡng, chụp ảnh.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Phú Yên, Việt Nam', 0),
(38, 2, N'Tháp Nhạn', 'https://tse3.mm.bing.net/th?id=OIP.j7Y3zi_M9U91OkWt3Da8zQHaJQ&pid=Api&P=0&h=220', N'Tháp Nhạn nằm trên núi Nhạn ở thành phố Tuy Hòa, là một công trình kiến trúc Chăm cổ kính và linh thiêng.', N'Tháp Nhạn nằm trên núi Nhạn ở thành phố Tuy Hòa, là một công trình kiến trúc Chăm cổ kính và linh thiêng.

- Đánh giá từ du khách: 4.4/5.0 sao.
- Địa phương: Phú Yên (Miền Trung).
- Đặc trưng nổi bật: tháp, tham quan, chụp ảnh, di tích.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Phú Yên, Việt Nam', 0),
(39, 3, N'Động Phong Nha', 'https://tse4.mm.bing.net/th?id=OIP.JdKfzuou2kznDok9wau7EQHaD8&pid=Api&P=0&h=220', N'Phong Nha - Kẻ Bàng, được UNESCO công nhận là Di sản Thiên nhiên Thế giới.', N'Phong Nha - Kẻ Bàng, được UNESCO công nhận là Di sản Thiên nhiên Thế giới.

- Đánh giá từ du khách: 4.8/5.0 sao.
- Địa phương: Quảng Bình (Miền Trung).
- Đặc trưng nổi bật: động, tham quan, thám hiểm, chụp ảnh.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Quảng Bình, Việt Nam', 1),
(39, 1, N'Bãi Đá Nhảy', 'https://cdn3.ivivu.com/2023/04/bai-da-nhay-ivivu-1.jpg', N'Là nơi nổi bật với những khối đá có hình thù độc đáo bên bờ biển.', N'Là nơi nổi bật với những khối đá có hình thù độc đáo bên bờ biển.

- Đánh giá từ du khách: 4.4/5.0 sao.
- Địa phương: Quảng Bình (Miền Trung).
- Đặc trưng nổi bật: biển, tham quan, chụp ảnh.', N'Mở cửa tự do cả ngày', N'Miễn phí tham quan', N'Tỉnh/Thành phố Quảng Bình, Việt Nam', 0),
(39, 2, N'Đền Thánh Mẫu Liễu Hạnh', 'https://tse2.mm.bing.net/th?id=OIP.lCVtkvtMPFPPCOoehvKPqgHaFj&pid=Api&P=0&h=220', N'Là nơi linh thiêng thờ vị thánh trong tín ngưỡng dân gian Việt Nam.', N'Là nơi linh thiêng thờ vị thánh trong tín ngưỡng dân gian Việt Nam.

- Đánh giá từ du khách: 4.3/5.0 sao.
- Địa phương: Quảng Bình (Miền Trung).
- Đặc trưng nổi bật: đền, tham quan, chụp ảnh, lịch sử.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Quảng Bình, Việt Nam', 0),
(39, 2, N'Nhà lưu niệm Đại tướng Võ Nguyên Giáp', 'https://tse4.mm.bing.net/th?id=OIP.PCk93VVT5QVj78DW3MA54AHaE8&pid=Api&P=0&h=220', N'Là nơi lưu giữ những kỷ vật gắn bó với tuổi thơ của Đại tướng Võ Nguyên Giáp.', N'Là nơi lưu giữ những kỷ vật gắn bó với tuổi thơ của Đại tướng Võ Nguyên Giáp.

- Đánh giá từ du khách: 4.5/5.0 sao.
- Địa phương: Quảng Bình (Miền Trung).
- Đặc trưng nổi bật: lịch sử, tham quan, di tích, văn hóa.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Quảng Bình, Việt Nam', 0),
(39, 3, N'Sông Chày', 'https://tse1.mm.bing.net/th?id=OIP.5-sP9bg-nnIa5GiTqFgWXQHaEK&pid=Api&P=0&h=220', N'Là điểm đến lý tưởng cho những người yêu thích phiêu lưu, Sông Chày kết hợp giữa vẻ đẹp sông nước và hang động.', N'Là điểm đến lý tưởng cho những người yêu thích phiêu lưu, Sông Chày kết hợp giữa vẻ đẹp sông nước và hang động.

- Đánh giá từ du khách: 4.4/5.0 sao.
- Địa phương: Quảng Bình (Miền Trung).
- Đặc trưng nổi bật: tham quan, chụp ảnh, khám phá.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Quảng Bình, Việt Nam', 0),
(40, 2, N'Phố cổ Hội An', 'http://surl.li/tocerf', N'Những ngôi nhà cổ kính và có kiến trúc độc đáo như: những ngôi nhà lợp ngối đá, nhưng bức tường vàng mang lại vẻ đẹp yên bình. Đặt biệt bạn có thể thư dãn dạo bước với những đường nhỏ hẹp quanh sông Hoài', N'Những ngôi nhà cổ kính và có kiến trúc độc đáo như: những ngôi nhà lợp ngối đá, nhưng bức tường vàng mang lại vẻ đẹp yên bình. Đặt biệt bạn có thể thư dãn dạo bước với những đường nhỏ hẹp quanh sông Hoài

- Đánh giá từ du khách: 4.7/5.0 sao.
- Địa phương: Quảng Nam (Miền Trung).
- Đặc trưng nổi bật: cổ kính, ngối đá, tường vàng, đường nhỏ hẹp, sông Hoài.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Quảng Nam, Việt Nam', 1),
(40, 1, N'Bãi biển An Bàng', 'http://surl.li/hdwlva', N'Sở hữu vẻ đẹp yên bình, hoang sơ với những bãi các vàng, biển xanh, khí hậu vô cùng mát mẻ và trong lành.', N'Sở hữu vẻ đẹp yên bình, hoang sơ với những bãi các vàng, biển xanh, khí hậu vô cùng mát mẻ và trong lành.

- Đánh giá từ du khách: 4.0/5.0 sao.
- Địa phương: Quảng Nam (Miền Trung).
- Đặc trưng nổi bật: biển, cát vàng, mát mẻ, yên bình, hoang sơ.', N'Mở cửa tự do cả ngày', N'Miễn phí tham quan', N'Tỉnh/Thành phố Quảng Nam, Việt Nam', 0),
(40, 2, N'Tháp Chiên Đàn', 'http://surl.li/sdynak', N'Hiểu hơn về văn hóa Champa, sở hữu một nhà trưng bày nhưng tác phẩm điêu khắc tiêu biểu, vô vàn những món đồ quý hiếm', N'Hiểu hơn về văn hóa Champa, sở hữu một nhà trưng bày nhưng tác phẩm điêu khắc tiêu biểu, vô vàn những món đồ quý hiếm

- Đánh giá từ du khách: 3.5/5.0 sao.
- Địa phương: Quảng Nam (Miền Trung).
- Đặc trưng nổi bật: Champa, điêu khắc, quý hiếm.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Quảng Nam, Việt Nam', 0),
(40, 3, N'Đỉnh Quế', 'http://surl.li/ympldh', N'Với độ cao 1400km, được coi là ngọn núi đẹp nhất của Trường Sơn hùng vĩ, bạn có thể đắm chìm vào không gian cảnh sắt thiên nhiên tươi đẹp. Bạn như lạc vào chốn bồng lai tiên cảnh, yên bình và lãng mạn vô cùng. Đặt biệt dọc để lên được Đỉnh Quế, bạn sẽ lần lượt sở hữu những bức tranh đẹp tại cổng trời Azứt, thác Ra-ai hay cộng đồng Cơ Tu.', N'Với độ cao 1400km, được coi là ngọn núi đẹp nhất của Trường Sơn hùng vĩ, bạn có thể đắm chìm vào không gian cảnh sắt thiên nhiên tươi đẹp. Bạn như lạc vào chốn bồng lai tiên cảnh, yên bình và lãng mạn vô cùng. Đặt biệt dọc để lên được Đỉnh Quế, bạn sẽ lần lượt sở hữu những bức tranh đẹp tại cổng trời Azứt, thác Ra-ai hay cộng đồng Cơ Tu.

- Đánh giá từ du khách: 4.0/5.0 sao.
- Địa phương: Quảng Nam (Miền Trung).
- Đặc trưng nổi bật: núi, thiên nhiên, hùng vĩ, tiên cảnh, yên bình, Trường Sơn, Azứt, Ra-ai, Cơ Tu, lãng mạn.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Quảng Nam, Việt Nam', 0),
(40, 2, N'Thánh Địa Mỹ Sơn', 'http://surl.li/qntmjh', N'Một thung lũng có đường kính 2km, Nơi đây bao quanh là núi đồi, vô cùng ẩn mình. Địa điểm này từng là nơi tổ chức cúng tế  vương triều Champa. Khám quá nhiều di sản quý báu khi đến nới đây.', N'Một thung lũng có đường kính 2km, Nơi đây bao quanh là núi đồi, vô cùng ẩn mình. Địa điểm này từng là nơi tổ chức cúng tế  vương triều Champa. Khám quá nhiều di sản quý báu khi đến nới đây.

- Đánh giá từ du khách: 4.5/5.0 sao.
- Địa phương: Quảng Nam (Miền Trung).
- Đặc trưng nổi bật: thung lũng, 2km, núi đồi, ẩn mình, cúng tế, Champa, di sản.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Quảng Nam, Việt Nam', 0),
(41, 2, N'Núi Thiên Ấn', 'http://surl.li/xvbmjs', N'Là một ngọn núi từ lâu đã rất nổi tiếng với khung cảnh hùng vĩ và mang lại một giá trị lịch sử vô cùng lớn lao, với vẻ đẹp thơ mộng và dịu dàng mà nó mang lại là điểm đặc biệt hu hút khách du lịch hàng năm.', N'Là một ngọn núi từ lâu đã rất nổi tiếng với khung cảnh hùng vĩ và mang lại một giá trị lịch sử vô cùng lớn lao, với vẻ đẹp thơ mộng và dịu dàng mà nó mang lại là điểm đặc biệt hu hút khách du lịch hàng năm.

- Đánh giá từ du khách: 4.0/5.0 sao.
- Địa phương: Quảng Ngãi (Miền Trung).
- Đặc trưng nổi bật: núi, lâu đời, hùng vĩ, lịch sử, thơ mộng, diệu dàng..', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Quảng Ngãi, Việt Nam', 0),
(41, 2, N'Bãi biển Mỹ Khê', 'http://surl.li/exhizd', N'Một trong những bãi biển quyến rũ nhất hành tinh, nơi đây có nhiều khách sạn view biển đẹp mắt phù hợp để tận hưởng kì nghỉ', N'Một trong những bãi biển quyến rũ nhất hành tinh, nơi đây có nhiều khách sạn view biển đẹp mắt phù hợp để tận hưởng kì nghỉ

- Đánh giá từ du khách: 4.5/5.0 sao.
- Địa phương: Quảng Ngãi (Miền Trung).
- Đặc trưng nổi bật: biển, quyến rũ, kì nghỉ, khách sạn, trắng phao.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Quảng Ngãi, Việt Nam', 0),
(41, 4, N'Đồng muối Sa Huỳnh', 'http://surl.li/coczhv', N'Vựa muối quan trọng nhất miền Trung thân yêu của chúng ta, những bãi muối trắng phao, đến nơi đây bạn sẽ được trãi nghiệm các hoạt động hằng ngày của bà con nơi đây, hứa hẹn sẽ mang lại cho bạn những trãi nghiệm rất khác so với các hoạt động du lịch như lên rừng hay xuống biển.', N'Vựa muối quan trọng nhất miền Trung thân yêu của chúng ta, những bãi muối trắng phao, đến nơi đây bạn sẽ được trãi nghiệm các hoạt động hằng ngày của bà con nơi đây, hứa hẹn sẽ mang lại cho bạn những trãi nghiệm rất khác so với các hoạt động du lịch như lên rừng hay xuống biển.

- Đánh giá từ du khách: 4.0/5.0 sao.
- Địa phương: Quảng Ngãi (Miền Trung).
- Đặc trưng nổi bật: muối, hoạt động, miền Trung, trãi nghiệm.', N'Mở cửa tự do cả ngày', N'Miễn phí tham quan', N'Tỉnh/Thành phố Quảng Ngãi, Việt Nam', 0),
(41, 3, N'Thác Trắng', 'http://surl.li/vifezm', N'Khùng cảnh ở đây ấn tượng với rừng núi hoang sơ, trong lành, dòng thác đổ xuống giữa khung cảnh bao quanh là biết bao cây cối sông suối tung bọt trắng xóa', N'Khùng cảnh ở đây ấn tượng với rừng núi hoang sơ, trong lành, dòng thác đổ xuống giữa khung cảnh bao quanh là biết bao cây cối sông suối tung bọt trắng xóa

- Đánh giá từ du khách: 4.0/5.0 sao.
- Địa phương: Quảng Ngãi (Miền Trung).
- Đặc trưng nổi bật: rừng núi, hoang sơ, thác, cây cối, sông.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Quảng Ngãi, Việt Nam', 0),
(41, 2, N'Đèo Vi O Lắc', 'http://surl.li/izldds', N'Nằm cao hơn 1300m so với mực nước biển, sự quanh co uốn lượn của các cung đường cùng với không khí thơ mộng luôn mang đến nhưng vẻ đẹp tuyệt mỹ cùng hàng cỏ xanh tươi mọc hai bên đường khi du khách đi lên đèo là nhưng nét ấn tượng nhất, thú vị nhất', N'Nằm cao hơn 1300m so với mực nước biển, sự quanh co uốn lượn của các cung đường cùng với không khí thơ mộng luôn mang đến nhưng vẻ đẹp tuyệt mỹ cùng hàng cỏ xanh tươi mọc hai bên đường khi du khách đi lên đèo là nhưng nét ấn tượng nhất, thú vị nhất

- Đánh giá từ du khách: 4.0/5.0 sao.
- Địa phương: Quảng Ngãi (Miền Trung).
- Đặc trưng nổi bật: đèo, thơ mộng, quanh co, uốn lượn, cung đường, 1300m.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Quảng Ngãi, Việt Nam', 0),
(42, 2, N'Vịnh Hạ Long', 'http://surl.li/oadeki', N'Là một trong những di sản thiên nhiên thế giới được UNESCO công nhận. Với diện tích 1553km2, gần 2000 hòn đảo lớn nhỏ,  vịnh Hạ Long được thiên nhiên ưu ái có hệ thống hang động và đảo đá vừa đa dạng lại tuyệt đẹp.', N'Là một trong những di sản thiên nhiên thế giới được UNESCO công nhận. Với diện tích 1553km2, gần 2000 hòn đảo lớn nhỏ,  vịnh Hạ Long được thiên nhiên ưu ái có hệ thống hang động và đảo đá vừa đa dạng lại tuyệt đẹp.

- Đánh giá từ du khách: 4.8/5.0 sao.
- Địa phương: Quảng Ninh (Miền Bắc).
- Đặc trưng nổi bật: UNESCO, đảo, hang động, đảo đá.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Quảng Ninh, Việt Nam', 1),
(42, 1, N'Biển Bãi Cháy', 'http://surl.li/saniob', N'Bãi Cháy luôn thu hút rất nhiều du khách đến tham quan trải nghiệm và tắm biển. Bãi biển cùng đã có thêm những hoạt động thể thao trên biển như cano, dù bay hay nhà phao để du khách có thể tận hưởng những dịch vụ cao cấp hơn.', N'Bãi Cháy luôn thu hút rất nhiều du khách đến tham quan trải nghiệm và tắm biển. Bãi biển cùng đã có thêm những hoạt động thể thao trên biển như cano, dù bay hay nhà phao để du khách có thể tận hưởng những dịch vụ cao cấp hơn.

- Đánh giá từ du khách: 3.9/5.0 sao.
- Địa phương: Quảng Ninh (Miền Bắc).
- Đặc trưng nổi bật: Bãi biển, tắm biển, dù bay, nhà phao.', N'Mở cửa tự do cả ngày', N'Miễn phí tham quan', N'Tỉnh/Thành phố Quảng Ninh, Việt Nam', 0),
(42, 5, N'Công viên Hạ Long', 'http://surl.li/kdadyl', N'Du lịch Hạ Long thì chắc chắn không nên bỏ qua Sun World Halong Park - khu phức hợp giải trí nổi tiếng dành cho mọi lứa tuổi. Nếu bạn đã từng đến VinWonders thì công viên Hạ Long cũng là một thiên đường tương tự như vậy, nhưng sẽ náo nhiệt hơn nhiều nhé.', N'Du lịch Hạ Long thì chắc chắn không nên bỏ qua Sun World Halong Park - khu phức hợp giải trí nổi tiếng dành cho mọi lứa tuổi. Nếu bạn đã từng đến VinWonders thì công viên Hạ Long cũng là một thiên đường tương tự như vậy, nhưng sẽ náo nhiệt hơn nhiều nhé.

- Đánh giá từ du khách: 4.4/5.0 sao.
- Địa phương: Quảng Ninh (Miền Bắc).
- Đặc trưng nổi bật: công viên, náo nhiệt, giải trí.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Quảng Ninh, Việt Nam', 0),
(42, 3, N'Làng chài Cửa Vạn', 'http://surl.li/mxcags', N'Không chỉ được tận hưởng không gian yên tĩnh, thanh bình nơi đây, du khách còn có thêm những hiểu biết về đời sống văn hóa, thường nhật của các ngư dân. Ngư dân ở đây hết sức thân thiện và mến khách. Hành khách có thể chèo thuyền thúng, cắt cá, câu mực… để hiểu hơn cuộc sống dân chài.', N'Không chỉ được tận hưởng không gian yên tĩnh, thanh bình nơi đây, du khách còn có thêm những hiểu biết về đời sống văn hóa, thường nhật của các ngư dân. Ngư dân ở đây hết sức thân thiện và mến khách. Hành khách có thể chèo thuyền thúng, cắt cá, câu mực… để hiểu hơn cuộc sống dân chài.

- Đánh giá từ du khách: 4.6/5.0 sao.
- Địa phương: Quảng Ninh (Miền Bắc).
- Đặc trưng nổi bật: yên tĩnh, thanh bình, đời sống, văn hóa, ngư dân, thân thiện, mến khách, chèo thuyền, cắt cá, câu mực.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Quảng Ninh, Việt Nam', 0),
(42, 2, N'Động Thiên Cung', 'http://surl.li/pzwmqk', N'Với cấu trúc nhiều tầng, nhiều lớp phức tạp, các khối nhũ đá ở đây có nhiều hình dáng kỳ lạ. Hang động này đã được đầu tư  hệ thống chiếu sáng đầy đủ. Hình ảnh chim muông, hoa lá, hình ảnh sinh hoạt đời thường của con người được chạm khắc bên trong động. Nhiều dấu tích khảo cổ đã được tìm thấy chứng minh cho những giá trị lịch sử quan trọng qua các thời kỳ.', N'Với cấu trúc nhiều tầng, nhiều lớp phức tạp, các khối nhũ đá ở đây có nhiều hình dáng kỳ lạ. Hang động này đã được đầu tư  hệ thống chiếu sáng đầy đủ. Hình ảnh chim muông, hoa lá, hình ảnh sinh hoạt đời thường của con người được chạm khắc bên trong động. Nhiều dấu tích khảo cổ đã được tìm thấy chứng minh cho những giá trị lịch sử quan trọng qua các thời kỳ.

- Đánh giá từ du khách: 4.4/5.0 sao.
- Địa phương: Quảng Ninh (Miền Bắc).
- Đặc trưng nổi bật: nhũ đá, chạm khắc, dấu tích, khảo cỗ, lịch sử.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Quảng Ninh, Việt Nam', 0),
(43, 2, N'Nghĩa trang Liệt sĩ Quốc gia Trường Sơn', 'http://surl.li/mebyuu', N'Địa điểm ghi dấu ấn về những mất mát, minh chứng cho những gì tàn bạo nhất của giặc ngoại xâm. Nơi này đã đi vào lịch sử, biểu tượng của sự bi tráng và lòng anh dũng của những con người yêu nước, đặt sự độc lập và vận mệnh dân tộc lên hàng đầu.', N'Địa điểm ghi dấu ấn về những mất mát, minh chứng cho những gì tàn bạo nhất của giặc ngoại xâm. Nơi này đã đi vào lịch sử, biểu tượng của sự bi tráng và lòng anh dũng của những con người yêu nước, đặt sự độc lập và vận mệnh dân tộc lên hàng đầu.

- Đánh giá từ du khách: 4.8/5.0 sao.
- Địa phương: Quảng Trị (Miền Trung).
- Đặc trưng nổi bật: ghi dấu, mất mác, minh chứng, tàn bạo, lịch sử, anh dũng, yêu nước, độc lập, vận mệnh..', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Quảng Trị, Việt Nam', 1),
(43, 2, N'Địa đạo Vịnh Mốc', 'http://surl.li/ogxfcj', N'Công trình này ở sâu lòng đất, được người dân đào trong kháng chiến chống Mỹ. Địa đạo gồm có nhiều khu vực như trường học, kho hậu cần, bệnh viện, khu quân sự và khu gia đình.', N'Công trình này ở sâu lòng đất, được người dân đào trong kháng chiến chống Mỹ. Địa đạo gồm có nhiều khu vực như trường học, kho hậu cần, bệnh viện, khu quân sự và khu gia đình.

- Đánh giá từ du khách: 4.6/5.0 sao.
- Địa phương: Quảng Trị (Miền Trung).
- Đặc trưng nổi bật: sâu, lòng đất, kháng chiến.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Quảng Trị, Việt Nam', 0),
(43, 1, N'Bãi biển Cửa Tùng', 'http://surl.li/bxuyel', N'Mùa hè đến bãi biển này, bạn sẽ thấy được nét đẹp bình yên của biển xanh, cát trắng. Khung cảnh tĩnh lặng vào buổi chiều hoàng hôn khiến bao trái tim bị mê hoặc.', N'Mùa hè đến bãi biển này, bạn sẽ thấy được nét đẹp bình yên của biển xanh, cát trắng. Khung cảnh tĩnh lặng vào buổi chiều hoàng hôn khiến bao trái tim bị mê hoặc.

- Đánh giá từ du khách: 4.3/5.0 sao.
- Địa phương: Quảng Trị (Miền Trung).
- Đặc trưng nổi bật: Bãi biển, biển xanh, cát trắng, tĩnh lặng.', N'Mở cửa tự do cả ngày', N'Miễn phí tham quan', N'Tỉnh/Thành phố Quảng Trị, Việt Nam', 0),
(43, 3, N'Đồi hoa Miền Viên Thảo', 'http://surl.li/cidfnv', N'Nổi bật với cánh đồng hoa rực rỡ và nở rộ quanh năm. Thời tiết ở đây cực kỳ mát mẻ nên việc trồng hoa khá thuận lợi. Địa điểm du lịch Quảng Trị có đủ hoa hồng, cúc họa mi, hoa cải vàng. Đặc biệt, nếu bạn yêu thích hoa tam giác mạch thì không thể bỏ hoa Miền Viên Thảo.', N'Nổi bật với cánh đồng hoa rực rỡ và nở rộ quanh năm. Thời tiết ở đây cực kỳ mát mẻ nên việc trồng hoa khá thuận lợi. Địa điểm du lịch Quảng Trị có đủ hoa hồng, cúc họa mi, hoa cải vàng. Đặc biệt, nếu bạn yêu thích hoa tam giác mạch thì không thể bỏ hoa Miền Viên Thảo.

- Đánh giá từ du khách: 4.3/5.0 sao.
- Địa phương: Quảng Trị (Miền Trung).
- Đặc trưng nổi bật: Cánh đồng hoa, thích hoa, mát mẻ.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Quảng Trị, Việt Nam', 0),
(43, 3, N'Đỉnh Cu Vơ', 'http://surl.li/yoyuch', N'Rất thích hợp cho nhóm bạn đi phượt. Cực kì thu hút các bạn trẻ đến để săn mây. Vào buổi sáng sớm, đứng ở ngọn núi, mở ra trước mắt bạn là những tầng mây trắng. Khoảnh khắc ánh nắng mặt trời rọi xuống thực sự đẹp biết bao.', N'Rất thích hợp cho nhóm bạn đi phượt. Cực kì thu hút các bạn trẻ đến để săn mây. Vào buổi sáng sớm, đứng ở ngọn núi, mở ra trước mắt bạn là những tầng mây trắng. Khoảnh khắc ánh nắng mặt trời rọi xuống thực sự đẹp biết bao.

- Đánh giá từ du khách: 4.5/5.0 sao.
- Địa phương: Quảng Trị (Miền Trung).
- Đặc trưng nổi bật: Đồi, săn mây, phượt, núi, mây trắng.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Quảng Trị, Việt Nam', 0),
(44, 4, N'Chợ nổi Ngã Năm', 'http://surl.li/sgckjk', N'bày bán đủ các loại mặt hàng từ thực phẩm cho đến nhu yếu phầm. Đặc biệt hơn hết, không thể không nhắc đến các ghe/ xuồng đầy ắp các loại trái cây nhiệt  đới đặc trưng tùy mùa.', N'bày bán đủ các loại mặt hàng từ thực phẩm cho đến nhu yếu phầm. Đặc biệt hơn hết, không thể không nhắc đến các ghe/ xuồng đầy ắp các loại trái cây nhiệt  đới đặc trưng tùy mùa.

- Đánh giá từ du khách: 4.0/5.0 sao.
- Địa phương: Sóc Trăng (Miền Nam).
- Đặc trưng nổi bật: thực phẩm, mặt hàng, ghe, xuồng, mùa.', N'Mở cửa tự do cả ngày', N'Miễn phí tham quan', N'Tỉnh/Thành phố Sóc Trăng, Việt Nam', 0),
(44, 2, N'Chùa Dơi', 'http://surl.li/tkcaxe', N'Kiến trúc của ngôi chùa này được xem là tiêu biểu của Phật giáo Nam tông Khmer, chùa được xây dựng vào thế kỷ 16 nhưng cho đến nay toàn bộ công trình còn giữ được tình trạng tốt và vẫn là nơi sinh hoạt tôn giáo mang ý nghĩa quan trọng của người dân trong vùng. Điều Đặc biệt khi đi đây là du khách sẽ thấy hàng nghìn con dơi khá lớn treo mình trên cây trong khuôn viên chùa giống như chúng đã quen thuộc với nơi này vậy', N'Kiến trúc của ngôi chùa này được xem là tiêu biểu của Phật giáo Nam tông Khmer, chùa được xây dựng vào thế kỷ 16 nhưng cho đến nay toàn bộ công trình còn giữ được tình trạng tốt và vẫn là nơi sinh hoạt tôn giáo mang ý nghĩa quan trọng của người dân trong vùng. Điều Đặc biệt khi đi đây là du khách sẽ thấy hàng nghìn con dơi khá lớn treo mình trên cây trong khuôn viên chùa giống như chúng đã quen thuộc với nơi này vậy

- Đánh giá từ du khách: 4.5/5.0 sao.
- Địa phương: Sóc Trăng (Miền Nam).
- Đặc trưng nổi bật: chùa, Phật giáo, con dơi.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Sóc Trăng, Việt Nam', 0),
(44, 3, N'Vườn cò Tân Long', 'http://surl.li/acmlvm', N'Với quang cảnh thiên nhiên hoang sơ và hệ sinh thái động thực vật đa dạng. Đặc biệt là các giống loài cò quý hiếm.', N'Với quang cảnh thiên nhiên hoang sơ và hệ sinh thái động thực vật đa dạng. Đặc biệt là các giống loài cò quý hiếm.

- Đánh giá từ du khách: 4.2/5.0 sao.
- Địa phương: Sóc Trăng (Miền Nam).
- Đặc trưng nổi bật: hoang sơ, cò, quý hiếm.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Sóc Trăng, Việt Nam', 0),
(44, 2, N'Biển Hồ Bể', 'http://surl.li/urzgei', N'Khu vực này được hình thành do sự bãi bồi và quá trình xâm lấn của nước biển, làm nên một vùng hồ trũng rộng lớn. Bãi biển  hồ này còn được thiên nhiên ưu ái bằng một bờ cát trắng dài hàng cây số. Do chưa đưa vào khai thác du lịch mạnh, bãi biển vẫn giữ được nét hoang sơ, tự nhiên vốn có mang lại sự yên bình, tự do cho du khách', N'Khu vực này được hình thành do sự bãi bồi và quá trình xâm lấn của nước biển, làm nên một vùng hồ trũng rộng lớn. Bãi biển  hồ này còn được thiên nhiên ưu ái bằng một bờ cát trắng dài hàng cây số. Do chưa đưa vào khai thác du lịch mạnh, bãi biển vẫn giữ được nét hoang sơ, tự nhiên vốn có mang lại sự yên bình, tự do cho du khách

- Đánh giá từ du khách: 4.3/5.0 sao.
- Địa phương: Sóc Trăng (Miền Nam).
- Đặc trưng nổi bật: xâm lấn, hồ trũng, cát trắng, hoang sơ, bình yên.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Sóc Trăng, Việt Nam', 0),
(44, 2, N'Chùa Som Rong', 'http://surl.li/btdhtl', N'Là một nơi đặc biệt quan trọng không chỉ do tín ngưỡng tôn giáo, mà còn do ngôi chùa này có một thư viện lớn với hơn 1500 đầu sách, phục vụ cho các bạn thiếu nhi, bà con tại nơi này. Ngôi bảo tháp được phủ một màu xám huyền bí thay vì màu vàng thường gặp; Pho tượng phật nằm dài hơn 63 mét, cao hơn mặt đất khoảng 28 mét, cộng thêm chiều cao 22 mét khiến cho pho tượng vô cùng uy nghi; chùa Som Rong thường được nhiều khách du lịch lựa chọn ghé thăm', N'Là một nơi đặc biệt quan trọng không chỉ do tín ngưỡng tôn giáo, mà còn do ngôi chùa này có một thư viện lớn với hơn 1500 đầu sách, phục vụ cho các bạn thiếu nhi, bà con tại nơi này. Ngôi bảo tháp được phủ một màu xám huyền bí thay vì màu vàng thường gặp; Pho tượng phật nằm dài hơn 63 mét, cao hơn mặt đất khoảng 28 mét, cộng thêm chiều cao 22 mét khiến cho pho tượng vô cùng uy nghi; chùa Som Rong thường được nhiều khách du lịch lựa chọn ghé thăm

- Đánh giá từ du khách: 4.5/5.0 sao.
- Địa phương: Sóc Trăng (Miền Nam).
- Đặc trưng nổi bật: tín ngưỡng, tôn giáo, bảo tháp, tượng.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Sóc Trăng, Việt Nam', 0);
GO
INSERT INTO TouristSpots (location_id, category_id, spot_name, thumbnail_url, short_summary, detailed_article, opening_hours, ticket_price_info, address_detail, is_featured) VALUES
(45, 2, N'Mộc Châu', 'http://surl.li/dzxuss', N'với đặc sản là những mùa hoa ban, hoa anh đào, hoa mận, hoa cải vàng… tràn ngập hương sắc. Mộc Châu cũng là cái tên kinh điển nhất khi nhắc đến du lịch vùng Tây Bắc với cung đường phượt đẹp như tranh vẽ', N'với đặc sản là những mùa hoa ban, hoa anh đào, hoa mận, hoa cải vàng… tràn ngập hương sắc. Mộc Châu cũng là cái tên kinh điển nhất khi nhắc đến du lịch vùng Tây Bắc với cung đường phượt đẹp như tranh vẽ

- Đánh giá từ du khách: 4.5/5.0 sao.
- Địa phương: Sơn La (Miền Bắc).
- Đặc trưng nổi bật: hoa đào, hoa mận, đường phượt.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Sơn La, Việt Nam', 0),
(45, 3, N'Ngũ động bản Ông', 'http://surl.li/pdnwji', N'Đây là hệ thống gồm 5 hang động được người dân địa phương phát hiện lần đầu tiên vào năm 2006. Vì tại đây chưa có nhiều dịch vụ du lịch nên những hang động vẫn giữ được vẻ đẹp hoang sơ, huyền bí. Bên trong hang được điểm xuyến bởi những khối đá nhũ thạch khổng lồ với hình thù độc đáo.', N'Đây là hệ thống gồm 5 hang động được người dân địa phương phát hiện lần đầu tiên vào năm 2006. Vì tại đây chưa có nhiều dịch vụ du lịch nên những hang động vẫn giữ được vẻ đẹp hoang sơ, huyền bí. Bên trong hang được điểm xuyến bởi những khối đá nhũ thạch khổng lồ với hình thù độc đáo.

- Đánh giá từ du khách: 4.5/5.0 sao.
- Địa phương: Sơn La (Miền Bắc).
- Đặc trưng nổi bật: động, hoang sơ, huyền bí, đá nhũ hạch.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Sơn La, Việt Nam', 0),
(45, 3, N'Rừng thông bản Áng', 'http://surl.li/piwwef', N'Khu rừng có tổng diện tích lên đến 43ha với bầu không khí trong lành và khung cảnh thông xanh trập trùng trông rất mát mắt.  Bạn có thể trải nghiệm cắm trại qua đêm tại rừng thông bản Áng để thỏa sức hít thở khí trời se lạnh và đón mình bình.', N'Khu rừng có tổng diện tích lên đến 43ha với bầu không khí trong lành và khung cảnh thông xanh trập trùng trông rất mát mắt.  Bạn có thể trải nghiệm cắm trại qua đêm tại rừng thông bản Áng để thỏa sức hít thở khí trời se lạnh và đón mình bình.

- Đánh giá từ du khách: 4.3/5.0 sao.
- Địa phương: Sơn La (Miền Bắc).
- Đặc trưng nổi bật: rừng, thông, cắm trại, bản Áng.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Sơn La, Việt Nam', 0),
(45, 3, N'Thác Dải Yếm', 'http://surl.li/uvrsec', N'Thác cao hơn 100m, chia thành 2 tầng chính. Trong đó tầng thứ nhất có tổng cộng 9 bậc, tầng thứ hai có 5 bậc. Vào độ từ tháng 4 đến tháng 10 hàng năm, khi lượng nước đổ về nhiều sẽ tạo nên những dòng chạy mạnh mẽ, tung bọt trắng xóa rất đẹp mắt', N'Thác cao hơn 100m, chia thành 2 tầng chính. Trong đó tầng thứ nhất có tổng cộng 9 bậc, tầng thứ hai có 5 bậc. Vào độ từ tháng 4 đến tháng 10 hàng năm, khi lượng nước đổ về nhiều sẽ tạo nên những dòng chạy mạnh mẽ, tung bọt trắng xóa rất đẹp mắt

- Đánh giá từ du khách: 4.6/5.0 sao.
- Địa phương: Sơn La (Miền Bắc).
- Đặc trưng nổi bật: dòng chảy, thác.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Sơn La, Việt Nam', 0),
(45, 3, N'Đỉnh Tà Xua', 'http://surl.li/hpreeq', N'Từ trên đỉnh, bạn có thể phóng tầm mắt chiêm ngưỡng khung cảnh hùng vĩ xung quanh với những dải ruộng bậc thang xanh mướt, thấp thoáng xa xa là mái lá khói bếp, tay có thể chạm đến mây trời.', N'Từ trên đỉnh, bạn có thể phóng tầm mắt chiêm ngưỡng khung cảnh hùng vĩ xung quanh với những dải ruộng bậc thang xanh mướt, thấp thoáng xa xa là mái lá khói bếp, tay có thể chạm đến mây trời.

- Đánh giá từ du khách: 4.8/5.0 sao.
- Địa phương: Sơn La (Miền Bắc).
- Đặc trưng nổi bật: đỉnh, ruộng bậc thang, mây trời..', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Sơn La, Việt Nam', 0),
(54, 3, N'Núi Bà Đen', 'http://surl.li/zaoqyj', N'núi Bà Đen còn được biết đến như “nóc nhà” của Nam Bộ với đỉnh cao nhất là 986 m, diện tích 24 km², Nếu yêu thích vẻ đẹp bao la của đất trời, muốn chiêm ngưỡng cảnh đẹp từ trên cao thì có thể lựa chọn di chuyển bằng cáp treo từ chân núi lên đỉnh núi.', N'núi Bà Đen còn được biết đến như “nóc nhà” của Nam Bộ với đỉnh cao nhất là 986 m, diện tích 24 km², Nếu yêu thích vẻ đẹp bao la của đất trời, muốn chiêm ngưỡng cảnh đẹp từ trên cao thì có thể lựa chọn di chuyển bằng cáp treo từ chân núi lên đỉnh núi.

- Đánh giá từ du khách: 4.5/5.0 sao.
- Địa phương: Tây Ninh (Miền Nam).
- Đặc trưng nổi bật: nóc nhà, cáp treo, núi.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Tây Ninh, Việt Nam', 0),
(54, 2, N'Tòa thánh Tây Ninh', 'http://surl.li/wqpvnz', N'Tòa thánh chính là địa điểm du lịch Tây Ninh dành cho những dân phượt muốn tìm hiểu về nét văn hóa và nét kiến trúc tiêu biểu tại nơi đây, Phong cách thiết kế của công trình vô cùng độc đáo, các chi tiết được trạm trổ hoa văn kỳ công và mang nhiều nét biểu tượng cho văn hóa mảnh đất này.', N'Tòa thánh chính là địa điểm du lịch Tây Ninh dành cho những dân phượt muốn tìm hiểu về nét văn hóa và nét kiến trúc tiêu biểu tại nơi đây, Phong cách thiết kế của công trình vô cùng độc đáo, các chi tiết được trạm trổ hoa văn kỳ công và mang nhiều nét biểu tượng cho văn hóa mảnh đất này.

- Đánh giá từ du khách: 4.7/5.0 sao.
- Địa phương: Tây Ninh (Miền Nam).
- Đặc trưng nổi bật: tòa thánh, kiến trúc, trạm trổ, hoa văn.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Tây Ninh, Việt Nam', 0),
(54, 2, N'Hồ Dầu Tiếng', 'http://surl.li/lftayu', N'Hồ Dầu Tiếng được xây dựng với mục đích cung cấp nước cho sinh hoạt, ngoài ra nơi đây còn là điểm du lịch vô cùng hot với phong cảnh êm đềm, thơ mộng tựa như trong chuyện cổ tích. Bạn sẽ được thả hồn vào khung cảnh thiên nhiên tuyệt đẹp với non nước hữu tình, mây trời hiền hòa, sắc xanh bạt ngàn của màu nước và màu trời. Những ghềnh đá nhấp nhô quanh ốc đảo trên hồ chính là điểm dừng chân và cũng là background tuyệt đẹp cho bạn để sống ảo.', N'Hồ Dầu Tiếng được xây dựng với mục đích cung cấp nước cho sinh hoạt, ngoài ra nơi đây còn là điểm du lịch vô cùng hot với phong cảnh êm đềm, thơ mộng tựa như trong chuyện cổ tích. Bạn sẽ được thả hồn vào khung cảnh thiên nhiên tuyệt đẹp với non nước hữu tình, mây trời hiền hòa, sắc xanh bạt ngàn của màu nước và màu trời. Những ghềnh đá nhấp nhô quanh ốc đảo trên hồ chính là điểm dừng chân và cũng là background tuyệt đẹp cho bạn để sống ảo.

- Đánh giá từ du khách: 4.0/5.0 sao.
- Địa phương: Tây Ninh (Miền Nam).
- Đặc trưng nổi bật: thiên nhiên, cung cấp nước, ghềnh đá, ốc đảo.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Tây Ninh, Việt Nam', 0),
(54, 2, N'Tháp Chóp Mạt', 'http://surl.li/wnvrio', N'Tòa tháp này có kiến trúc rất đặc biệt đó chính là được xây dựng nhỏ dần lên phía trên nhưng lại không hề có đỉnh chóp. Người Óc Eo rất khéo léo và thông minh khi xây dựng công trình, họ không hề chút xi măng nào làm vật liệu kết dính. Khi đến đây tham quan, du khách có thể thoải mái check in tại một không gian vô cùng yên bình và mang nét hoài cổ của địa điểm du lịch Tây Ninh này.', N'Tòa tháp này có kiến trúc rất đặc biệt đó chính là được xây dựng nhỏ dần lên phía trên nhưng lại không hề có đỉnh chóp. Người Óc Eo rất khéo léo và thông minh khi xây dựng công trình, họ không hề chút xi măng nào làm vật liệu kết dính. Khi đến đây tham quan, du khách có thể thoải mái check in tại một không gian vô cùng yên bình và mang nét hoài cổ của địa điểm du lịch Tây Ninh này.

- Đánh giá từ du khách: 4.0/5.0 sao.
- Địa phương: Tây Ninh (Miền Nam).
- Đặc trưng nổi bật: tháp, nhỏ dần, hoài cổ.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Tây Ninh, Việt Nam', 0),
(54, 3, N'Vườn quốc gia Lò Gò -  Xa Mát', 'http://surl.li/mobftk', N'tới đây, du khách có thể ngắm nhìn các loài động, thực vật quý hiếm mà bạn khó có cơ hội được nhìn ngắm ngoài đời. Có rất nhiều những loài động vật quý hiếm được liệt kê vào sách đỏ. Ngoài ra, du khách cũng có thể trải nghiệm rất nhiều những hoạt động như đạp xe xuyên rừng, khám phá rừng bằng đường sông,…', N'tới đây, du khách có thể ngắm nhìn các loài động, thực vật quý hiếm mà bạn khó có cơ hội được nhìn ngắm ngoài đời. Có rất nhiều những loài động vật quý hiếm được liệt kê vào sách đỏ. Ngoài ra, du khách cũng có thể trải nghiệm rất nhiều những hoạt động như đạp xe xuyên rừng, khám phá rừng bằng đường sông,…

- Đánh giá từ du khách: 4.0/5.0 sao.
- Địa phương: Tây Ninh (Miền Nam).
- Đặc trưng nổi bật: dđộng vật, thực vật, quý hiếm, xuyên rừng.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Tây Ninh, Việt Nam', 0),
(48, 2, N'Chùa Keo', 'http://surl.li/ivqjww', N'Chùa Keo ở Thái Bình được xếp hạng là ngôi chùa cổ đẹp nhất tại Việt Nam. Chùa được xây dựng theo kiến trúc cổ kín từ thời nhà Lê. Chính vì lẽ đó mà chùa Keo được xem là một trong những địa điểm check-in Thái Bình mà bạn nhất định phải đến tham quan.', N'Chùa Keo ở Thái Bình được xếp hạng là ngôi chùa cổ đẹp nhất tại Việt Nam. Chùa được xây dựng theo kiến trúc cổ kín từ thời nhà Lê. Chính vì lẽ đó mà chùa Keo được xem là một trong những địa điểm check-in Thái Bình mà bạn nhất định phải đến tham quan.

- Đánh giá từ du khách: 4.5/5.0 sao.
- Địa phương: Thái Bình (Miền Bắc).
- Đặc trưng nổi bật: chùa, cổ kín.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Thái Bình, Việt Nam', 0),
(48, 2, N'Bãi biển Đồng Châu', 'http://surl.li/sbizem', N'Còn giữ nguyên vẻ đẹp hoang sơ thì hãy đến với bãi biển Đồng Châu. Với bờ cát trải dài 5km ôm lấy mặt biển mênh mông, xanh mướt đã vẻ nên một địa điểm du lịch độc đáo tại Bắc Trung Bộ. hững chiếc chòi canh nhấp nhô trên mặt nước tạo nên cảnh sắt thật là hữu tình.', N'Còn giữ nguyên vẻ đẹp hoang sơ thì hãy đến với bãi biển Đồng Châu. Với bờ cát trải dài 5km ôm lấy mặt biển mênh mông, xanh mướt đã vẻ nên một địa điểm du lịch độc đáo tại Bắc Trung Bộ. hững chiếc chòi canh nhấp nhô trên mặt nước tạo nên cảnh sắt thật là hữu tình.

- Đánh giá từ du khách: 3.5/5.0 sao.
- Địa phương: Thái Bình (Miền Bắc).
- Đặc trưng nổi bật: hoang sơ, cò, quý hiếm.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Thái Bình, Việt Nam', 0),
(48, 2, N'Bãi biển Cồn Đen', 'http://surl.li/yjhohk', N'hình ảnh đẹp nhất của biển và sự hoang sơ của khu rừng nguyên sinh. Đặc biệt, vào thời điểm bình minh và hoàng hôn thì vẻ đẹp nơi đây lại trở nên quyến rũ đến kỳ lạ, lúc này cũng là khoảnh khắc được nhiều người săn đón nhất. Với vẻ đẹp trong lành từ không khí cho đến mặt nước biển trong xanh cùng bãi cát trắng thì đây đích thị là một background cực xịn', N'hình ảnh đẹp nhất của biển và sự hoang sơ của khu rừng nguyên sinh. Đặc biệt, vào thời điểm bình minh và hoàng hôn thì vẻ đẹp nơi đây lại trở nên quyến rũ đến kỳ lạ, lúc này cũng là khoảnh khắc được nhiều người săn đón nhất. Với vẻ đẹp trong lành từ không khí cho đến mặt nước biển trong xanh cùng bãi cát trắng thì đây đích thị là một background cực xịn

- Đánh giá từ du khách: 4.0/5.0 sao.
- Địa phương: Thái Bình (Miền Bắc).
- Đặc trưng nổi bật: biển, hoang sơ, cát trắng, quyến rũ.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Thái Bình, Việt Nam', 0),
(48, 2, N'Nhà thờ Bác Trạch', 'http://surl.li/vgxrod', N'Đây chính là một trong những nhà thờ lớn nhất Việt Nam hiện nay với hoa văn trang trí công phu theo lối kiến trúc Roman.  Với vẻ đẹp này chắc chắn nhà thờ Bác Trạch là một địa điểm check-in Thái Bình độc đáo dành cho bạn.', N'Đây chính là một trong những nhà thờ lớn nhất Việt Nam hiện nay với hoa văn trang trí công phu theo lối kiến trúc Roman.  Với vẻ đẹp này chắc chắn nhà thờ Bác Trạch là một địa điểm check-in Thái Bình độc đáo dành cho bạn.

- Đánh giá từ du khách: 4.5/5.0 sao.
- Địa phương: Thái Bình (Miền Bắc).
- Đặc trưng nổi bật: nhà thờ, lớn nhất, Roman.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Thái Bình, Việt Nam', 0),
(48, 4, N'Làng dệt chiếu Hới', 'http://surl.li/hglflh', N'Nổi tiếng với những làng nghề truyền thống gần hàng trăm năm tuổi.  bạn còn được hiểu thêm về cuộc sống giản dị của người dân trong làng. Và bạn sẽ được người dân giới thiệu về quy trình để tạo ra được một một chiếc chiếu truyền thống, từ thu hoạch chế biến cói cho tới khâu thành phẩm. Những trải nghiệm này sẽ là một kỷ niệm khó quên cho chuyến đi của bạn.', N'Nổi tiếng với những làng nghề truyền thống gần hàng trăm năm tuổi.  bạn còn được hiểu thêm về cuộc sống giản dị của người dân trong làng. Và bạn sẽ được người dân giới thiệu về quy trình để tạo ra được một một chiếc chiếu truyền thống, từ thu hoạch chế biến cói cho tới khâu thành phẩm. Những trải nghiệm này sẽ là một kỷ niệm khó quên cho chuyến đi của bạn.

- Đánh giá từ du khách: 4.0/5.0 sao.
- Địa phương: Thái Bình (Miền Bắc).
- Đặc trưng nổi bật: truyền thống, chiếu..', N'Mở cửa tự do cả ngày', N'Miễn phí tham quan', N'Tỉnh/Thành phố Thái Bình, Việt Nam', 0),
(49, 2, N'Hồ Núi Cốc', 'http://surl.li/uizspq', N'Du khách có thể trải nghiệm ngồi thuyền thúng, khám phá động Thế giới Cổ tích và Âm phủ, động Ba Cây Thông, tham quan quần thể Thuyết Nhân Quả - Chùa Thiêng Thác Vàng, ngôi chùa nằm trong lòng Phật lớn nhất miền Bắc được ghi nhận kỷ lục Guniess.', N'Du khách có thể trải nghiệm ngồi thuyền thúng, khám phá động Thế giới Cổ tích và Âm phủ, động Ba Cây Thông, tham quan quần thể Thuyết Nhân Quả - Chùa Thiêng Thác Vàng, ngôi chùa nằm trong lòng Phật lớn nhất miền Bắc được ghi nhận kỷ lục Guniess.

- Đánh giá từ du khách: 4.5/5.0 sao.
- Địa phương: Thái Nguyên (Miền Bắc).
- Đặc trưng nổi bật: thuyền thúng, Guniess, chùa, tham quan.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Thái Nguyên, Việt Nam', 0),
(49, 2, N'Đồi chè Tân Cương', 'http://surl.li/hdpzzj', N'Một trong những địa điểm du lịch Thái Nguyên nổi tiếng chắc chắn không thể quên kể đến đó chính là đồi chè Tân Cương. Đây là một địa điểm thu hút sự quan tâm từ đông đảo khách du lịch nhờ vào cảnh quan thiên nhiên tuyệt đẹp, được bao phủ bởi một sắc xanh mát lạnh. Bất cứ ai đến đồi chè Tân Cương du lịch cũng đều có thể cảm nhận được sự tươi mới từ sâu trong tâm hồn, giúp bạn cảm thấy dễ chịu hơn bao giờ hết.', N'Một trong những địa điểm du lịch Thái Nguyên nổi tiếng chắc chắn không thể quên kể đến đó chính là đồi chè Tân Cương. Đây là một địa điểm thu hút sự quan tâm từ đông đảo khách du lịch nhờ vào cảnh quan thiên nhiên tuyệt đẹp, được bao phủ bởi một sắc xanh mát lạnh. Bất cứ ai đến đồi chè Tân Cương du lịch cũng đều có thể cảm nhận được sự tươi mới từ sâu trong tâm hồn, giúp bạn cảm thấy dễ chịu hơn bao giờ hết.

- Đánh giá từ du khách: 4.5/5.0 sao.
- Địa phương: Thái Nguyên (Miền Bắc).
- Đặc trưng nổi bật: trè, xanh, mát lạnh, dễ chịu.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Thái Nguyên, Việt Nam', 0),
(49, 2, N'Hồ Mai Miếu', 'http://surl.li/jnxjfw', N'nơi đây vốn được ví như một bức tranh thủy mặc vô cùng ấn tượng với khung cảnh núi non hữu tình khiến lòng người say đắm. Hồ Văn Miếu nổi bật với mặt hồ rộng, nước hồ trong veo kết hợp với cảnh quan kì vĩ xung quanh đã tạo nên một khung cảnh thơ mộng hấp dẫn hơn bao giờ hết. Cũng chỉ vì chưa được tập trung khai thác du lịch mạnh mẽ mà hồ Vai Miếu đã giữ được vẹn nguyên nét đẹp hoang sơ và trữ tình khiến nhiều người say mê.', N'nơi đây vốn được ví như một bức tranh thủy mặc vô cùng ấn tượng với khung cảnh núi non hữu tình khiến lòng người say đắm. Hồ Văn Miếu nổi bật với mặt hồ rộng, nước hồ trong veo kết hợp với cảnh quan kì vĩ xung quanh đã tạo nên một khung cảnh thơ mộng hấp dẫn hơn bao giờ hết. Cũng chỉ vì chưa được tập trung khai thác du lịch mạnh mẽ mà hồ Vai Miếu đã giữ được vẹn nguyên nét đẹp hoang sơ và trữ tình khiến nhiều người say mê.

- Đánh giá từ du khách: 3.5/5.0 sao.
- Địa phương: Thái Nguyên (Miền Bắc).
- Đặc trưng nổi bật: tranh, núi, ấn tượng.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Thái Nguyên, Việt Nam', 0),
(49, 2, N'Động Linh Sơn', 'http://surl.li/xogioj', N'Động Linh Sơn tỉnh Thái Nguyên có diện tích rộng rãi, vào mùa hè rất mát mẻ và mùa đông sẽ ấm áp vô cùng. Động nằm tại khu vực lưng chừng núi đá rộng lớn nên đã được người dân nơi đây lựa chọn xây dựng chùa thờ Phật. Cứ vào các ngày rằm, mùng một, người dân từ Thái Nguyên và nhiều tỉnh thành lân cận khác đều sẽ đến đây dâng hương lễ Phật rất náo nhiệt.', N'Động Linh Sơn tỉnh Thái Nguyên có diện tích rộng rãi, vào mùa hè rất mát mẻ và mùa đông sẽ ấm áp vô cùng. Động nằm tại khu vực lưng chừng núi đá rộng lớn nên đã được người dân nơi đây lựa chọn xây dựng chùa thờ Phật. Cứ vào các ngày rằm, mùng một, người dân từ Thái Nguyên và nhiều tỉnh thành lân cận khác đều sẽ đến đây dâng hương lễ Phật rất náo nhiệt.

- Đánh giá từ du khách: 4.0/5.0 sao.
- Địa phương: Thái Nguyên (Miền Bắc).
- Đặc trưng nổi bật: động, núi đã.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Thái Nguyên, Việt Nam', 0),
(49, 2, N'Thác Đát Đắng', 'http://surl.li/mxojry', N'bạn sẽ có cảm giác hệt như đang lạc bước vào một không gian mới mẻ, được tránh xa hoàn toàn sự xô bồ và náo nhiệt nơi phố thị. Cảnh núi rừng hùng vĩ, dòng nước xanh trong mát lành chính là những thứ ấn tượng khiến bạn có cảm giác thật sự thư giãn và mong muốn được tận hưởng sự yên bình hiếm thấy này mãi không thôi.', N'bạn sẽ có cảm giác hệt như đang lạc bước vào một không gian mới mẻ, được tránh xa hoàn toàn sự xô bồ và náo nhiệt nơi phố thị. Cảnh núi rừng hùng vĩ, dòng nước xanh trong mát lành chính là những thứ ấn tượng khiến bạn có cảm giác thật sự thư giãn và mong muốn được tận hưởng sự yên bình hiếm thấy này mãi không thôi.

- Đánh giá từ du khách: 4.0/5.0 sao.
- Địa phương: Thái Nguyên (Miền Bắc).
- Đặc trưng nổi bật: núi rừng, bình yên, thác.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Thái Nguyên, Việt Nam', 0),
(47, 2, N'Suối Hiêu', 'http://surl.li/fpkeqm', N'Nằm giữa khu rừng xanh mướt và những cánh đồng lúa bình yên, suối Hiêu cứ như thế mà yên ả chảy ríu rít ngày ngày để mang đến một địa điểm check-in Thanh Hóa vô cùng thơ mộng. Như một đóa hồng có gai, suối mang vẻ đẹp quyến rũ đến nao lòng nhưng lại có khả năng hóa đá tạm thời những gì rơi xuống bởi hàm lượng vôi rất cao.', N'Nằm giữa khu rừng xanh mướt và những cánh đồng lúa bình yên, suối Hiêu cứ như thế mà yên ả chảy ríu rít ngày ngày để mang đến một địa điểm check-in Thanh Hóa vô cùng thơ mộng. Như một đóa hồng có gai, suối mang vẻ đẹp quyến rũ đến nao lòng nhưng lại có khả năng hóa đá tạm thời những gì rơi xuống bởi hàm lượng vôi rất cao.

- Đánh giá từ du khách: 4.0/5.0 sao.
- Địa phương: Thanh Hóa (Miền Trung).
- Đặc trưng nổi bật: ríu rít, thơ mộng, quyến rũ, đồng lúa.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Thanh Hóa, Việt Nam', 0),
(47, 2, N'Ruộng bậc thang Pù Luông', 'http://surl.li/zkyyiq', N'Đến Thanh Hóa mà không đặt chân đến các đến các ruộng bậc thang Pù Luông để check-in thì thật là một thiếu sót to lớn. Ruộng bậc thang Pù Luông vừa là niềm tự hào của nhân dân ta, vừa là địa điểm check-in Thanh Hóa siêu hot', N'Đến Thanh Hóa mà không đặt chân đến các đến các ruộng bậc thang Pù Luông để check-in thì thật là một thiếu sót to lớn. Ruộng bậc thang Pù Luông vừa là niềm tự hào của nhân dân ta, vừa là địa điểm check-in Thanh Hóa siêu hot

- Đánh giá từ du khách: 4.7/5.0 sao.
- Địa phương: Thanh Hóa (Miền Trung).
- Đặc trưng nổi bật: ruộng bậc thang.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Thanh Hóa, Việt Nam', 0),
(47, 2, N'Suối cá Thần Cẩm Thủy', 'http://surl.li/bvriuv', N'Suối cá Thần là địa điểm gắn liền với tín ngưỡng của người dân tộc Mường, bởi nơi đây có lượng sinh sống đặc biệt dày đặc. Hiện nay, suối cá cũng đã trở thành một trong những địa điểm check-in Thanh Hóa độc đáo và nổi tiếng mà bạn có thể thêm vào lịch trình của mình nhé.', N'Suối cá Thần là địa điểm gắn liền với tín ngưỡng của người dân tộc Mường, bởi nơi đây có lượng sinh sống đặc biệt dày đặc. Hiện nay, suối cá cũng đã trở thành một trong những địa điểm check-in Thanh Hóa độc đáo và nổi tiếng mà bạn có thể thêm vào lịch trình của mình nhé.

- Đánh giá từ du khách: 4.5/5.0 sao.
- Địa phương: Thanh Hóa (Miền Trung).
- Đặc trưng nổi bật: tín ngưỡng, Mường, suối.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Thanh Hóa, Việt Nam', 0),
(47, 3, N'Vường quốc gia Bến En', 'http://surl.li/jewolc', N'là nơi sinh sống của nhiều loài động thực vật quý hiếm có thể kể đến lim xanh, bù hương, chò chỉ… gấu ngựa, phượng hoàng đất…Vườn Quốc gia Bến En được ví như lá phổi xanh xanh của Thanh Hóa bởi những cánh rừng xanh bất tận. Và xen lẫn vào màu xanh ấy là những hang động, dải núi đá cao gập ghềnh đã tạo nên những địa điểm check-in Thanh Hóa độc đáo và đĩnh đạc nhất.', N'là nơi sinh sống của nhiều loài động thực vật quý hiếm có thể kể đến lim xanh, bù hương, chò chỉ… gấu ngựa, phượng hoàng đất…Vườn Quốc gia Bến En được ví như lá phổi xanh xanh của Thanh Hóa bởi những cánh rừng xanh bất tận. Và xen lẫn vào màu xanh ấy là những hang động, dải núi đá cao gập ghềnh đã tạo nên những địa điểm check-in Thanh Hóa độc đáo và đĩnh đạc nhất.

- Đánh giá từ du khách: 4.0/5.0 sao.
- Địa phương: Thanh Hóa (Miền Trung).
- Đặc trưng nổi bật: lá phổi xanh, bất tấn, hang động, núi đá.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Thanh Hóa, Việt Nam', 0),
(47, 2, N'Động Từ Thức', 'http://surl.li/wbpxdd', N'Đào và được tạo thành từ muôn vàn hình dạng nhũ đá. Sâu bên trong động còn có một hồ nước nhỏ tạo nên một bức tranh vô cùng thơ mộng.', N'Đào và được tạo thành từ muôn vàn hình dạng nhũ đá. Sâu bên trong động còn có một hồ nước nhỏ tạo nên một bức tranh vô cùng thơ mộng.

- Đánh giá từ du khách: 4.0/5.0 sao.
- Địa phương: Thanh Hóa (Miền Trung).
- Đặc trưng nổi bật: nhũ đá, hồ nước, thơ mộng.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Thanh Hóa, Việt Nam', 0),
(50, 2, N'Đại Nội Huế', 'http://surl.li/hwchra', N'Nằm ở bờ Bắc của dòng sông Hương thơ mộng trữ tình, Đại Nội Huế với kiến trúc nghệ thuật cung đình và vườn hào độc đáo. Cũng là trung tâm hành chính, chính trị của triều đình nhà Nguyễn và nơi sinh hoạt của nhà vua hoàng gia ngày xưa.', N'Nằm ở bờ Bắc của dòng sông Hương thơ mộng trữ tình, Đại Nội Huế với kiến trúc nghệ thuật cung đình và vườn hào độc đáo. Cũng là trung tâm hành chính, chính trị của triều đình nhà Nguyễn và nơi sinh hoạt của nhà vua hoàng gia ngày xưa.

- Đánh giá từ du khách: 4.9/5.0 sao.
- Địa phương: Thừa Thiên Huế (Miền Trung).
- Đặc trưng nổi bật: kiến trúc, nghệ thuật, hành chính, chính trị, vua.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Thừa Thiên Huế, Việt Nam', 1),
(50, 2, N'Chùa Thiên Mụ', 'http://surl.li/erxdid', N'Ngôi chùa này là điểm tham quan Huế nổi tiếng và không thể thiếu trong mọi hành trình đến khám phá Huế của du khách.Cách trung tâm thành phố Huế khoảng 5km về phía Tây, với một tên gọi khác là chùa Linh Mụ, chùa nằm trên đồi Hà Khê, nhìn xuống dòng Hương thơ mộng. Ngôi chùa mang vẻ đẹp cổ kính lâu đời với những khuông viên rộng rãi,khung cảnh thanh tịnh và đặc biệt hình tháp Phước Duyên 7 tầng tại sân trước của chùa được xem là biểu tượng đặc trư...', N'Ngôi chùa này là điểm tham quan Huế nổi tiếng và không thể thiếu trong mọi hành trình đến khám phá Huế của du khách.Cách trung tâm thành phố Huế khoảng 5km về phía Tây, với một tên gọi khác là chùa Linh Mụ, chùa nằm trên đồi Hà Khê, nhìn xuống dòng Hương thơ mộng. Ngôi chùa mang vẻ đẹp cổ kính lâu đời với những khuông viên rộng rãi,khung cảnh thanh tịnh và đặc biệt hình tháp Phước Duyên 7 tầng tại sân trước của chùa được xem là biểu tượng đặc trưng cho thành phố Huế

- Đánh giá từ du khách: 4.5/5.0 sao.
- Địa phương: Thừa Thiên Huế (Miền Trung).
- Đặc trưng nổi bật: chùa, cổ kính, Linh Mụ, lâu đời, đặc trưng.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Thừa Thiên Huế, Việt Nam', 0),
(50, 2, N'Lăng Khải Định', 'http://surl.li/wavyrq', N'Nhắc đến Huế người ta không khỏi đề cập đến lăng tẩm thời Nguyễn. Tour du lịch của bạn sẽ thú vị hơn, nếu đừng chân ghé thăm điểm đến Lăng Khải Định. Du khách sẽ được chiêm ngưỡng đỉnh cao nghệ thuật tạo hình sành sứ và thủy tinh rất tinh xảo của bàn tay nghệ nhân thời xưa qua, bởi lẽ. Có thể nói lăng Khải Định là một công trình kết hợp độc đáo giữa kiến trúc Đông – Tây tinh xảo.', N'Nhắc đến Huế người ta không khỏi đề cập đến lăng tẩm thời Nguyễn. Tour du lịch của bạn sẽ thú vị hơn, nếu đừng chân ghé thăm điểm đến Lăng Khải Định. Du khách sẽ được chiêm ngưỡng đỉnh cao nghệ thuật tạo hình sành sứ và thủy tinh rất tinh xảo của bàn tay nghệ nhân thời xưa qua, bởi lẽ. Có thể nói lăng Khải Định là một công trình kết hợp độc đáo giữa kiến trúc Đông – Tây tinh xảo.

- Đánh giá từ du khách: 4.5/5.0 sao.
- Địa phương: Thừa Thiên Huế (Miền Trung).
- Đặc trưng nổi bật: thời Nguyễn, tạo hình, sành sứ, thủy tinh..', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Thừa Thiên Huế, Việt Nam', 0),
(50, 2, N'Lăng Minh Mạng', 'http://surl.li/pkhszj', N'Lăng Minh Mạng còn gọi là Hiếu Lăng, nằm trên núi Cẩm Khê, gần ngã ba Bằng Lãng là nơi hội lưu của hai dòng Hữu Trạch và Tả Trạch hợp thành sông Hương, cách cố đô Huế 12 km. Lăng Minh Mạng được xây dựng từ năm 1840 đến năm 1843 thì hoàn thành, huy động tới mười nghìn thợ và lính.', N'Lăng Minh Mạng còn gọi là Hiếu Lăng, nằm trên núi Cẩm Khê, gần ngã ba Bằng Lãng là nơi hội lưu của hai dòng Hữu Trạch và Tả Trạch hợp thành sông Hương, cách cố đô Huế 12 km. Lăng Minh Mạng được xây dựng từ năm 1840 đến năm 1843 thì hoàn thành, huy động tới mười nghìn thợ và lính.

- Đánh giá từ du khách: 5.0/5.0 sao.
- Địa phương: Thừa Thiên Huế (Miền Trung).
- Đặc trưng nổi bật: Cẩm Khê, nghìn thợ.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Thừa Thiên Huế, Việt Nam', 0),
(50, 2, N'Cầu Tràng Tiền', 'http://surl.li/cduiat', N'Một trong những chiếc cầu lâu đời tại Huế và trở thành biểu tượng du lịch của Huế không ai khác chính là cầu Tràng Tiền bắc qua sông Hương thơ mộng cũng là một “nàng thơ” kiều diễm của không ít văn nghệ sĩ trong nước.', N'Một trong những chiếc cầu lâu đời tại Huế và trở thành biểu tượng du lịch của Huế không ai khác chính là cầu Tràng Tiền bắc qua sông Hương thơ mộng cũng là một “nàng thơ” kiều diễm của không ít văn nghệ sĩ trong nước.

- Đánh giá từ du khách: 4.5/5.0 sao.
- Địa phương: Thừa Thiên Huế (Miền Trung).
- Đặc trưng nổi bật: biểu tượng, lâu đời.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Thừa Thiên Huế, Việt Nam', 0),
(51, 1, N'Biển Tân Thành', 'http://surl.li/rvmwpj', N'với làn nước trong xanh và bãi cát trắng, biển Tân Thành sở hữu vẻ đẹp rất riêng với bãi cát đen dài hơn 7km. Dọc theo bãi biển là cầu cảng màu xanh lam đặc trưng và các khu lưới người dân dựng lên để đánh bắt cá, nghêu…', N'với làn nước trong xanh và bãi cát trắng, biển Tân Thành sở hữu vẻ đẹp rất riêng với bãi cát đen dài hơn 7km. Dọc theo bãi biển là cầu cảng màu xanh lam đặc trưng và các khu lưới người dân dựng lên để đánh bắt cá, nghêu…

- Đánh giá từ du khách: 3.5/5.0 sao.
- Địa phương: Tiền Giang (Miền Nam).
- Đặc trưng nổi bật: bãi biển, xanh làm.', N'Mở cửa tự do cả ngày', N'Miễn phí tham quan', N'Tỉnh/Thành phố Tiền Giang, Việt Nam', 0),
(51, 3, N'Cầu Mỹ Thuận', 'http://surl.li/dtzopp', N'Sau 03 năm thi công, cầu Mỹ Thuận được khánh thành vào năm 2000 và là cây cầu dây văng đầu tiên tại Việt Nam. Với kiến trúc đồ sộ, độc đáo, cây cầu đã trở thành địa điểm check-in của bao thế hệ. Dù bạn di chuyển bằng xe máy hay ô tô thì cũng đều có thể sắp xếp lịch trình đi ngang đây và chiêm ngưỡng vẻ đẹp của cây cầu. Đặc biệt, khi màn đêm buông xuống thì cầu sẽ trở nên nổi bật hơn với hệ thống đèn chiếu sáng và trang trí đấy!', N'Sau 03 năm thi công, cầu Mỹ Thuận được khánh thành vào năm 2000 và là cây cầu dây văng đầu tiên tại Việt Nam. Với kiến trúc đồ sộ, độc đáo, cây cầu đã trở thành địa điểm check-in của bao thế hệ. Dù bạn di chuyển bằng xe máy hay ô tô thì cũng đều có thể sắp xếp lịch trình đi ngang đây và chiêm ngưỡng vẻ đẹp của cây cầu. Đặc biệt, khi màn đêm buông xuống thì cầu sẽ trở nên nổi bật hơn với hệ thống đèn chiếu sáng và trang trí đấy!

- Đánh giá từ du khách: 4.5/5.0 sao.
- Địa phương: Tiền Giang (Miền Nam).
- Đặc trưng nổi bật: cầu, đèn chiếu, 3 năm thi công.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Tiền Giang, Việt Nam', 0),
(51, 2, N'Nhà Thờ Cái Bè', 'http://surl.li/noizrb', N'Sở hữu nét kiến trúc Roman đặc trưng, nhà thờ Cái Bè không những đóng vai trò quan trọng trong đời sống tôn giáo của người dân nơi đây mà còn là địa điểm tham quan hấp dẫn ở Tiền Giang. Điểm nổi bật nhất của nhà thờ Cái Bè là tháp chuông được xem là cao nhất khu vực Đồng bằng Sông Cửu Long. Ngoài ra, chính diện nhà thờ hướng ra ngã ba sông Cái Bè tựa như đang ôm trọn đất trời. Khuôn viên được bố trí nhiều cây xanh, mang đến cảnh quan đẹp mắt', N'Sở hữu nét kiến trúc Roman đặc trưng, nhà thờ Cái Bè không những đóng vai trò quan trọng trong đời sống tôn giáo của người dân nơi đây mà còn là địa điểm tham quan hấp dẫn ở Tiền Giang. Điểm nổi bật nhất của nhà thờ Cái Bè là tháp chuông được xem là cao nhất khu vực Đồng bằng Sông Cửu Long. Ngoài ra, chính diện nhà thờ hướng ra ngã ba sông Cái Bè tựa như đang ôm trọn đất trời. Khuôn viên được bố trí nhiều cây xanh, mang đến cảnh quan đẹp mắt

- Đánh giá từ du khách: 4.0/5.0 sao.
- Địa phương: Tiền Giang (Miền Nam).
- Đặc trưng nổi bật: kiến trúc Roman, tôn giáo, tháo chuông.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Tiền Giang, Việt Nam', 0),
(51, 2, N'Chùa Linh Thứu', 'http://surl.li/cdhewg', N'Đây là một trong những ngôi chùa có lịch sử lâu đời nhất tại tỉnh Tiền Giang. Đặc biệt hơn, nơi này gắn liền với câu chuyện thoát chết của vua Gia Long được lưu truyền qua nhiều thế hệ. Đây là một trong những ngôi chùa có lịch sử lâu đời nhất tại tỉnh Tiền Giang. Đặc biệt hơn, nơi này gắn liền với câu chuyện thoát chết của vua Gia Long được lưu truyền qua nhiều thế hệ.', N'Đây là một trong những ngôi chùa có lịch sử lâu đời nhất tại tỉnh Tiền Giang. Đặc biệt hơn, nơi này gắn liền với câu chuyện thoát chết của vua Gia Long được lưu truyền qua nhiều thế hệ. Đây là một trong những ngôi chùa có lịch sử lâu đời nhất tại tỉnh Tiền Giang. Đặc biệt hơn, nơi này gắn liền với câu chuyện thoát chết của vua Gia Long được lưu truyền qua nhiều thế hệ.

- Đánh giá từ du khách: 4.0/5.0 sao.
- Địa phương: Tiền Giang (Miền Nam).
- Đặc trưng nổi bật: lịch sử, Gia Long, chùa.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Tiền Giang, Việt Nam', 0),
(51, 2, N'Nhà thờ Thánh Tòa', 'http://surl.li/migylg', N'Nhà thờ tọa lạc tại số 32 đường Hùng Vương, P.7, TP. Mỹ Tho. Có tuổi đời hơn 100 năm và trải qua nhiều lần trùng tu nhưng nhà thờ chánh tòa Tiền Giang vẫn giữ được nét đẹp cổ kính với những họa tiết tinh xảo và lối kiến trúc Hy Lạp phục hưng đặc trưng.', N'Nhà thờ tọa lạc tại số 32 đường Hùng Vương, P.7, TP. Mỹ Tho. Có tuổi đời hơn 100 năm và trải qua nhiều lần trùng tu nhưng nhà thờ chánh tòa Tiền Giang vẫn giữ được nét đẹp cổ kính với những họa tiết tinh xảo và lối kiến trúc Hy Lạp phục hưng đặc trưng.

- Đánh giá từ du khách: 4.5/5.0 sao.
- Địa phương: Tiền Giang (Miền Nam).
- Đặc trưng nổi bật: hơn 100 năm, trùng tu, tinh xảo, Hy lạp.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Tiền Giang, Việt Nam', 0),
(46, 4, N'Chợ Bến Thành', 'http://surl.li/xyzzzd', N'Đây là một trong những địa điểm du lịch Thành phố Hồ Chí Minh nổi tiếng nhất nằm ngay trung tâm thành phố và luôn tấp nập người ra vào mua bán, du khách check in mỗi ngày. Chợ Bến Thành buôn bán tất tần tật những mặt hàng từ thực phẩm, vải vóc, quần áo, đồ gia dụng, đặc sản Sài Gòn,… và quan trọng là khu ẩm thực cực kỳ hấp dẫn ở chợ và những góc check in ấn tượng sẽ làm bạn luôn muốn lưu lại nơi đây thật lâu.', N'Đây là một trong những địa điểm du lịch Thành phố Hồ Chí Minh nổi tiếng nhất nằm ngay trung tâm thành phố và luôn tấp nập người ra vào mua bán, du khách check in mỗi ngày. Chợ Bến Thành buôn bán tất tần tật những mặt hàng từ thực phẩm, vải vóc, quần áo, đồ gia dụng, đặc sản Sài Gòn,… và quan trọng là khu ẩm thực cực kỳ hấp dẫn ở chợ và những góc check in ấn tượng sẽ làm bạn luôn muốn lưu lại nơi đây thật lâu.

- Đánh giá từ du khách: 4.5/5.0 sao.
- Địa phương: TP. Hồ Chí Minh (Miền Nam).
- Đặc trưng nổi bật: trung tâm, mua bán, chợ.', N'Mở cửa tự do cả ngày', N'Miễn phí tham quan', N'Tỉnh/Thành phố TP. Hồ Chí Minh, Việt Nam', 0),
(46, 2, N'Dinh Đọc Lập', 'http://surl.li/okcots', N'Nơi đây đã được công nhận là 1 trong 10 di tích quốc gia đặc biệt của Việt Nam vào năm 2009. Dinh Độc Lập là nơi trưng bày và lưu giữ những hình ảnh, hiện vật giá trị từ những năm của thế kỷ 19 theo từng chủ đề khác nhau. Đặc biệt nơi đây vẫn còn giữ nguyên nội thất của những căn phòng quan trọng như phòng khánh tiết, phòng nội các,....', N'Nơi đây đã được công nhận là 1 trong 10 di tích quốc gia đặc biệt của Việt Nam vào năm 2009. Dinh Độc Lập là nơi trưng bày và lưu giữ những hình ảnh, hiện vật giá trị từ những năm của thế kỷ 19 theo từng chủ đề khác nhau. Đặc biệt nơi đây vẫn còn giữ nguyên nội thất của những căn phòng quan trọng như phòng khánh tiết, phòng nội các,....

- Đánh giá từ du khách: 5.0/5.0 sao.
- Địa phương: TP. Hồ Chí Minh (Miền Nam).
- Đặc trưng nổi bật: di tích, trừng bày.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố TP. Hồ Chí Minh, Việt Nam', 0),
(46, 2, N'Nhà thờ Đức Bà', 'http://surl.li/elnblm', N'Cũng nằm ngay trung tâm quận 1, nhà thờ Đức Bà là địa điểm du lịch thành phố Hồ Chí Minh mà bạn nhất định phải ghé đến. Nhà thờ Đức Bà là một công trình kiến trúc độc đáo mang đậm phong cách Châu Âu, là nơi sinh hoạt và tổ chức các buổi Thánh lễ cho những người theo đạo Công giáo ở Sài Thành.', N'Cũng nằm ngay trung tâm quận 1, nhà thờ Đức Bà là địa điểm du lịch thành phố Hồ Chí Minh mà bạn nhất định phải ghé đến. Nhà thờ Đức Bà là một công trình kiến trúc độc đáo mang đậm phong cách Châu Âu, là nơi sinh hoạt và tổ chức các buổi Thánh lễ cho những người theo đạo Công giáo ở Sài Thành.

- Đánh giá từ du khách: 4.8/5.0 sao.
- Địa phương: TP. Hồ Chí Minh (Miền Nam).
- Đặc trưng nổi bật: quận 1, độc đáo.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố TP. Hồ Chí Minh, Việt Nam', 0),
(46, 2, N'Bảo tàng lịch sử Việt Nam', 'http://surl.li/tvoyhe', N'Bảo tàng lịch sử Việt Nam được xây dựng và hoạt động từ những năm đầu thế kỷ 20, là nơi lưu giữ và bảo tồn những hình ảnh, cổ vật từ thuở sơ khai đến nay. Bảo tàng lịch sử Việt Nam thu hút phần lớn những du khách yêu lịch sử và kiến trúc pha trộn giữa 2 phong cách Á – Âu độc đáo.', N'Bảo tàng lịch sử Việt Nam được xây dựng và hoạt động từ những năm đầu thế kỷ 20, là nơi lưu giữ và bảo tồn những hình ảnh, cổ vật từ thuở sơ khai đến nay. Bảo tàng lịch sử Việt Nam thu hút phần lớn những du khách yêu lịch sử và kiến trúc pha trộn giữa 2 phong cách Á – Âu độc đáo.

- Đánh giá từ du khách: 4.5/5.0 sao.
- Địa phương: TP. Hồ Chí Minh (Miền Nam).
- Đặc trưng nổi bật: lịch sử, bảo tồn, cổ vật, Á - Âu.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố TP. Hồ Chí Minh, Việt Nam', 0),
(46, 2, N'Địa đạo Củ Chi', 'http://surl.li/ebxvcg', N'Nơi đây là di tích quốc gia đặc biệt, gắn liền với lịch sử chiến tranh Việt Nam, từng là căn cứ địa quan trọng và cũng là nơi sinh hoạt chung bao gồm bệnh xá, nhà bếp, nơi làm việc,… của quân đội ta trong cuộc kháng chiến chống quân xâm lược, giành lại toàn vẹn lãnh thổ. Bên cạnh đó, bên trong địa đạo Củ Chi còn tái hiện tại cuộc sống của họ qua những qua những mô hình người và vật rất chân thật, ấn tượng. Nơi đây là một trong những điểm đến hấp ...', N'Nơi đây là di tích quốc gia đặc biệt, gắn liền với lịch sử chiến tranh Việt Nam, từng là căn cứ địa quan trọng và cũng là nơi sinh hoạt chung bao gồm bệnh xá, nhà bếp, nơi làm việc,… của quân đội ta trong cuộc kháng chiến chống quân xâm lược, giành lại toàn vẹn lãnh thổ. Bên cạnh đó, bên trong địa đạo Củ Chi còn tái hiện tại cuộc sống của họ qua những qua những mô hình người và vật rất chân thật, ấn tượng. Nơi đây là một trong những điểm đến hấp dẫn của những tour Hồ Chí Minh mà bạn không nên bỏ qua trong chuyến đi của mình.

- Đánh giá từ du khách: 4.5/5.0 sao.
- Địa phương: TP. Hồ Chí Minh (Miền Nam).
- Đặc trưng nổi bật: di tích, lịch sử, mô hình, ấn tượng..', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố TP. Hồ Chí Minh, Việt Nam', 0),
(1, 3, N'Rừng Tràm Trà Sư', 'https://s.net.vn/PSFP', N'Khu rừng tràm đẹp nhất và nổi tiếng nhất Việt Nam', N'Khu rừng tràm đẹp nhất và nổi tiếng nhất Việt Nam

- Đánh giá từ du khách: 4.4/5.0 sao.
- Địa phương: An Giang (Miền Nam).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố An Giang, Việt Nam', 0),
(1, 3, N'Hồ Soài So', 'https://s.net.vn/zMn6', N'Hồ nước nhân tạo lớn nhất An Giang', N'Hồ nước nhân tạo lớn nhất An Giang

- Đánh giá từ du khách: 4.3/5.0 sao.
- Địa phương: An Giang (Miền Nam).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố An Giang, Việt Nam', 0),
(1, 2, N'Chùa Lầu', 'https://s.net.vn/pPll', N'Là một ngôi chùa đã có lịch sử hơn 130 năm', N'Là một ngôi chùa đã có lịch sử hơn 130 năm

- Đánh giá từ du khách: 4.7/5.0 sao.
- Địa phương: An Giang (Miền Nam).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố An Giang, Việt Nam', 0),
(1, 2, N'Miếu Bà Chúa Xứ', 'https://s.net.vn/r9Yr', N'Miếu Bà Chúa Xứ là một trong những địa điểm tâm linh nổi tiếng nhất An Giang', N'Miếu Bà Chúa Xứ là một trong những địa điểm tâm linh nổi tiếng nhất An Giang

- Đánh giá từ du khách: 4.3/5.0 sao.
- Địa phương: An Giang (Miền Nam).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố An Giang, Việt Nam', 0),
(1, 2, N'Thiền Viện Trúc Lâm', 'https://s.net.vn/0Cyg', N'Là một điểm đến tâm linh và du lịch vô cùng hấp dẫn ở miền Tây', N'Là một điểm đến tâm linh và du lịch vô cùng hấp dẫn ở miền Tây

- Đánh giá từ du khách: 4.7/5.0 sao.
- Địa phương: An Giang (Miền Nam).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố An Giang, Việt Nam', 0),
(2, 2, N'Núi Dinh Vũng Tàu', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQK5hQDfkci2z3IWc-qBxtVU6KPcIMwYRc7lQ&s', N'Núi Dinh nổi bật với những vách đá dựng đứng, tạo nên một bức tranh thiên nhiên hùng vĩ', N'Núi Dinh nổi bật với những vách đá dựng đứng, tạo nên một bức tranh thiên nhiên hùng vĩ

- Đánh giá từ du khách: 4.5/5.0 sao.
- Địa phương: Bà Rịa - Vũng Tàu (Miền Nam).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Bà Rịa - Vũng Tàu, Việt Nam', 0),
(2, 2, N'Bãi Sau', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ7KnCQZ8kVAgofoujsywHu0xyF-NBMyfHidA&s', N'Bãi Sau được biết đến là một trong những bãi biển đẹp và lớn nhất Việt Nam', N'Bãi Sau được biết đến là một trong những bãi biển đẹp và lớn nhất Việt Nam

- Đánh giá từ du khách: 4.3/5.0 sao.
- Địa phương: Bà Rịa - Vũng Tàu (Miền Nam).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Bà Rịa - Vũng Tàu, Việt Nam', 0),
(2, 2, N'Hồ Tràm', 'https://vcdn1-dulich.vnecdn.net/2024/09/19/cau-Ho-Tram-5872-1726743933.jpg?w=460&h=0&q=100&dpr=2&fit=crop&s=ga2oqi-VuSpZfMneC_YG6Q', N'Là một trong những bãi biển đẹp nhất khu vực miền Nam', N'Là một trong những bãi biển đẹp nhất khu vực miền Nam

- Đánh giá từ du khách: 4.3/5.0 sao.
- Địa phương: Bà Rịa - Vũng Tàu (Miền Nam).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Bà Rịa - Vũng Tàu, Việt Nam', 0),
(2, 2, N'Suối Ồ', 'https://luhanhvietnam.com.vn/du-lich/vnt_upload/news/10_2022/suoi-o-an-giang.jpg', N'Nơi đây nổi tiếng với vẻ đẹp hiếm có, vừa có suối nước ngọt, vừa có bãi biển nước mặn giao hòa trong cùng một khu vực.', N'Nơi đây nổi tiếng với vẻ đẹp hiếm có, vừa có suối nước ngọt, vừa có bãi biển nước mặn giao hòa trong cùng một khu vực.

- Đánh giá từ du khách: 3.5/5.0 sao.
- Địa phương: Bà Rịa - Vũng Tàu (Miền Nam).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Bà Rịa - Vũng Tàu, Việt Nam', 0),
(2, 2, N'Côn Đảo Vũng Tàu', 'https://condao.com.vn/uploads/news/2023_03/toan-canh-thi-tran-con-dao_1.jpg', N'Là một quần đảo nổi tiếng với vẻ đẹp thiên nhiên hoang sơ, mà còn mang đậm dấu ấn lịch sử với các di tích gắn liền thời kỳ chiến tranh.', N'Là một quần đảo nổi tiếng với vẻ đẹp thiên nhiên hoang sơ, mà còn mang đậm dấu ấn lịch sử với các di tích gắn liền thời kỳ chiến tranh.

- Đánh giá từ du khách: 4.6/5.0 sao.
- Địa phương: Bà Rịa - Vũng Tàu (Miền Nam).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Bà Rịa - Vũng Tàu, Việt Nam', 0);
GO
INSERT INTO TouristSpots (location_id, category_id, spot_name, thumbnail_url, short_summary, detailed_article, opening_hours, ticket_price_info, address_detail, is_featured) VALUES
(8, 2, N'Chùa cổ Bồ Đà', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRS1BhO9oORxURb02dkvJIwVfm1Fy4TQFzJdg&s', N'Là một trong những ngôi chùa cổ nổi tiếng và đặc sắc nhất vùng Kinh Bắc', N'Là một trong những ngôi chùa cổ nổi tiếng và đặc sắc nhất vùng Kinh Bắc

- Đánh giá từ du khách: 4.5/5.0 sao.
- Địa phương: Bắc Giang (Miền Bắc).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Bắc Giang, Việt Nam', 0),
(8, 2, N'Thác Thùm Thùm', 'https://nld.mediacdn.vn/S5KKUQrkCvT6Eb8lVn0QdkQXCW1U7p/Image/2012/11/thacThumthum_38879.jpg', N'Là một điểm đến hoang sơ và tuyệt đẹp giữa lòng thiên nhiên', N'Là một điểm đến hoang sơ và tuyệt đẹp giữa lòng thiên nhiên

- Đánh giá từ du khách: 4.6/5.0 sao.
- Địa phương: Bắc Giang (Miền Bắc).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Bắc Giang, Việt Nam', 0),
(8, 2, N'Hồ Cấm Sơn', 'https://ik.imagekit.io/tvlk/blog/2023/09/Ho-Cam-Son-2.png?tr=c-at_max?tr=c-at_max', N'Là một trong những hồ nước ngọt lớn nhất miền Bắc Việt Nam', N'Là một trong những hồ nước ngọt lớn nhất miền Bắc Việt Nam

- Đánh giá từ du khách: 4.3/5.0 sao.
- Địa phương: Bắc Giang (Miền Bắc).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Bắc Giang, Việt Nam', 0),
(8, 2, N'Đền Trung', 'https://static.vinwonders.com/production/den-trung-ba-vi-6.jpg', N'Đây là một trong ba ngôi đền chính thờ các vua Hùng và gắn liền với truyền thuyết dựng nước của dân tộc Việt Nam', N'Đây là một trong ba ngôi đền chính thờ các vua Hùng và gắn liền với truyền thuyết dựng nước của dân tộc Việt Nam

- Đánh giá từ du khách: 4.2/5.0 sao.
- Địa phương: Bắc Giang (Miền Bắc).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Bắc Giang, Việt Nam', 0),
(8, 2, N'Hồ Khuôn Thần', 'https://media.mybacgiang.vn/resources/portal//Images/BGG/annn.bgg/%C4%90%E1%BB%8Ba%20%C4%91i%E1%BB%83m/H%E1%BB%93%20Khu%C3%B4n%20Th%E1%BA%A7n/136958118051a2267c8942b_636828172277177207.jpg', N'Là một điểm đến lý tưởng với vẻ đẹp thiên nhiên thơ mộng và không khí trong lành', N'Là một điểm đến lý tưởng với vẻ đẹp thiên nhiên thơ mộng và không khí trong lành

- Đánh giá từ du khách: 4.8/5.0 sao.
- Địa phương: Bắc Giang (Miền Bắc).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Bắc Giang, Việt Nam', 0),
(9, 3, N'Hồ Ba Bể', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQrQ6YAFJJdX2oBI1bRf6xLlQoBezJNbvWUyw&s', N'Hồ Ba Bể là hồ nước ngọt lớn nhất Việt Nam', N'Hồ Ba Bể là hồ nước ngọt lớn nhất Việt Nam

- Đánh giá từ du khách: 4.7/5.0 sao.
- Địa phương: Bắc Kạn (Miền Bắc).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Bắc Kạn, Việt Nam', 1),
(9, 2, N'Động Puông', 'https://backan.gov.vn/SiteCollectionDocuments/Dong-Puong--3B7-34c8aefd0a9f.jpg', N'Là một hang động đẹp với những thạch nhũ kỳ vĩ', N'Là một hang động đẹp với những thạch nhũ kỳ vĩ

- Đánh giá từ du khách: 4.9/5.0 sao.
- Địa phương: Bắc Kạn (Miền Bắc).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Bắc Kạn, Việt Nam', 0),
(9, 3, N'Thác Đầu Đẳng', 'https://ik.imagekit.io/tvlk/blog/2022/10/thac-dau-dang-1.jpg?tr=dpr-2,w-675', N'Đây là địa điểm du lịch sinh thái lý tưởng.', N'Đây là địa điểm du lịch sinh thái lý tưởng.

- Đánh giá từ du khách: 4.3/5.0 sao.
- Địa phương: Bắc Kạn (Miền Bắc).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Bắc Kạn, Việt Nam', 0),
(9, 2, N'Bản Pác Ngòi', 'https://ik.imagekit.io/tvlk/blog/2023/11/ban-pac-ngoi-2.jpg?tr=dpr-2,w-675', N'Đây là một bản làng của người Tày, nổi bật với nét văn hóa truyền thống', N'Đây là một bản làng của người Tày, nổi bật với nét văn hóa truyền thống

- Đánh giá từ du khách: 4.6/5.0 sao.
- Địa phương: Bắc Kạn (Miền Bắc).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Bắc Kạn, Việt Nam', 0),
(9, 2, N'Động Nàng Tiên', 'https://ik.imagekit.io/tvlk/blog/2023/11/dong-nang-tien-4.png?tr=dpr-2,w-675', N'Đây là một hang động kỳ vĩ với thạch nhũ hình dạng đa dạng, gắn liền với truyền thuyết về nàng tiên xinh đẹp.', N'Đây là một hang động kỳ vĩ với thạch nhũ hình dạng đa dạng, gắn liền với truyền thuyết về nàng tiên xinh đẹp.

- Đánh giá từ du khách: 4.2/5.0 sao.
- Địa phương: Bắc Kạn (Miền Bắc).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Bắc Kạn, Việt Nam', 0),
(7, 2, N'Chùa Quan Đế', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR3TOKOlNtvhExvWc2nlN8dZ6yeyH9KKd1kPw&s', N'Là một ngôi chùa cổ kính, thờ Quan Công – một vị tướng nổi tiếng trong lịch sử Trung Quốc', N'Là một ngôi chùa cổ kính, thờ Quan Công – một vị tướng nổi tiếng trong lịch sử Trung Quốc

- Đánh giá từ du khách: 4.4/5.0 sao.
- Địa phương: Bạc Liêu (Miền Nam).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Bạc Liêu, Việt Nam', 0),
(7, 2, N'Biển Bạc Liêu', 'https://mia.vn/media/uploads/blog-du-lich/bien-bac-lieu-dep-1699487868.jpg', N'Biển Bạc Liêu có bờ biển dài, là một điểm đến du lịch nghỉ dưỡng tuyệt vời tại miền Tây Nam Bộ', N'Biển Bạc Liêu có bờ biển dài, là một điểm đến du lịch nghỉ dưỡng tuyệt vời tại miền Tây Nam Bộ

- Đánh giá từ du khách: 3.3/5.0 sao.
- Địa phương: Bạc Liêu (Miền Nam).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Bạc Liêu, Việt Nam', 0),
(7, 3, N'Cây Xoài Cổ Thụ', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRdKmG6YklkV9Ez1d2Dl2jpE5oJ02SO6vT6gw&s', N'Đây là cây xoài lớn tuổi, được xem là biểu tượng của sự trường thọ và thịnh vượng.', N'Đây là cây xoài lớn tuổi, được xem là biểu tượng của sự trường thọ và thịnh vượng.

- Đánh giá từ du khách: 4.4/5.0 sao.
- Địa phương: Bạc Liêu (Miền Nam).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Bạc Liêu, Việt Nam', 0),
(7, 2, N'Nhà Công tử Bạc Liêu', 'https://ik.imagekit.io/tvlk/blog/2023/03/nha-cong-tu-bac-lieu-1.jpg?tr=dpr-2,w-675', N'Ngôi nhà này từng là nơi sinh sống của công tử Bạc Liêu, một nhân vật nổi tiếng trong lịch sử.', N'Ngôi nhà này từng là nơi sinh sống của công tử Bạc Liêu, một nhân vật nổi tiếng trong lịch sử.

- Đánh giá từ du khách: 4.3/5.0 sao.
- Địa phương: Bạc Liêu (Miền Nam).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Bạc Liêu, Việt Nam', 0),
(7, 2, N'Đồng Hồ Thái Dương', 'https://filedltpbl.baclieu.gov.vn//Upload/NewsImage/R637964323666900687.png', N'Đồng Hồ Thái Dương là một công trình kiến trúc đặc biệt tại Hà Nội, mang ý nghĩa biểu tượng về thời gian và vũ trụ.', N'Đồng Hồ Thái Dương là một công trình kiến trúc đặc biệt tại Hà Nội, mang ý nghĩa biểu tượng về thời gian và vũ trụ.

- Đánh giá từ du khách: 4.8/5.0 sao.
- Địa phương: Bạc Liêu (Miền Nam).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Bạc Liêu, Việt Nam', 0),
(10, 2, N'Chùa Phật Tích', 'https://owa.bestprice.vn/images/destinations/uploads/chua-phat-tich-600fc98393ec1.jpg', N'Đây là một trong những ngôi chùa cổ, gắn liền với lịch sử Phật giáo Việt Nam.', N'Đây là một trong những ngôi chùa cổ, gắn liền với lịch sử Phật giáo Việt Nam.

- Đánh giá từ du khách: 4.3/5.0 sao.
- Địa phương: Bắc Ninh (Miền Bắc).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Bắc Ninh, Việt Nam', 0),
(10, 2, N'Chùa Bút Tháp', 'https://bacninh.gov.vn/documents/135051/27556595/Butthap1.jpg/715b96c9-a9ab-43b6-ae18-8f7424283cf0?t=1599724975786', N'Chùa Bút Tháp nằm ở Bắc Ninh, là một ngôi chùa nổi tiếng với kiến trúc độc đáo và tượng Phật Bà Quan Âm.', N'Chùa Bút Tháp nằm ở Bắc Ninh, là một ngôi chùa nổi tiếng với kiến trúc độc đáo và tượng Phật Bà Quan Âm.

- Đánh giá từ du khách: 4.6/5.0 sao.
- Địa phương: Bắc Ninh (Miền Bắc).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Bắc Ninh, Việt Nam', 0),
(10, 4, N'Làng tranh Đông Hồ', 'https://gaohouse.vn/wp-content/uploads/2024/07/lang-tranh-dong-ho.jpg', N'Làng tranh Đông Hồ ở Bắc Ninh là nơi sản xuất tranh dân gian nổi tiếng, với những bức tranh phản ánh đời sống nông thôn Việt Nam.', N'Làng tranh Đông Hồ ở Bắc Ninh là nơi sản xuất tranh dân gian nổi tiếng, với những bức tranh phản ánh đời sống nông thôn Việt Nam.

- Đánh giá từ du khách: 4.9/5.0 sao.
- Địa phương: Bắc Ninh (Miền Bắc).', N'Mở cửa tự do cả ngày', N'Miễn phí tham quan', N'Tỉnh/Thành phố Bắc Ninh, Việt Nam', 0),
(10, 2, N'Đền bà Chúa Kho', 'https://denbachuakho.com.vn/wp-content/uploads/2021/09/den-ba-chua-kho-tho-ai.jpg', N'Đền Bà Chúa Kho ở Bắc Ninh là nơi thờ bà Chúa Kho, một trong những vị thần được thờ cúng linh thiêng nhất ở Việt Nam', N'Đền Bà Chúa Kho ở Bắc Ninh là nơi thờ bà Chúa Kho, một trong những vị thần được thờ cúng linh thiêng nhất ở Việt Nam

- Đánh giá từ du khách: 4.1/5.0 sao.
- Địa phương: Bắc Ninh (Miền Bắc).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Bắc Ninh, Việt Nam', 0),
(10, 4, N'Chợ Ninh Hiệp', 'https://davitrans.com/images/2020/10/27/cho-ninh-hiep-hn.jpg', N'Chợ Ninh Hiệp là một trong những khu chợ nổi tiếng nhất miền Bắc, chuyên buôn bán các mặt hàng vải vóc, quần áo.', N'Chợ Ninh Hiệp là một trong những khu chợ nổi tiếng nhất miền Bắc, chuyên buôn bán các mặt hàng vải vóc, quần áo.

- Đánh giá từ du khách: 4.4/5.0 sao.
- Địa phương: Bắc Ninh (Miền Bắc).', N'Mở cửa tự do cả ngày', N'Miễn phí tham quan', N'Tỉnh/Thành phố Bắc Ninh, Việt Nam', 0),
(11, 3, N'khu du lịch Cồn Phụng', 'https://gaohouse.vn/wp-content/uploads/2023/07/khu_du_lich_con_phung_de3cc60e04844e7da58abea32a4ddecd_grande.jpg', N'Cồn Phụng nằm ở Bến Tre, nổi bật với phong cảnh sông nước miệt vườn, vườn dừa và các hoạt động du lịch sinh thái.', N'Cồn Phụng nằm ở Bến Tre, nổi bật với phong cảnh sông nước miệt vườn, vườn dừa và các hoạt động du lịch sinh thái.

- Đánh giá từ du khách: 4.9/5.0 sao.
- Địa phương: Bến Tre (Miền Nam).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Bến Tre, Việt Nam', 1),
(11, 2, N'Khu lăng mộ cụ Nguyễn Đình Chiểu', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQRzKE0ChEgtsYxNyAIp89N1Cd1UxZjo_2-7w&s', N'Khu lăng mộ Nguyễn Đình Chiểu ở Bến Tre là nơi yên nghỉ của nhà thơ, nhà văn nổi tiếng.', N'Khu lăng mộ Nguyễn Đình Chiểu ở Bến Tre là nơi yên nghỉ của nhà thơ, nhà văn nổi tiếng.

- Đánh giá từ du khách: 4.3/5.0 sao.
- Địa phương: Bến Tre (Miền Nam).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Bến Tre, Việt Nam', 0),
(11, 2, N'Chùa Tuyên Linh', 'https://baocantho.com.vn/image/fckeditor/upload/2024/20240526/images/Anh%201%20(40).webp', N'Chùa Tuyên Linh ở Quảng Ninh là một ngôi chùa nổi tiếng với cảnh quan yên bình và kiến trúc đặc sắc.', N'Chùa Tuyên Linh ở Quảng Ninh là một ngôi chùa nổi tiếng với cảnh quan yên bình và kiến trúc đặc sắc.

- Đánh giá từ du khách: 4.6/5.0 sao.
- Địa phương: Bến Tre (Miền Nam).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Bến Tre, Việt Nam', 0),
(11, 2, N'Nhà thờ La Mã', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRYWPE1YGk-lQofS0oFZKX9ycbGzCixlhMD7w&s', N'Nhà thờ La Mã ở Hà Nội là một công trình kiến trúc phương Tây, nổi bật với phong cách gothic đặc trưng.', N'Nhà thờ La Mã ở Hà Nội là một công trình kiến trúc phương Tây, nổi bật với phong cách gothic đặc trưng.

- Đánh giá từ du khách: 4.7/5.0 sao.
- Địa phương: Bến Tre (Miền Nam).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Bến Tre, Việt Nam', 0),
(11, 3, N'Khu du lịch sinh thái vườn Ba Ngói', 'https://mia.vn/media/uploads/blog-du-lich/khu-du-lich-vuon-ba-ngoi-voi-khong-gian-song-nuoc-huu-tinh-3-1667357530.jpg', N'Là khu du lịch sinh thái nổi bật ở Bến Tre, thu hút du khách với không gian xanh mát, thiên nhiên hoang sơ và các hoạt động vui chơi giải trí hấp dẫn.', N'Là khu du lịch sinh thái nổi bật ở Bến Tre, thu hút du khách với không gian xanh mát, thiên nhiên hoang sơ và các hoạt động vui chơi giải trí hấp dẫn.

- Đánh giá từ du khách: 4.3/5.0 sao.
- Địa phương: Bến Tre (Miền Nam).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Bến Tre, Việt Nam', 0),
(6, 2, N'Bãi tắm Quy Nhơn', 'https://quynhontourist.com/wp-content/uploads/2019/01/kinh-nghiem-du-lich-quy-nhon-1-ngay-quy-nhon-tourist.jpg', N'Bãi tắm Quy Nhơn là một trong những bãi biển đẹp của miền Trung, nổi tiếng với cát trắng mịn và nước biển trong xanh.', N'Bãi tắm Quy Nhơn là một trong những bãi biển đẹp của miền Trung, nổi tiếng với cát trắng mịn và nước biển trong xanh.

- Đánh giá từ du khách: 4.1/5.0 sao.
- Địa phương: Bình Định (Miền Trung).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Bình Định, Việt Nam', 0),
(6, 1, N'Biển Kỳ Co', 'https://cdnphoto.dantri.com.vn/75MTzLTi_7Ys_reS6Va31bGWBk4=/zoom/1200_630/2018/7/1/anh-1-1530460120717428571836.jpg', N'Biển Kỳ Co thuộc Quy Nhơn, nổi tiếng với bãi biển hoang sơ, nước trong xanh và các rạn san hô đẹp mắt', N'Biển Kỳ Co thuộc Quy Nhơn, nổi tiếng với bãi biển hoang sơ, nước trong xanh và các rạn san hô đẹp mắt

- Đánh giá từ du khách: 4.4/5.0 sao.
- Địa phương: Bình Định (Miền Trung).', N'Mở cửa tự do cả ngày', N'Miễn phí tham quan', N'Tỉnh/Thành phố Bình Định, Việt Nam', 0),
(6, 2, N'Cù Lao Xanh', 'https://ik.imagekit.io/tvlk/blog/2022/09/cu-lao-xanh-1.jpg?tr=dpr-2,w-675', N'Cù Lao Xanh là một hòn đảo đẹp và hoang sơ tại Bình Định, với làn nước trong xanh và thiên nhiên chưa bị khai thác nhiều.', N'Cù Lao Xanh là một hòn đảo đẹp và hoang sơ tại Bình Định, với làn nước trong xanh và thiên nhiên chưa bị khai thác nhiều.

- Đánh giá từ du khách: 4.3/5.0 sao.
- Địa phương: Bình Định (Miền Trung).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Bình Định, Việt Nam', 0),
(6, 2, N'Đầm Thị Nại', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTUVFCT7Ph_xMd2qiDsSVKhK13rCp9sJ6YrNA&s', N'Đầm Thị Nại ở Bình Định là một trong những đầm lớn của miền Trung, nổi bật với khung cảnh thiên nhiên tĩnh lặng', N'Đầm Thị Nại ở Bình Định là một trong những đầm lớn của miền Trung, nổi bật với khung cảnh thiên nhiên tĩnh lặng

- Đánh giá từ du khách: 4.4/5.0 sao.
- Địa phương: Bình Định (Miền Trung).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Bình Định, Việt Nam', 0),
(6, 2, N'Hòn Khô', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTjXjzOeHXgs6ds_2TKhzmOJm-OJL7Ns6dAGw&s', N'Hòn Khô là một hòn đảo nhỏ nằm gần Quy Nhơn, nổi tiếng với các bãi biển đẹp và làn nước trong vắt, thu hút du khách đến tham quan và tắm biển.', N'Hòn Khô là một hòn đảo nhỏ nằm gần Quy Nhơn, nổi tiếng với các bãi biển đẹp và làn nước trong vắt, thu hút du khách đến tham quan và tắm biển.

- Đánh giá từ du khách: 4.4/5.0 sao.
- Địa phương: Bình Định (Miền Trung).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Bình Định, Việt Nam', 0),
(3, 2, N'Chùa Tây Tạng', 'https://bizweb.dktcdn.net/100/405/413/articles/ngoi-chua-tay-tang-thu-dau-mot-binh-duong.jpg?v=1695654021547', N'Chùa Tây Tạng là một ngôi chùa nổi tiếng ở Bình Dương, thu hút du khách bởi kiến trúc độc đáo và không gian thanh tịnh.', N'Chùa Tây Tạng là một ngôi chùa nổi tiếng ở Bình Dương, thu hút du khách bởi kiến trúc độc đáo và không gian thanh tịnh.

- Đánh giá từ du khách: 4.7/5.0 sao.
- Địa phương: Bình Dương (Miền Nam).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Bình Dương, Việt Nam', 1),
(3, 5, N'Khu du lịch Đại Nam', 'https://trainghiem.vn/blog/wp-content/uploads/2022/02/1-khu-vui-choi-giai-tri-dai-nam.jpg', N'Khu du lịch Đại Nam là một khu phức hợp bao gồm công viên, khu vui chơi, và các điểm tham quan khác, nổi bật tại Bình Dương, thu hút nhiều du khách đến tham quan và giải trí.', N'Khu du lịch Đại Nam là một khu phức hợp bao gồm công viên, khu vui chơi, và các điểm tham quan khác, nổi bật tại Bình Dương, thu hút nhiều du khách đến tham quan và giải trí.

- Đánh giá từ du khách: 4.5/5.0 sao.
- Địa phương: Bình Dương (Miền Nam).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Bình Dương, Việt Nam', 0),
(3, 3, N'Hồ Dầu Tiếng', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSQmlxvXKkBmtWajxFSubOP0Oc-8CbygwNiaA&s', N'Hồ Dầu Tiếng là hồ nhân tạo lớn nhất tại Bình Dương, nổi tiếng với cảnh quan thiên nhiên hoang sơ và là nơi lý tưởng cho các hoạt động câu cá, du thuyền.', N'Hồ Dầu Tiếng là hồ nhân tạo lớn nhất tại Bình Dương, nổi tiếng với cảnh quan thiên nhiên hoang sơ và là nơi lý tưởng cho các hoạt động câu cá, du thuyền.

- Đánh giá từ du khách: 4.4/5.0 sao.
- Địa phương: Bình Dương (Miền Nam).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Bình Dương, Việt Nam', 0),
(3, 2, N'Công viên Thành Phố mới Bình Dương', 'https://mia.vn/media/uploads/blog-du-lich/kham-pha-cong-vien-thanh-pho-moi-binh-duong-voi-nhung-trai-nghiem-sieu-thu-vi-1-1654574759.jpg', N'Công viên Thành Phố mới Bình Dương là một không gian xanh, là nơi lý tưởng cho các hoạt động thể thao, dạo bộ và thư giãn.', N'Công viên Thành Phố mới Bình Dương là một không gian xanh, là nơi lý tưởng cho các hoạt động thể thao, dạo bộ và thư giãn.

- Đánh giá từ du khách: 4.6/5.0 sao.
- Địa phương: Bình Dương (Miền Nam).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Bình Dương, Việt Nam', 0),
(3, 2, N'Chùa Châu Thới', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRyIMViYEfkSXvBSYsuWWsypX6RMCzISdUN2Q&s', N'Chùa Châu Thới là một ngôi chùa nổi tiếng ở Bình Dương, mang đậm nét văn hóa Phật giáo và có khung cảnh thanh tịnh, phù hợp cho các hoạt động tham quan tâm linh.', N'Chùa Châu Thới là một ngôi chùa nổi tiếng ở Bình Dương, mang đậm nét văn hóa Phật giáo và có khung cảnh thanh tịnh, phù hợp cho các hoạt động tham quan tâm linh.

- Đánh giá từ du khách: 4.6/5.0 sao.
- Địa phương: Bình Dương (Miền Nam).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Bình Dương, Việt Nam', 0),
(4, 3, N'Núi Bà Rá', 'https://media.baobinhphuoc.com.vn/upload/news/3_2021/b5_12320005032021.jpg', N'Ngọn núi cao nhất Bình Phước, có cáp treo dẫn lên đỉnh', N'Ngọn núi cao nhất Bình Phước, có cáp treo dẫn lên đỉnh

- Đánh giá từ du khách: 4.2/5.0 sao.
- Địa phương: Bình Phước (Miền Nam).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Bình Phước, Việt Nam', 0),
(4, 2, N'Trảng cỏ Bù Lạch', 'https://www.sgtiepthi.vn/wp-content/uploads/2023/06/trang-co-bu-lach-132113.jpg', N'Một cánh đồng cỏ rộng lớn, xanh mướt, được bao quanh bởi những khu rừng nguyên sinh và hồ nước', N'Một cánh đồng cỏ rộng lớn, xanh mướt, được bao quanh bởi những khu rừng nguyên sinh và hồ nước

- Đánh giá từ du khách: 4.4/5.0 sao.
- Địa phương: Bình Phước (Miền Nam).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Bình Phước, Việt Nam', 0),
(4, 2, N'Khu di tích Tà Thiết', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcStyK1QxPdJT9j3sA8TKlv7bOSSKOkSNfsXXw&s', N'Nơi lưu giữ nhiều dấu ấn lịch sử của chiến tranh Việt Nam, với các di tích như hầm chỉ huy và kho quân khí', N'Nơi lưu giữ nhiều dấu ấn lịch sử của chiến tranh Việt Nam, với các di tích như hầm chỉ huy và kho quân khí

- Đánh giá từ du khách: 4.3/5.0 sao.
- Địa phương: Bình Phước (Miền Nam).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Bình Phước, Việt Nam', 0),
(4, 3, N'Hồ Thác Mơ', 'https://mia.vn/media/uploads/blog-du-lich/ho-thuy-dien-thac-mo-diem-du-lich-tu-tuc-cho-nhung-kham-pha-tuyet-voi-1656424836.jpg', N'Hồ nhân tạo lớn với cảnh quan thiên nhiên đẹp mắt', N'Hồ nhân tạo lớn với cảnh quan thiên nhiên đẹp mắt

- Đánh giá từ du khách: 4.3/5.0 sao.
- Địa phương: Bình Phước (Miền Nam).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Bình Phước, Việt Nam', 0),
(4, 4, N'Làng nghề điều Bình Phước', 'https://danviet.mediacdn.vn/zoom/600_315/296231569849192448/2022/4/20/vuon-dieu-2-16504549834621494202370-137-67-625-1000-crop-1650455485523479128526.jpg', N'Bình Phước nổi tiếng là thủ phủ của điều, nơi du khách có thể tham quan các làng nghề chế biến hạt điều truyền thống và tìm hiểu quy trình sản xuất.', N'Bình Phước nổi tiếng là thủ phủ của điều, nơi du khách có thể tham quan các làng nghề chế biến hạt điều truyền thống và tìm hiểu quy trình sản xuất.

- Đánh giá từ du khách: 4.6/5.0 sao.
- Địa phương: Bình Phước (Miền Nam).', N'Mở cửa tự do cả ngày', N'Miễn phí tham quan', N'Tỉnh/Thành phố Bình Phước, Việt Nam', 0),
(5, 2, N'Tháp Chàm Poshanư', NULL, N'Công trình kiến trúc cổ của người Chăm, mang giá trị lịch sử và văn hóa đặc sắc', N'Công trình kiến trúc cổ của người Chăm, mang giá trị lịch sử và văn hóa đặc sắc

- Đánh giá từ du khách: 4.4/5.0 sao.
- Địa phương: Bình Thuận (Miền Trung).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Bình Thuận, Việt Nam', 0),
(5, 2, N'Hải đăng Kê Gà', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRxa7SzvqYuT8ZjhCcm7N3DyjfMyTL3BdJUuw&s', N'Một trong những ngọn hải đăng lâu đời nhất Việt Nam, nằm trên một hòn đảo nhỏ giữa biển', N'Một trong những ngọn hải đăng lâu đời nhất Việt Nam, nằm trên một hòn đảo nhỏ giữa biển

- Đánh giá từ du khách: 4.3/5.0 sao.
- Địa phương: Bình Thuận (Miền Trung).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Bình Thuận, Việt Nam', 0),
(5, 3, N'Bàu Trắng', 'https://ik.imagekit.io/tvlk/blog/2023/02/khu-du-lich-bao-trang-2.jpg?tr=dpr-2,w-675', N'Hồ nước ngọt lớn giữa vùng cát trắng, còn gọi là "tiểu sa mạc Sahara" của Việt Nam.', N'Hồ nước ngọt lớn giữa vùng cát trắng, còn gọi là "tiểu sa mạc Sahara" của Việt Nam.

- Đánh giá từ du khách: 4.7/5.0 sao.
- Địa phương: Bình Thuận (Miền Trung).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Bình Thuận, Việt Nam', 0),
(5, 1, N'Làng Chài Mũi Né', 'https://mia.vn/media/uploads/blog-du-lich/ghe-tham-lang-chai-mui-ne-binh-yen-va-day-tho-mong-1657634723.jpg', N'Khu vực làng chài truyền thống ven biển, nơi bạn có thể ngắm cảnh thuyền ghe tấp nập và trải nghiệm mua hải sản tươi sống trực tiếp từ ngư dân.', N'Khu vực làng chài truyền thống ven biển, nơi bạn có thể ngắm cảnh thuyền ghe tấp nập và trải nghiệm mua hải sản tươi sống trực tiếp từ ngư dân.

- Đánh giá từ du khách: 4.9/5.0 sao.
- Địa phương: Bình Thuận (Miền Trung).', N'Mở cửa tự do cả ngày', N'Miễn phí tham quan', N'Tỉnh/Thành phố Bình Thuận, Việt Nam', 0),
(5, 1, N'Hòn Rơm', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSGLlkBsaPyFKARJzCxv_mll17BY3bsJcyS4w&s', N'Bãi biển nổi tiếng với làn nước trong xanh, bờ cát dài mịn và không khí yên bình', N'Bãi biển nổi tiếng với làn nước trong xanh, bờ cát dài mịn và không khí yên bình

- Đánh giá từ du khách: 4.5/5.0 sao.
- Địa phương: Bình Thuận (Miền Trung).', N'Mở cửa tự do cả ngày', N'Miễn phí tham quan', N'Tỉnh/Thành phố Bình Thuận, Việt Nam', 0),
(13, 3, N'Mũi Cà Mau', 'https://diemdenantoan.sgtiepthi.vn/wp-content/uploads/2023/08/muicamau-9.jpg', N'Điểm cực Nam của Việt Nam, nơi có biểu tượng cột mốc quốc gia và hệ sinh thái rừng ngập mặn độc đáo', N'Điểm cực Nam của Việt Nam, nơi có biểu tượng cột mốc quốc gia và hệ sinh thái rừng ngập mặn độc đáo

- Đánh giá từ du khách: 4.1/5.0 sao.
- Địa phương: Cà Mau (Miền Nam).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Cà Mau, Việt Nam', 0),
(13, 3, N'Vườn Quốc Gia U Minh Hạ', 'https://hanoitourist.com.vn/uploaded/images/2020/02/kin-nghiem-du-lich-u-minh-ha-3.jpg', N'Khu rừng tràm ngập nước nổi tiếng với hệ sinh thái đa dạng. Đây là nơi sinh sống của nhiều loài động, thực vật quý hiếm', N'Khu rừng tràm ngập nước nổi tiếng với hệ sinh thái đa dạng. Đây là nơi sinh sống của nhiều loài động, thực vật quý hiếm

- Đánh giá từ du khách: 4.9/5.0 sao.
- Địa phương: Cà Mau (Miền Nam).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Cà Mau, Việt Nam', 0),
(13, 1, N'Hòn Đá Bạc', 'https://luhanhvietnam.com.vn/du-lich/vnt_upload/news/07_2020/noi-day-duoc-menh-danh-la-bien-ho-giua-dong-bang.jpg', N'Cụm đảo nằm sát bờ biển, nổi bật với những phiến đá xếp chồng tự nhiên và hệ sinh thái biển phong phú', N'Cụm đảo nằm sát bờ biển, nổi bật với những phiến đá xếp chồng tự nhiên và hệ sinh thái biển phong phú

- Đánh giá từ du khách: 4.3/5.0 sao.
- Địa phương: Cà Mau (Miền Nam).', N'Mở cửa tự do cả ngày', N'Miễn phí tham quan', N'Tỉnh/Thành phố Cà Mau, Việt Nam', 0),
(13, 1, N'Đầm Thị Tường', 'https://dulichtravinh.com.vn/wp-content/uploads/2021/01/605a0a3db40c76522f1d.jpg', N'Được mệnh danh là “biển hồ giữa đồng bằng”, đây là đầm nước tự nhiên lớn nhất miền Tây', N'Được mệnh danh là “biển hồ giữa đồng bằng”, đây là đầm nước tự nhiên lớn nhất miền Tây

- Đánh giá từ du khách: 4.7/5.0 sao.
- Địa phương: Cà Mau (Miền Nam).', N'Mở cửa tự do cả ngày', N'Miễn phí tham quan', N'Tỉnh/Thành phố Cà Mau, Việt Nam', 0),
(13, 2, N'Đền Thờ Bác Hồ', 'https://bizweb.dktcdn.net/100/366/377/files/hinh-anh-cho-noi-cai-rang.jpg?v=1681008363485', N'Địa điểm tâm linh quan trọng, nơi người dân Cà Mau bày tỏ lòng thành kính với Chủ tịch Hồ Chí Minh', N'Địa điểm tâm linh quan trọng, nơi người dân Cà Mau bày tỏ lòng thành kính với Chủ tịch Hồ Chí Minh

- Đánh giá từ du khách: 4.8/5.0 sao.
- Địa phương: Cà Mau (Miền Nam).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Cà Mau, Việt Nam', 0);
GO
INSERT INTO TouristSpots (location_id, category_id, spot_name, thumbnail_url, short_summary, detailed_article, opening_hours, ticket_price_info, address_detail, is_featured) VALUES
(14, 4, N'Chợ Nổi Cái Răng', 'https://vemekong.com/wp-content/uploads/2021/04/can-tho-bridge-vietnam-7a-1024x576.jpg', N'Chợ nổi lớn và nổi tiếng nhất ở miền Tây Nam Bộ, nơi buôn bán nhộn nhịp trên sông. Du khách có thể trải nghiệm văn hóa sông nước, mua sắm đặc sản và thưởng thức ẩm thực trên thuyền.', N'Chợ nổi lớn và nổi tiếng nhất ở miền Tây Nam Bộ, nơi buôn bán nhộn nhịp trên sông. Du khách có thể trải nghiệm văn hóa sông nước, mua sắm đặc sản và thưởng thức ẩm thực trên thuyền.

- Đánh giá từ du khách: 4.2/5.0 sao.
- Địa phương: Cần Thơ (Miền Nam).', N'Mở cửa tự do cả ngày', N'Miễn phí tham quan', N'Tỉnh/Thành phố Cần Thơ, Việt Nam', 0),
(14, 3, N'Cầu Cần Thơ', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSxyvBpY5_eaRCVeve7UNtEdal3b-tXmfIj6g&s', N'Cây cầu dây văng lớn nhất Đông Nam Á, nối liền Cần Thơ và Vĩnh Long. Đây là điểm check-in nổi tiếng và mang tính biểu tượng của vùng đất Tây Nam Bộ.', N'Cây cầu dây văng lớn nhất Đông Nam Á, nối liền Cần Thơ và Vĩnh Long. Đây là điểm check-in nổi tiếng và mang tính biểu tượng của vùng đất Tây Nam Bộ.

- Đánh giá từ du khách: 4.3/5.0 sao.
- Địa phương: Cần Thơ (Miền Nam).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Cần Thơ, Việt Nam', 0),
(14, 3, N'Làng Du Lịch Sinh Thái Ông Đề', 'https://thamhiemmekong.com/wp-content/uploads/2019/05/Ch%C3%B9a_%C3%94ng_C%E1%BA%A7n_Th%C6%A1.jpg', N'Điểm đến hấp dẫn với cảnh quan xanh mát, các trò chơi dân gian, chèo thuyền, và thưởng thức các món ăn đặc sản miền Tây.', N'Điểm đến hấp dẫn với cảnh quan xanh mát, các trò chơi dân gian, chèo thuyền, và thưởng thức các món ăn đặc sản miền Tây.

- Đánh giá từ du khách: 3.9/5.0 sao.
- Địa phương: Cần Thơ (Miền Nam).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Cần Thơ, Việt Nam', 0),
(14, 2, N'Chùa Ông', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS-X0nitGgMoDdl872gvoX7O36J24UYtatnQw&s', N'Ngôi chùa cổ mang kiến trúc Trung Hoa, nổi tiếng linh thiêng và là nơi thờ Quan Công. Đây là địa điểm tham quan văn hóa độc đáo và check-in đẹp.', N'Ngôi chùa cổ mang kiến trúc Trung Hoa, nổi tiếng linh thiêng và là nơi thờ Quan Công. Đây là địa điểm tham quan văn hóa độc đáo và check-in đẹp.

- Đánh giá từ du khách: 4.6/5.0 sao.
- Địa phương: Cần Thơ (Miền Nam).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Cần Thơ, Việt Nam', 0),
(14, 3, N'Cồn Sơn', 'https://dulichviet.com.vn/images/bandidau/review-tron-bo-kinh-nghiem-du-lich-con-son-can-tho-cuc-chi-tiet.jpg', N'Khu sinh thái sông nước nổi tiếng, nơi du khách có thể tham quan làng cá bè, học làm bánh dân gian và trải nghiệm lối sống miệt vườn.', N'Khu sinh thái sông nước nổi tiếng, nơi du khách có thể tham quan làng cá bè, học làm bánh dân gian và trải nghiệm lối sống miệt vườn.

- Đánh giá từ du khách: 4.3/5.0 sao.
- Địa phương: Cần Thơ (Miền Nam).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Cần Thơ, Việt Nam', 0),
(12, 2, N'Thác Bản Giốc', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR8q5L6WXqDFFhtORzBnJg_oAuNoZL_HOk12A&s', N'Một trong những thác nước đẹp nhất và lớn nhất Đông Nam Á, nằm trên biên giới Việt Nam - Trung Quốc. Thác được chia thành nhiều tầng với dòng nước trong xanh, tạo nên khung cảnh hùng vĩ.', N'Một trong những thác nước đẹp nhất và lớn nhất Đông Nam Á, nằm trên biên giới Việt Nam - Trung Quốc. Thác được chia thành nhiều tầng với dòng nước trong xanh, tạo nên khung cảnh hùng vĩ.

- Đánh giá từ du khách: 4.6/5.0 sao.
- Địa phương: Cao Bằng (Miền Bắc).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Cao Bằng, Việt Nam', 0),
(12, 3, N'Động Ngườm Ngao', 'https://www.kynghidongduong.vn/userfiles/images/tour-trong-nuoc/ba-be-ban-gioc/dong-nguom-ngao-du-lich-thac-ban-gioc-kynghidongduong-003.jpg', N'Hang động dài hơn 2.1km, nổi bật với hệ thống thạch nhũ độc đáo và cảnh quan kỳ ảo. Động nằm gần thác Bản Giốc, là điểm đến lý tưởng để khám phá.', N'Hang động dài hơn 2.1km, nổi bật với hệ thống thạch nhũ độc đáo và cảnh quan kỳ ảo. Động nằm gần thác Bản Giốc, là điểm đến lý tưởng để khám phá.

- Đánh giá từ du khách: 4.6/5.0 sao.
- Địa phương: Cao Bằng (Miền Bắc).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Cao Bằng, Việt Nam', 0),
(12, 2, N'Núi Mắt Thần', 'https://cdn.tuoitre.vn/zoom/700_700/2020/2/7/thu4-read-only-15810754865291338931220-crop-1581075584794374189472.jpg', N'Ngọn núi độc đáo với một lỗ lớn ở giữa, được gọi là "Mắt Thần." Đây là điểm check-in nổi tiếng với cảnh quan núi non tuyệt đẹp.', N'Ngọn núi độc đáo với một lỗ lớn ở giữa, được gọi là "Mắt Thần." Đây là điểm check-in nổi tiếng với cảnh quan núi non tuyệt đẹp.

- Đánh giá từ du khách: 4.7/5.0 sao.
- Địa phương: Cao Bằng (Miền Bắc).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Cao Bằng, Việt Nam', 0),
(12, 2, N'Di tích rừng Trần Hưng Đạo', 'https://images.vietnamtourism.gov.vn/vn//images/2019/Thang10/Rung-THD5.jpg', N'Nơi thành lập Đội Việt Nam Tuyên Truyền Giải Phóng Quân năm 1944, khởi nguồn của Quân đội Nhân dân Việt Nam. Khu di tích có giá trị lịch sử to lớn.', N'Nơi thành lập Đội Việt Nam Tuyên Truyền Giải Phóng Quân năm 1944, khởi nguồn của Quân đội Nhân dân Việt Nam. Khu di tích có giá trị lịch sử to lớn.

- Đánh giá từ du khách: 4.4/5.0 sao.
- Địa phương: Cao Bằng (Miền Bắc).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Cao Bằng, Việt Nam', 0),
(12, 4, N'Làng rèn Phúc Sen', 'https://luhanhvietnam.com.vn/du-lich/vnt_upload/news/03_2023/lang-ren-phuc-sen-8.jpg', N'Làng nghề truyền thống nổi tiếng với sản phẩm dao kéo chất lượng cao. Du khách có thể tham quan quy trình rèn và mua sắm các sản phẩm thủ công.', N'Làng nghề truyền thống nổi tiếng với sản phẩm dao kéo chất lượng cao. Du khách có thể tham quan quy trình rèn và mua sắm các sản phẩm thủ công.

- Đánh giá từ du khách: 4.2/5.0 sao.
- Địa phương: Cao Bằng (Miền Bắc).', N'Mở cửa tự do cả ngày', N'Miễn phí tham quan', N'Tỉnh/Thành phố Cao Bằng, Việt Nam', 0),
(59, 1, N'Bà Nà Hills', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTM6kdP5kHtS7vvCKTyaUeiWlHxo7LRW9HAeg&s', N'Khu nghỉ dưỡng trên đỉnh núi với khí hậu mát mẻ, nổi tiếng với cây Cầu Vàng độc đáo, làng Pháp cổ điển và khu vui chơi trong nhà Fantasy Park.', N'Khu nghỉ dưỡng trên đỉnh núi với khí hậu mát mẻ, nổi tiếng với cây Cầu Vàng độc đáo, làng Pháp cổ điển và khu vui chơi trong nhà Fantasy Park.

- Đánh giá từ du khách: 4.6/5.0 sao.
- Địa phương: Đà Nẵng (Miền Trung).', N'Mở cửa tự do cả ngày', N'Miễn phí tham quan', N'Tỉnh/Thành phố Đà Nẵng, Việt Nam', 0),
(59, 3, N'Cầu Rồng', 'https://furamavietnam.com/wp-content/uploads/2024/11/Furama-Resort-Danang-Sightseeing-Dragon-Brigde-2-1024x576.jpg', N'Biểu tượng của thành phố Đà Nẵng, cây cầu có thiết kế hình rồng phun lửa và nước vào cuối tuần. Đây là điểm check-in và ngắm cảnh sông Hàn tuyệt đẹp.', N'Biểu tượng của thành phố Đà Nẵng, cây cầu có thiết kế hình rồng phun lửa và nước vào cuối tuần. Đây là điểm check-in và ngắm cảnh sông Hàn tuyệt đẹp.

- Đánh giá từ du khách: 4.3/5.0 sao.
- Địa phương: Đà Nẵng (Miền Trung).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Đà Nẵng, Việt Nam', 0),
(59, 2, N'Ngũ Hành Sơn', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQdTi2qoTGuFODJZyhn7dgJ6Oh5zpv8qNKciQ&s', N'Cụm núi đá vôi gồm 5 ngọn núi với hang động, chùa chiền, và khung cảnh thiên nhiên tuyệt đẹp. Nổi bật là động Huyền Không và chùa Tam Thai.', N'Cụm núi đá vôi gồm 5 ngọn núi với hang động, chùa chiền, và khung cảnh thiên nhiên tuyệt đẹp. Nổi bật là động Huyền Không và chùa Tam Thai.

- Đánh giá từ du khách: 4.7/5.0 sao.
- Địa phương: Đà Nẵng (Miền Trung).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Đà Nẵng, Việt Nam', 0),
(59, 2, N'Bãi Biển Mỹ Khê', 'https://ik.imagekit.io/tvlk/blog/2023/09/bien-my-khe-16.jpg?tr=dpr-2,w-675', N'Một trong những bãi biển đẹp nhất hành tinh, nổi tiếng với bãi cát trắng mịn, nước biển trong xanh, là nơi lý tưởng để tắm biển và các hoạt động thể thao dưới nước.', N'Một trong những bãi biển đẹp nhất hành tinh, nổi tiếng với bãi cát trắng mịn, nước biển trong xanh, là nơi lý tưởng để tắm biển và các hoạt động thể thao dưới nước.

- Đánh giá từ du khách: 4.8/5.0 sao.
- Địa phương: Đà Nẵng (Miền Trung).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Đà Nẵng, Việt Nam', 0),
(59, 3, N'Cầu Tình Yêu', 'https://flane.vn/wp-content/uploads/2024/03/kham-pha-cau-tinh-yeu-da-nang.jpg', N'Cây cầu nhỏ bên sông Hàn với thiết kế lãng mạn, nơi các cặp đôi thường treo móc khóa tình yêu. Từ đây, bạn có thể ngắm nhìn tượng Cá Chép Hóa Rồng.', N'Cây cầu nhỏ bên sông Hàn với thiết kế lãng mạn, nơi các cặp đôi thường treo móc khóa tình yêu. Từ đây, bạn có thể ngắm nhìn tượng Cá Chép Hóa Rồng.

- Đánh giá từ du khách: 4.2/5.0 sao.
- Địa phương: Đà Nẵng (Miền Trung).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Đà Nẵng, Việt Nam', 0),
(52, 2, N'Ao bà om', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRDwAYvrczPEgIMA3BxZk7FuuDVdr_85Y0Sbg&s', N'Ao Bà Om là một hồ nước tự nhiên, được bao quanh bởi hàng cây cổ thụ hàng trăm năm tuổi với rễ cây nổi lên thành những hình thù kỳ thú. Đây là một địa điểm du lịch yên bình, gắn liền với truyền thuyết và văn hóa Khmer.', N'Ao Bà Om là một hồ nước tự nhiên, được bao quanh bởi hàng cây cổ thụ hàng trăm năm tuổi với rễ cây nổi lên thành những hình thù kỳ thú. Đây là một địa điểm du lịch yên bình, gắn liền với truyền thuyết và văn hóa Khmer.

- Đánh giá từ du khách: 4.1/5.0 sao.
- Địa phương: Trà Vinh (Miền Nam).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Trà Vinh, Việt Nam', 0),
(52, 2, N'Chùa Hang', 'https://dulichnuisam.vn/wp-content/uploads/2023/01/CHUAHANG1-scaled.jpg', N'Chùa Hang nổi tiếng không chỉ vì kiến trúc độc đáo mà còn vì những tác phẩm điêu khắc gỗ tinh xảo của các nghệ nhân Khmer. Ngôi chùa này là điểm dừng chân lý tưởng cho những ai muốn khám phá nghệ thuật và văn hóa Khmer.', N'Chùa Hang nổi tiếng không chỉ vì kiến trúc độc đáo mà còn vì những tác phẩm điêu khắc gỗ tinh xảo của các nghệ nhân Khmer. Ngôi chùa này là điểm dừng chân lý tưởng cho những ai muốn khám phá nghệ thuật và văn hóa Khmer.

- Đánh giá từ du khách: 4.9/5.0 sao.
- Địa phương: Trà Vinh (Miền Nam).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Trà Vinh, Việt Nam', 0),
(52, 2, N'Bãi biển Ba Động', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSIGIWhgylUovF3TjKNq5WlTWXLBj_ZyCNKlQ&s', N'bãi biển hoang sơ với cát mịn và sóng nhẹ, Ba Động là nơi thích hợp để thư giãn và thưởng thức các món hải sản tươi ngon. Đây là một trong những bãi biển hiếm hoi ở miền Tây Nam Bộ.', N'bãi biển hoang sơ với cát mịn và sóng nhẹ, Ba Động là nơi thích hợp để thư giãn và thưởng thức các món hải sản tươi ngon. Đây là một trong những bãi biển hiếm hoi ở miền Tây Nam Bộ.

- Đánh giá từ du khách: 4.3/5.0 sao.
- Địa phương: Trà Vinh (Miền Nam).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Trà Vinh, Việt Nam', 0),
(52, 2, N'Bảo tàng Văn hóa Khmer', 'https://dulichthuduc.com.vn/vnt_upload/news/MIEN-TAY/tra-vinh/bao_tang_van_hoa_dan_toc_khmer_tra_vinh_du_lich_thu_duc_1.jpg', N'Bảo tàng trưng bày các hiện vật, tư liệu về đời sống, văn hóa, nghệ thuật và lịch sử của người Khmer Nam Bộ, giúp du khách hiểu thêm về cộng đồng dân tộc này.', N'Bảo tàng trưng bày các hiện vật, tư liệu về đời sống, văn hóa, nghệ thuật và lịch sử của người Khmer Nam Bộ, giúp du khách hiểu thêm về cộng đồng dân tộc này.

- Đánh giá từ du khách: 4.1/5.0 sao.
- Địa phương: Trà Vinh (Miền Nam).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Trà Vinh, Việt Nam', 0),
(52, 2, N'Chùa Vàm Rây', 'https://dulichtravinh.com.vn/wp-content/uploads/2021/08/3-Chua-Vam-Ray-XTDLTV-scaled.jpg', N'Là ngôi chùa Khmer lớn nhất Việt Nam, chùa Vàm Rây gây ấn tượng bởi kiến trúc vàng rực rỡ, tượng Phật nằm khổng lồ và không gian tĩnh lặng.', N'Là ngôi chùa Khmer lớn nhất Việt Nam, chùa Vàm Rây gây ấn tượng bởi kiến trúc vàng rực rỡ, tượng Phật nằm khổng lồ và không gian tĩnh lặng.

- Đánh giá từ du khách: 4.2/5.0 sao.
- Địa phương: Trà Vinh (Miền Nam).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Trà Vinh, Việt Nam', 0),
(53, 2, N'Thác Bản Ba', 'https://mia.vn/media/uploads/blog-du-lich/thac-ban-ba-04-1699834746.jpeg', N'Thác Bản Ba thuộc xã Trung Hà, huyện Chiêm Hóa, là một cụm thác với 3 tầng chính đổ xuống từ độ cao khoảng 40 m. Thác được bao quanh bởi rừng núi hoang sơ, nước trong xanh và khí hậu mát mẻ quanh năm. Đây là điểm đến lý tưởng để hòa mình vào thiên nhiên.', N'Thác Bản Ba thuộc xã Trung Hà, huyện Chiêm Hóa, là một cụm thác với 3 tầng chính đổ xuống từ độ cao khoảng 40 m. Thác được bao quanh bởi rừng núi hoang sơ, nước trong xanh và khí hậu mát mẻ quanh năm. Đây là điểm đến lý tưởng để hòa mình vào thiên nhiên.

- Đánh giá từ du khách: 4.3/5.0 sao.
- Địa phương: Tuyên Quang (Miền Bắc).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Tuyên Quang, Việt Nam', 0),
(53, 2, N'Hồ Thủy Điện Tuyên Quang', 'https://seho.vn/tintuc/wp-content/uploads/2022/04/thuy-dien-tuyen-quang1.jpg', N'Hồ Na Hang được ví như "Hạ Long trên núi", nổi bật với mặt hồ trong xanh, các đảo núi đá vôi trập trùng, và rừng nguyên sinh bao quanh. Du khách có thể khám phá các địa danh như thác Khuổi Nhi, đền Pác Tạ, và tham gia du thuyền ngắm cảnh.', N'Hồ Na Hang được ví như "Hạ Long trên núi", nổi bật với mặt hồ trong xanh, các đảo núi đá vôi trập trùng, và rừng nguyên sinh bao quanh. Du khách có thể khám phá các địa danh như thác Khuổi Nhi, đền Pác Tạ, và tham gia du thuyền ngắm cảnh.

- Đánh giá từ du khách: 4.6/5.0 sao.
- Địa phương: Tuyên Quang (Miền Bắc).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Tuyên Quang, Việt Nam', 0),
(53, 2, N'Đền Hạ - Đền Thượng - Đền Ỷ La', 'https://images.vietnamtourism.gov.vn/vn/images/2017/LHDenHa.jpg', N'Đây là ba ngôi đền linh thiêng thuộc thành phố Tuyên Quang, gắn liền với tín ngưỡng thờ Mẫu của người Việt. Các ngôi đền nổi tiếng với kiến trúc cổ kính, không gian trang nghiêm, thu hút đông đảo khách hành hương.', N'Đây là ba ngôi đền linh thiêng thuộc thành phố Tuyên Quang, gắn liền với tín ngưỡng thờ Mẫu của người Việt. Các ngôi đền nổi tiếng với kiến trúc cổ kính, không gian trang nghiêm, thu hút đông đảo khách hành hương.

- Đánh giá từ du khách: 4.3/5.0 sao.
- Địa phương: Tuyên Quang (Miền Bắc).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Tuyên Quang, Việt Nam', 0),
(53, 1, N'Suối khoáng Mỹ Lâm', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTwyfLa6v5N6x6Aok7aGaEoES0PzF30BSiv4g&s', N'Suối khoáng Mỹ Lâm nổi tiếng với nguồn nước khoáng nóng tự nhiên, có tác dụng chữa bệnh và thư giãn. Đây là khu du lịch nghỉ dưỡng hấp dẫn, kết hợp giữa trị liệu sức khỏe và cảnh sắc thiên nhiên tươi đẹp.', N'Suối khoáng Mỹ Lâm nổi tiếng với nguồn nước khoáng nóng tự nhiên, có tác dụng chữa bệnh và thư giãn. Đây là khu du lịch nghỉ dưỡng hấp dẫn, kết hợp giữa trị liệu sức khỏe và cảnh sắc thiên nhiên tươi đẹp.

- Đánh giá từ du khách: 4.7/5.0 sao.
- Địa phương: Tuyên Quang (Miền Bắc).', N'Mở cửa tự do cả ngày', N'Miễn phí tham quan', N'Tỉnh/Thành phố Tuyên Quang, Việt Nam', 0),
(53, 2, N'Thác Khuổi Nhi', 'https://top7vietnam.sgtiepthi.vn/wp-content/uploads/2022/08/288795147_3268773303400481_5232539090563656620_n.jpg', N'hác Khuổi Nhi thuộc khu vực Na Hang, là một trong những thác nước đẹp nhất ở Tuyên Quang. Nước thác trắng xóa đổ xuống từ độ cao lớn, hòa quyện với thiên nhiên hùng vĩ tạo nên cảnh sắc thơ mộng.', N'hác Khuổi Nhi thuộc khu vực Na Hang, là một trong những thác nước đẹp nhất ở Tuyên Quang. Nước thác trắng xóa đổ xuống từ độ cao lớn, hòa quyện với thiên nhiên hùng vĩ tạo nên cảnh sắc thơ mộng.

- Đánh giá từ du khách: 4.8/5.0 sao.
- Địa phương: Tuyên Quang (Miền Bắc).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Tuyên Quang, Việt Nam', 0),
(55, 4, N'Cù Lao An Bình', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSo8bVAfvIhdi7Rohc1LwF3awMwhDQ6U-yUKw&s', N'Cù Lao An Bình là một khu vực miệt vườn đặc trưng của miền Tây Nam Bộ, nổi tiếng với vườn cây ăn trái như chôm chôm, sầu riêng, măng cụt. Du khách có thể tham gia chèo xuồng, tham quan các làng nghề truyền thống và thưởng thức ẩm thực dân dã.', N'Cù Lao An Bình là một khu vực miệt vườn đặc trưng của miền Tây Nam Bộ, nổi tiếng với vườn cây ăn trái như chôm chôm, sầu riêng, măng cụt. Du khách có thể tham gia chèo xuồng, tham quan các làng nghề truyền thống và thưởng thức ẩm thực dân dã.

- Đánh giá từ du khách: 4.7/5.0 sao.
- Địa phương: Vĩnh Long (Miền Nam).', N'Mở cửa tự do cả ngày', N'Miễn phí tham quan', N'Tỉnh/Thành phố Vĩnh Long, Việt Nam', 1),
(55, 2, N'Chùa Tiên Châu', 'https://dulichvn.org.vn/nhaptin/uploads/images/ditichchuatienchau.jpg', N'Chùa Tiên Châu nằm trên cù lao An Bình, là một ngôi chùa cổ kính mang đậm nét kiến trúc Phật giáo. Ngôi chùa có không gian yên tĩnh, thanh bình, thu hút nhiều Phật tử và du khách đến chiêm bái.', N'Chùa Tiên Châu nằm trên cù lao An Bình, là một ngôi chùa cổ kính mang đậm nét kiến trúc Phật giáo. Ngôi chùa có không gian yên tĩnh, thanh bình, thu hút nhiều Phật tử và du khách đến chiêm bái.

- Đánh giá từ du khách: 4.3/5.0 sao.
- Địa phương: Vĩnh Long (Miền Nam).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Vĩnh Long, Việt Nam', 0),
(55, 3, N'Cầu Mỹ Thuận', 'https://upload.wikimedia.org/wikipedia/commons/thumb/2/2d/C%E1%BA%A7u_M%E1%BB%B9_Thu%E1%BA%ADn_1_v%C3%A0_2.jpg/800px-C%E1%BA%A7u_M%E1%BB%B9_Thu%E1%BA%ADn_1_v%C3%A0_2.jpg', N'Cầu Mỹ Thuận là biểu tượng nổi bật của miền Tây, nối liền Vĩnh Long và Tiền Giang. Cây cầu dây văng hiện đại này là điểm check-in lý tưởng, đặc biệt khi về đêm với ánh đèn rực rỡ.', N'Cầu Mỹ Thuận là biểu tượng nổi bật của miền Tây, nối liền Vĩnh Long và Tiền Giang. Cây cầu dây văng hiện đại này là điểm check-in lý tưởng, đặc biệt khi về đêm với ánh đèn rực rỡ.

- Đánh giá từ du khách: 4.3/5.0 sao.
- Địa phương: Vĩnh Long (Miền Nam).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Vĩnh Long, Việt Nam', 0),
(55, 1, N'Khu du lịch Vinh Sang', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSAMYRHq7hfcxBWVme9fvXMBmb-FnXbEt40Cw&s', N'Khu du lịch Vinh Sang nằm trên cù lao An Bình, là nơi lý tưởng để trải nghiệm các trò chơi dân gian, tham gia câu cá sấu, chèo xuồng, hoặc khám phá các vườn trái cây.', N'Khu du lịch Vinh Sang nằm trên cù lao An Bình, là nơi lý tưởng để trải nghiệm các trò chơi dân gian, tham gia câu cá sấu, chèo xuồng, hoặc khám phá các vườn trái cây.

- Đánh giá từ du khách: 3.9/5.0 sao.
- Địa phương: Vĩnh Long (Miền Nam).', N'Mở cửa tự do cả ngày', N'Miễn phí tham quan', N'Tỉnh/Thành phố Vĩnh Long, Việt Nam', 0),
(55, 2, N'Văn Thánh Miếu', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ6ZLRmHxKAL8nQ6GEnc1avbYj_bDxiFvBKPg&s', N'Văn Thánh Miếu là một công trình cổ kính, mang ý nghĩa tôn vinh Nho học và các bậc hiền tài. Khuôn viên miếu có nhiều cây xanh, tạo không gian yên tĩnh, thanh bình.', N'Văn Thánh Miếu là một công trình cổ kính, mang ý nghĩa tôn vinh Nho học và các bậc hiền tài. Khuôn viên miếu có nhiều cây xanh, tạo không gian yên tĩnh, thanh bình.

- Đánh giá từ du khách: 4.3/5.0 sao.
- Địa phương: Vĩnh Long (Miền Nam).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Vĩnh Long, Việt Nam', 0),
(56, 4, N'Tam Đảo', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRprv_3BsUfM_Bu9DQrCo3VUSDatb5a73--PQ&s', N'Tam Đảo là khu nghỉ dưỡng nổi tiếng với khí hậu mát mẻ quanh năm, tọa lạc trên dãy núi Tam Đảo. Nơi đây có nhiều điểm tham quan như Tháp Truyền Hình, Nhà Thờ Đá, và chợ đêm Tam Đảo. Du khách có thể tận hưởng cảnh đẹp núi non và ẩm thực địa phương.', N'Tam Đảo là khu nghỉ dưỡng nổi tiếng với khí hậu mát mẻ quanh năm, tọa lạc trên dãy núi Tam Đảo. Nơi đây có nhiều điểm tham quan như Tháp Truyền Hình, Nhà Thờ Đá, và chợ đêm Tam Đảo. Du khách có thể tận hưởng cảnh đẹp núi non và ẩm thực địa phương.

- Đánh giá từ du khách: 4.4/5.0 sao.
- Địa phương: Vĩnh Phúc (Miền Bắc).', N'Mở cửa tự do cả ngày', N'Miễn phí tham quan', N'Tỉnh/Thành phố Vĩnh Phúc, Việt Nam', 0),
(56, 2, N'Hồ Đại Lải', 'https://wyndham-thanhthuy.com/wp-content/uploads/2024/09/ho-dai-lai-10.jpg', N'Hồ Đại Lải là một hồ nước nhân tạo rộng lớn, được bao quanh bởi rừng thông và núi đồi. Đây là điểm đến lý tưởng để tham gia các hoạt động như chèo thuyền, cắm trại, câu cá hoặc nghỉ dưỡng tại các khu resort ven hồ.', N'Hồ Đại Lải là một hồ nước nhân tạo rộng lớn, được bao quanh bởi rừng thông và núi đồi. Đây là điểm đến lý tưởng để tham gia các hoạt động như chèo thuyền, cắm trại, câu cá hoặc nghỉ dưỡng tại các khu resort ven hồ.

- Đánh giá từ du khách: 4.3/5.0 sao.
- Địa phương: Vĩnh Phúc (Miền Bắc).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Vĩnh Phúc, Việt Nam', 0),
(56, 4, N'Làng gốm Hương Canh', 'https://i.ytimg.com/vi/3XC7fPzfKa8/maxresdefault.jpg', N'Làng gốm Hương Canh là một làng nghề truyền thống nổi tiếng với các sản phẩm gốm thủ công tinh xảo, đặc biệt là các sản phẩm gốm gia dụng và nghệ thuật. Du khách có thể tham quan và trải nghiệm làm gốm tại đây.', N'Làng gốm Hương Canh là một làng nghề truyền thống nổi tiếng với các sản phẩm gốm thủ công tinh xảo, đặc biệt là các sản phẩm gốm gia dụng và nghệ thuật. Du khách có thể tham quan và trải nghiệm làm gốm tại đây.

- Đánh giá từ du khách: 4.1/5.0 sao.
- Địa phương: Vĩnh Phúc (Miền Bắc).', N'Mở cửa tự do cả ngày', N'Miễn phí tham quan', N'Tỉnh/Thành phố Vĩnh Phúc, Việt Nam', 0),
(56, 2, N'Khu du lịch FLC Vĩnh Thịnh', 'https://motogo.vn/wp-content/uploads/2020/04/flc-vinh-phuc-9-min.jpg', N'FLC Vĩnh Thịnh là khu nghỉ dưỡng cao cấp với không gian sang trọng, tiện nghi. Nơi đây có các dịch vụ đa dạng như bể bơi, spa, sân golf, và nhà hàng, phù hợp cho những chuyến nghỉ dưỡng cùng gia đình.', N'FLC Vĩnh Thịnh là khu nghỉ dưỡng cao cấp với không gian sang trọng, tiện nghi. Nơi đây có các dịch vụ đa dạng như bể bơi, spa, sân golf, và nhà hàng, phù hợp cho những chuyến nghỉ dưỡng cùng gia đình.

- Đánh giá từ du khách: 4.1/5.0 sao.
- Địa phương: Vĩnh Phúc (Miền Bắc).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Vĩnh Phúc, Việt Nam', 0),
(56, 2, N'Khu du lịch sinh thái Đầm Vạc', 'https://postumtravel.vn/wp-content/uploads/2022/06/khu-du-lich-dam-vac-2.jpg', N'Đầm Vạc là một trong những đầm tự nhiên lớn nhất tại Vĩnh Phúc, có hệ sinh thái đa dạng. Du khách có thể tham gia các hoạt động như chèo thuyền, ngắm cảnh, câu cá, hoặc nghỉ ngơi tại các resort ven đầm.', N'Đầm Vạc là một trong những đầm tự nhiên lớn nhất tại Vĩnh Phúc, có hệ sinh thái đa dạng. Du khách có thể tham gia các hoạt động như chèo thuyền, ngắm cảnh, câu cá, hoặc nghỉ ngơi tại các resort ven đầm.

- Đánh giá từ du khách: 4.2/5.0 sao.
- Địa phương: Vĩnh Phúc (Miền Bắc).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Vĩnh Phúc, Việt Nam', 0),
(57, 2, N'Ruộng bậc thang Mù Cang Chải', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRK66m6GnUSJ7OdjdD2BIgcEkNxillIq3zJeg&s', N'bậc thang Mù Cang Chải là kiệt tác thiên nhiên và lao động của đồng bào dân tộc H''Mông, nổi tiếng với vẻ đẹp hùng vĩ, đặc biệt vào mùa lúa chín (tháng 9 - tháng 10). Đây là Di sản Quốc gia và một trong những điểm đến hấp dẫn nhất Việt Nam.', N'bậc thang Mù Cang Chải là kiệt tác thiên nhiên và lao động của đồng bào dân tộc H''Mông, nổi tiếng với vẻ đẹp hùng vĩ, đặc biệt vào mùa lúa chín (tháng 9 - tháng 10). Đây là Di sản Quốc gia và một trong những điểm đến hấp dẫn nhất Việt Nam.

- Đánh giá từ du khách: 4.8/5.0 sao.
- Địa phương: Yên Bái (Miền Bắc).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Yên Bái, Việt Nam', 1),
(57, 2, N'Hồ Thác Bà', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT1L7AB6L_cA8vq4sI3Yy17tMYk2yx4jmV_2Q&s', N'Hồ Thác Bà là một trong những hồ nước nhân tạo lớn nhất Việt Nam, được bao quanh bởi hàng trăm hòn đảo nhỏ và cảnh quan núi non tuyệt đẹp. Du khách có thể tham gia các hoạt động như chèo thuyền, cắm trại, hoặc khám phá hang động quanh hồ.', N'Hồ Thác Bà là một trong những hồ nước nhân tạo lớn nhất Việt Nam, được bao quanh bởi hàng trăm hòn đảo nhỏ và cảnh quan núi non tuyệt đẹp. Du khách có thể tham gia các hoạt động như chèo thuyền, cắm trại, hoặc khám phá hang động quanh hồ.

- Đánh giá từ du khách: 4.5/5.0 sao.
- Địa phương: Yên Bái (Miền Bắc).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Yên Bái, Việt Nam', 0),
(57, 3, N'Suối Giàng', 'https://motogo.vn/wp-content/uploads/2020/02/du-lich-yen-bai-mu-cang-chai-7.jpg', N'Suối Giàng nổi tiếng với những cây chè Shan tuyết cổ thụ hàng trăm năm tuổi và khí hậu mát mẻ quanh năm. Đây là nơi lý tưởng để thưởng trà, tận hưởng không khí trong lành và tìm hiểu văn hóa của đồng bào người Mông.', N'Suối Giàng nổi tiếng với những cây chè Shan tuyết cổ thụ hàng trăm năm tuổi và khí hậu mát mẻ quanh năm. Đây là nơi lý tưởng để thưởng trà, tận hưởng không khí trong lành và tìm hiểu văn hóa của đồng bào người Mông.

- Đánh giá từ du khách: 4.3/5.0 sao.
- Địa phương: Yên Bái (Miền Bắc).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Yên Bái, Việt Nam', 0),
(57, 2, N'Bản Lìm Mông', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTSxk3hjozJUo0JtAfDF67UVi5NiofujgEHYw&s', N'Bản Lìm Mông là một ngôi làng nhỏ nằm giữa những ngọn núi và ruộng bậc thang tuyệt đẹp. Đây là nơi du khách có thể trải nghiệm cuộc sống của người H''Mông, tận hưởng sự yên bình và không khí trong lành.', N'Bản Lìm Mông là một ngôi làng nhỏ nằm giữa những ngọn núi và ruộng bậc thang tuyệt đẹp. Đây là nơi du khách có thể trải nghiệm cuộc sống của người H''Mông, tận hưởng sự yên bình và không khí trong lành.

- Đánh giá từ du khách: 4.7/5.0 sao.
- Địa phương: Yên Bái (Miền Bắc).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Yên Bái, Việt Nam', 0),
(57, 3, N'Động Thiên Cung', 'https://ik.imagekit.io/tvlk/blog/2023/06/dong-thien-cung-19-1024x684.jpg?tr=dpr-2,w-675', N'Động Thiên Cung nằm trong khu vực hồ Thác Bà, nổi tiếng với hệ thống nhũ đá lung linh và phong cảnh huyền ảo bên trong hang động. Đây là điểm tham quan hấp dẫn cho những ai yêu thích khám phá hang động.', N'Động Thiên Cung nằm trong khu vực hồ Thác Bà, nổi tiếng với hệ thống nhũ đá lung linh và phong cảnh huyền ảo bên trong hang động. Đây là điểm tham quan hấp dẫn cho những ai yêu thích khám phá hang động.

- Đánh giá từ du khách: 4.5/5.0 sao.
- Địa phương: Yên Bái (Miền Bắc).', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Yên Bái, Việt Nam', 0),
(60, 2, N'Buôn Đôn', 'https://cdn.tgdd.vn/Files/2023/09/28/1549550/du-lich-buon-don-dak-lak-7-dia-diem-khong-the-bo-lo-202309282152153920.jpg', N'Buôn Đôn, nằm tại tỉnh Đắk Lắk, Việt Nam, là một vùng đất nổi tiếng với văn hóa đặc sắc và khung cảnh thiên nhiên hùng vĩ. Đây là vùng đất của người dân tộc Ê-đê và Mnông, nơi bạn có thể khám phá những nét văn hóa độc đáo và các hoạt động thú vị', N'Buôn Đôn, nằm tại tỉnh Đắk Lắk, Việt Nam, là một vùng đất nổi tiếng với văn hóa đặc sắc và khung cảnh thiên nhiên hùng vĩ. Đây là vùng đất của người dân tộc Ê-đê và Mnông, nơi bạn có thể khám phá những nét văn hóa độc đáo và các hoạt động thú vị

- Đánh giá từ du khách: 3.6/5.0 sao.
- Địa phương: Đắk Lắk (Miền Trung).
- Đặc trưng nổi bật: du lịch, thiên nhiên, cảnh đẹp.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Đắk Lắk, Việt Nam', 0),
(60, 2, N'Hồ Lắk', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTsOvhXUBk60SmnYLmkC5qZ1c-BF0w4VF5Dyw&s', N'Hồ Lắk là một hồ nước lớn tại Việt Nam, nằm ở phía tây bắc tỉnh Lâm Đồng. Hồ này được biết đến với cảnh quan thiên nhiên tuyệt đẹp và đa dạng sinh học phong phú. Hồ Lắk cũng là một điểm đến thu hút du khách với các hoạt động như lặn biển, câu cá, và du thuyền', N'Hồ Lắk là một hồ nước lớn tại Việt Nam, nằm ở phía tây bắc tỉnh Lâm Đồng. Hồ này được biết đến với cảnh quan thiên nhiên tuyệt đẹp và đa dạng sinh học phong phú. Hồ Lắk cũng là một điểm đến thu hút du khách với các hoạt động như lặn biển, câu cá, và du thuyền

- Đánh giá từ du khách: 3.4/5.0 sao.
- Địa phương: Đắk Lắk (Miền Trung).
- Đặc trưng nổi bật: lịch sử, văn hóa, khám phá.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Đắk Lắk, Việt Nam', 0),
(60, 2, N'Thác Dray Nur', 'https://images.baodantoc.vn/uploads/2021/Th%C3%A1ng_10/Ng%C3%A0y_14/NGN%C3%82/th%C3%A1c%20Dray%20Nur/41-1634140188-dray-nur.jpg', N'Thác Dray Nur, nằm ở tỉnh Đắk Lắk, là một trong những thác nước đẹp và hùng vĩ nhất của Tây Nguyên. Thác này nằm bên dòng sông Sêrêpôk, nổi tiếng với vẻ đẹp hoang sơ và huyền bí', N'Thác Dray Nur, nằm ở tỉnh Đắk Lắk, là một trong những thác nước đẹp và hùng vĩ nhất của Tây Nguyên. Thác này nằm bên dòng sông Sêrêpôk, nổi tiếng với vẻ đẹp hoang sơ và huyền bí

- Đánh giá từ du khách: 3.9/5.0 sao.
- Địa phương: Đắk Lắk (Miền Trung).
- Đặc trưng nổi bật: địa danh nổi tiếng, biểu tượng.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Đắk Lắk, Việt Nam', 0),
(60, 2, N'Bảo tàng cà phê Thế giới', 'https://thaiantravel.com/wp-content/uploads/2024/06/bao-tang-the-gioi-ca-phe-o-tay-nguyen-1-jpg.webp', N'Bảo tàng Thế giới Cà phê, tọa lạc tại Buôn Ma Thuột, Đắk Lắk, là một điểm đến hấp dẫn cho những ai yêu thích cà phê và muốn tìm hiểu về văn hóa cà phê toàn cầu', N'Bảo tàng Thế giới Cà phê, tọa lạc tại Buôn Ma Thuột, Đắk Lắk, là một điểm đến hấp dẫn cho những ai yêu thích cà phê và muốn tìm hiểu về văn hóa cà phê toàn cầu

- Đánh giá từ du khách: 3.7/5.0 sao.
- Địa phương: Đắk Lắk (Miền Trung).
- Đặc trưng nổi bật: thư giãn, yên bình, du lịch sinh thái.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Đắk Lắk, Việt Nam', 0),
(60, 2, N'Khu du lịch Ko Tam', 'https://vcdn1-dulich.vnecdn.net/2023/09/18/thac-lieng-nung-ha-the-bao-169-4064-1297-1695029127.jpg?w=1200&h=0&q=100&dpr=1&fit=crop&s=PEGSVxss36taUtg2gGqjxA', N'Khu du lịch Ko Tam, tọa lạc tại Buôn Ma Thuột, Đắk Lắk, là một điểm đến sinh thái và văn hóa nổi bật của Tây Nguyên. Với diện tích khoảng 13 hecta, Ko Tam mang đến cho du khách một không gian thiên nhiên hoang sơ và yên bình, cùng với những nét văn hóa đặc sắc của người dân tộc Ê-đê', N'Khu du lịch Ko Tam, tọa lạc tại Buôn Ma Thuột, Đắk Lắk, là một điểm đến sinh thái và văn hóa nổi bật của Tây Nguyên. Với diện tích khoảng 13 hecta, Ko Tam mang đến cho du khách một không gian thiên nhiên hoang sơ và yên bình, cùng với những nét văn hóa đặc sắc của người dân tộc Ê-đê

- Đánh giá từ du khách: 3.0/5.0 sao.
- Địa phương: Đắk Lắk (Miền Trung).
- Đặc trưng nổi bật: bảo tồn, động vật, thực vật.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Đắk Lắk, Việt Nam', 0),
(61, 2, N'Công viên địa chất Đắk Nông', 'https://vcdn1-dulich.vnecdn.net/2023/09/18/thac-lieng-nung-ha-the-bao-169-4064-1297-1695029127.jpg?w=1200&h=0&q=100&dpr=1&fit=crop&s=PEGSVxss36taUtg2gGqjxA', N'Công viên Địa chất Đắk Nông nổi tiếng với hệ thống hang động núi lửa độc đáo, bao gồm gần 50 hang động với tổng chiều dài hơn 10.000 mét. Công viên Địa chất Đắk Nông không chỉ là nơi bảo tồn các giá trị địa chất, mà còn là nơi lưu giữ và giới thiệu văn hóa của các dân tộc bản địa như người Mạ, người Mnông và người Ê-đê', N'Công viên Địa chất Đắk Nông nổi tiếng với hệ thống hang động núi lửa độc đáo, bao gồm gần 50 hang động với tổng chiều dài hơn 10.000 mét. Công viên Địa chất Đắk Nông không chỉ là nơi bảo tồn các giá trị địa chất, mà còn là nơi lưu giữ và giới thiệu văn hóa của các dân tộc bản địa như người Mạ, người Mnông và người Ê-đê

- Đánh giá từ du khách: 4.3/5.0 sao.
- Địa phương: Đắk Nông (Miền Trung).
- Đặc trưng nổi bật: di sản, lịch sử, văn hóa.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Đắk Nông, Việt Nam', 0),
(61, 2, N'Thác Dray Sap', 'https://cdn.vntrip.vn/cam-nang/wp-content/uploads/2017/10/dray-sap-1.jpg', N'Thác Dray Sap, còn được gọi là Thác Khói, là một trong những thác nước đẹp và hùng vĩ nhất của Tây Nguyên', N'Thác Dray Sap, còn được gọi là Thác Khói, là một trong những thác nước đẹp và hùng vĩ nhất của Tây Nguyên

- Đánh giá từ du khách: 3.4/5.0 sao.
- Địa phương: Đắk Nông (Miền Trung).
- Đặc trưng nổi bật: địa phương, độc đáo, khám phá.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Đắk Nông, Việt Nam', 0),
(61, 3, N'Hang động Chư Bluk', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTnfpJMgpfKMIvaekKmSaiDLqoAG1EkhGtEJg&s', N'Hang động Chư Bluk, nằm ở huyện Krông Nô, tỉnh Đắk Nông, là hệ thống hang động núi lửa dài nhất Đông Nam Á. Hang động Chư Bluk nổi bật với vẻ đẹp hoang sơ và kỳ bí, với những cấu trúc đá bazan độc đáo và hệ sinh thái phong phú. Đây là điểm đến lý tưởng cho những ai yêu thích khám phá và mạo hiểm, bởi việc tiếp cận hang động không hề dễ dàng và đòi hỏi sự hướng dẫn của người dân địa phương', N'Hang động Chư Bluk, nằm ở huyện Krông Nô, tỉnh Đắk Nông, là hệ thống hang động núi lửa dài nhất Đông Nam Á. Hang động Chư Bluk nổi bật với vẻ đẹp hoang sơ và kỳ bí, với những cấu trúc đá bazan độc đáo và hệ sinh thái phong phú. Đây là điểm đến lý tưởng cho những ai yêu thích khám phá và mạo hiểm, bởi việc tiếp cận hang động không hề dễ dàng và đòi hỏi sự hướng dẫn của người dân địa phương

- Đánh giá từ du khách: 4.8/5.0 sao.
- Địa phương: Đắk Nông (Miền Trung).
- Đặc trưng nổi bật: thiên nhiên, du lịch, hòa bình.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Đắk Nông, Việt Nam', 0),
(61, 3, N'Hồ Ea Snô', 'https://nqs.1cdn.vn/2023/06/11/dautu.kinhtechungkhoan.vn-stores-news_dataimages-2023-062023-11-11-_t1-222620230611115748.jpg', N'Hồ Ea Snô được bao quanh bởi hệ sinh thái thực vật đa dạng và phong phú, là nơi sinh sống của nhiều cộng đồng dân tộc bản địa. Khung cảnh nơi đây mang lại cảm giác bình yên và thư thá', N'Hồ Ea Snô được bao quanh bởi hệ sinh thái thực vật đa dạng và phong phú, là nơi sinh sống của nhiều cộng đồng dân tộc bản địa. Khung cảnh nơi đây mang lại cảm giác bình yên và thư thá

- Đánh giá từ du khách: 4.6/5.0 sao.
- Địa phương: Đắk Nông (Miền Trung).
- Đặc trưng nổi bật: cảnh quan, địa danh, nổi bật.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Đắk Nông, Việt Nam', 0),
(61, 3, N'Khu bảo tồn thiên nhiên Nâm Nung', 'https://danviet.mediacdn.vn/296231569849192448/2022/7/7/d7d72db1fc3e3f60662f-16571735477191741026026.jpg', N'Khu bảo tồn nằm ở tỉnh Đắk Nông, nổi tiếng với hệ sinh thái đa dạng gồm rừng nguyên sinh, thác nước hùng vĩ và nhiều loài động thực vật quý hiếm. Đây là địa điểm lý tưởng cho các hoạt động khám phá thiên nhiên, trekking, và nghiên cứu sinh thái.', N'Khu bảo tồn nằm ở tỉnh Đắk Nông, nổi tiếng với hệ sinh thái đa dạng gồm rừng nguyên sinh, thác nước hùng vĩ và nhiều loài động thực vật quý hiếm. Đây là địa điểm lý tưởng cho các hoạt động khám phá thiên nhiên, trekking, và nghiên cứu sinh thái.

- Đánh giá từ du khách: 4.3/5.0 sao.
- Địa phương: Đắk Nông (Miền Trung).
- Đặc trưng nổi bật: khám phá, thiên nhiên, thư giãn.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Đắk Nông, Việt Nam', 0);
GO
INSERT INTO TouristSpots (location_id, category_id, spot_name, thumbnail_url, short_summary, detailed_article, opening_hours, ticket_price_info, address_detail, is_featured) VALUES
(58, 2, N'Đồi A1', 'https://dienbientv.vn/dataimages/201907/original/images2790806_29.jpg', N'Đồi A1 là một trong những di tích lịch sử quan trọng trong chiến dịch Điện Biên Phủ, nơi từng diễn ra các trận đánh khốc liệt. Hiện nay, nơi đây trở thành điểm tham quan với hầm chiến đấu, hệ thống giao thông hào và bảo tồn nhiều hiện vật lịch sử.', N'Đồi A1 là một trong những di tích lịch sử quan trọng trong chiến dịch Điện Biên Phủ, nơi từng diễn ra các trận đánh khốc liệt. Hiện nay, nơi đây trở thành điểm tham quan với hầm chiến đấu, hệ thống giao thông hào và bảo tồn nhiều hiện vật lịch sử.

- Đánh giá từ du khách: 3.7/5.0 sao.
- Địa phương: Điện Biên (Miền Bắc).
- Đặc trưng nổi bật: du lịch, thiên nhiên, cảnh đẹp.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Điện Biên, Việt Nam', 0),
(58, 2, N'Hầm De Castries', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSh6mulULwY4KND80JkIMOAeIg2wkGdNHAjZw&s', N'Đây là nơi ở và chỉ huy của tướng De Castries trong chiến dịch Điện Biên Phủ. Hầm được xây dựng kiên cố và hiện nay là di tích lịch sử được bảo tồn để tái hiện lại chiến trường năm xưa.', N'Đây là nơi ở và chỉ huy của tướng De Castries trong chiến dịch Điện Biên Phủ. Hầm được xây dựng kiên cố và hiện nay là di tích lịch sử được bảo tồn để tái hiện lại chiến trường năm xưa.

- Đánh giá từ du khách: 3.5/5.0 sao.
- Địa phương: Điện Biên (Miền Bắc).
- Đặc trưng nổi bật: lịch sử, văn hóa, khám phá.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Điện Biên, Việt Nam', 0),
(58, 2, N'Bảo tàng chiến thắng Điện Biên Phủ', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTum8lds95DiG7GYG-gW2VKxz0lUn0sJUqiGw&s', N'Bảo tàng lưu giữ các hiện vật, tư liệu và hình ảnh về chiến dịch Điện Biên Phủ, tái hiện lịch sử hào hùng của dân tộc Việt Nam. Đây là điểm đến không thể bỏ qua khi ghé thăm Điện Biên.', N'Bảo tàng lưu giữ các hiện vật, tư liệu và hình ảnh về chiến dịch Điện Biên Phủ, tái hiện lịch sử hào hùng của dân tộc Việt Nam. Đây là điểm đến không thể bỏ qua khi ghé thăm Điện Biên.

- Đánh giá từ du khách: 4.8/5.0 sao.
- Địa phương: Điện Biên (Miền Bắc).
- Đặc trưng nổi bật: địa danh nổi tiếng, biểu tượng.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Điện Biên, Việt Nam', 0),
(58, 2, N'Cánh đồng Mường Thanh', 'https://dulichkhatvongviet.com/wp-content/uploads/2022/02/Dep-ngo-ngang-truoc-ve-dep-mua-vang-cua-canh-dong-Muong-Thanh.jpg', N'Cánh đồng lúa lớn nhất vùng Tây Bắc, nổi tiếng với vẻ đẹp thơ mộng và vai trò quan trọng trong lịch sử chiến dịch Điện Biên Phủ. Cảnh quan ở đây thay đổi theo mùa vụ, thu hút nhiều du khách đến chiêm ngưỡng.', N'Cánh đồng lúa lớn nhất vùng Tây Bắc, nổi tiếng với vẻ đẹp thơ mộng và vai trò quan trọng trong lịch sử chiến dịch Điện Biên Phủ. Cảnh quan ở đây thay đổi theo mùa vụ, thu hút nhiều du khách đến chiêm ngưỡng.

- Đánh giá từ du khách: 3.7/5.0 sao.
- Địa phương: Điện Biên (Miền Bắc).
- Đặc trưng nổi bật: thư giãn, yên bình, du lịch sinh thái.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Điện Biên, Việt Nam', 0),
(58, 2, N'Tượng đài chiến thắng Điện Biên Phủ', 'https://bizweb.dktcdn.net/100/006/093/files/tuong-dai-chien-thang-dien-bien-phu-1.jpg?v=1709521625245', N'Tượng đài nằm trên đồi D1, là biểu tượng của chiến thắng lịch sử Điện Biên Phủ. Đây là nơi tôn vinh sự hy sinh và chiến công của các chiến sĩ Việt Nam, đồng thời cũng là điểm ngắm toàn cảnh thành phố Điện Biên.', N'Tượng đài nằm trên đồi D1, là biểu tượng của chiến thắng lịch sử Điện Biên Phủ. Đây là nơi tôn vinh sự hy sinh và chiến công của các chiến sĩ Việt Nam, đồng thời cũng là điểm ngắm toàn cảnh thành phố Điện Biên.

- Đánh giá từ du khách: 4.1/5.0 sao.
- Địa phương: Điện Biên (Miền Bắc).
- Đặc trưng nổi bật: bảo tồn, động vật, thực vật.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Điện Biên, Việt Nam', 0),
(62, 2, N'Vườn quốc gia Cát Tiên', 'https://cattiennationalpark.com.vn/wp-content/uploads/2023/03/word-image-6772-3-768x512.jpeg', N'Một trong những vườn quốc gia nổi tiếng nhất Việt Nam, nằm ở tỉnh Đồng Nai. Nơi đây sở hữu hệ sinh thái phong phú với nhiều loài động thực vật quý hiếm, cùng các hoạt động như khám phá rừng, ngắm chim và dã ngoại.', N'Một trong những vườn quốc gia nổi tiếng nhất Việt Nam, nằm ở tỉnh Đồng Nai. Nơi đây sở hữu hệ sinh thái phong phú với nhiều loài động thực vật quý hiếm, cùng các hoạt động như khám phá rừng, ngắm chim và dã ngoại.

- Đánh giá từ du khách: 4.9/5.0 sao.
- Địa phương: Đồng Nai (Miền Nam).
- Đặc trưng nổi bật: di sản, lịch sử, văn hóa.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Đồng Nai, Việt Nam', 1),
(62, 2, N'Khu du lịch Bửu Long', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTRUQFhtdPrAb32sIE09O6TgymIvvjoRn5JSA&s', N'Được ví như “Vịnh Hạ Long thu nhỏ” ở Đồng Nai, Bửu Long nổi bật với hồ nước trong xanh, núi đá và cảnh quan thơ mộng. Đây là nơi lý tưởng cho các hoạt động dã ngoại, cắm trại và chụp ảnh.', N'Được ví như “Vịnh Hạ Long thu nhỏ” ở Đồng Nai, Bửu Long nổi bật với hồ nước trong xanh, núi đá và cảnh quan thơ mộng. Đây là nơi lý tưởng cho các hoạt động dã ngoại, cắm trại và chụp ảnh.

- Đánh giá từ du khách: 3.3/5.0 sao.
- Địa phương: Đồng Nai (Miền Nam).
- Đặc trưng nổi bật: địa phương, độc đáo, khám phá.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Đồng Nai, Việt Nam', 0),
(62, 1, N'Hồ Trị An', 'https://mia.vn/media/uploads/blog-du-lich/camping-ho-tri-an-4-1693238728.jpg', N'Hồ Trị An với trên 70 đảo lớn, nhỏ và nhiều đảo trong số này có cư dân sinh sống, cộng thêm vài hòn đảo có diện tích lớn được khai thác du lịch gần chục năm trở lại đây đã trở thành điểm nhấn của sông nước Trị An', N'Hồ Trị An với trên 70 đảo lớn, nhỏ và nhiều đảo trong số này có cư dân sinh sống, cộng thêm vài hòn đảo có diện tích lớn được khai thác du lịch gần chục năm trở lại đây đã trở thành điểm nhấn của sông nước Trị An

- Đánh giá từ du khách: 4.9/5.0 sao.
- Địa phương: Đồng Nai (Miền Nam).
- Đặc trưng nổi bật: thiên nhiên, du lịch, hòa bình.', N'Mở cửa tự do cả ngày', N'Miễn phí tham quan', N'Tỉnh/Thành phố Đồng Nai, Việt Nam', 0),
(62, 2, N'Đảo Ó', 'https://zoomtravel.vn/upload/news/vien-ngoc-giua-long-ho-tri-an-thien-nhien-hoang-so-ky-vi12230.jpg', N'Một hòn đảo nằm giữa lòng hồ Trị An, sở hữu không gian xanh mát và trong lành. Đảo Ó là điểm đến hấp dẫn cho các hoạt động dã ngoại, cắm trại, và thưởng ngoạn thiên nhiên.', N'Một hòn đảo nằm giữa lòng hồ Trị An, sở hữu không gian xanh mát và trong lành. Đảo Ó là điểm đến hấp dẫn cho các hoạt động dã ngoại, cắm trại, và thưởng ngoạn thiên nhiên.

- Đánh giá từ du khách: 3.5/5.0 sao.
- Địa phương: Đồng Nai (Miền Nam).
- Đặc trưng nổi bật: cảnh quan, địa danh, nổi bật.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Đồng Nai, Việt Nam', 0),
(62, 2, N'Thác Giang Điền', 'https://mia.vn/media/uploads/blog-du-lich/thac-giang-dien-va-nhung-trai-nghiem-thu-vi-co-mot-khong-hai-03-1689266277.jpg', N'Một thác nước đẹp ở Đồng Nai, được bao quanh bởi rừng cây xanh mát. Thác Giang Điền là địa điểm du lịch sinh thái, hấp dẫn cho các hoạt động nghỉ dưỡng, picnic và chụp ảnh kỷ niệm.', N'Một thác nước đẹp ở Đồng Nai, được bao quanh bởi rừng cây xanh mát. Thác Giang Điền là địa điểm du lịch sinh thái, hấp dẫn cho các hoạt động nghỉ dưỡng, picnic và chụp ảnh kỷ niệm.

- Đánh giá từ du khách: 3.0/5.0 sao.
- Địa phương: Đồng Nai (Miền Nam).
- Đặc trưng nổi bật: khám phá, thiên nhiên, thư giãn.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Đồng Nai, Việt Nam', 0),
(63, 2, N'Vườn quốc gia Tràm Chim', 'https://tainguyenvamoitruong.vn/images/news/lg-danh-gia-tac-dong-cua-nguoi-dan-den-khu-vuc-vuon-quoc-gia-tram-chim-tai-xa-phu-tho-phu-duc-huyen-tam-nong-tinh-dong-thap_566.jpg', N'Vườn quốc gia ở Đồng Tháp, nơi bảo tồn hệ sinh thái đất ngập nước đặc trưng Đồng bằng sông Cửu Long. Tràm Chim là nhà của nhiều loài chim quý hiếm, đặc biệt là sếu đầu đỏ.', N'Vườn quốc gia ở Đồng Tháp, nơi bảo tồn hệ sinh thái đất ngập nước đặc trưng Đồng bằng sông Cửu Long. Tràm Chim là nhà của nhiều loài chim quý hiếm, đặc biệt là sếu đầu đỏ.

- Đánh giá từ du khách: 4.6/5.0 sao.
- Địa phương: Đồng Tháp (Miền Nam).
- Đặc trưng nổi bật: du lịch, thiên nhiên, cảnh đẹp.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Đồng Tháp, Việt Nam', 0),
(63, 4, N'Làng hoa Sa Đéc', 'https://scontent.iocvnpt.com/resources/portal/Images/DTP/dtblieu/lang_hoa/48bf9d85d2d3118d48c2_826106342.jpeg', N'Làng nghề truyền thống nổi tiếng ở Đồng Tháp, nơi trồng hàng trăm loài hoa đẹp và quý. Làng hoa thu hút du khách với những vườn hoa rực rỡ quanh năm.', N'Làng nghề truyền thống nổi tiếng ở Đồng Tháp, nơi trồng hàng trăm loài hoa đẹp và quý. Làng hoa thu hút du khách với những vườn hoa rực rỡ quanh năm.

- Đánh giá từ du khách: 4.8/5.0 sao.
- Địa phương: Đồng Tháp (Miền Nam).
- Đặc trưng nổi bật: lịch sử, văn hóa, khám phá.', N'Mở cửa tự do cả ngày', N'Miễn phí tham quan', N'Tỉnh/Thành phố Đồng Tháp, Việt Nam', 0),
(63, 2, N'Khu di tích Xẻo Quýt', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTNFW3oOOp10fGV9fAYtic3l1Y4dmLSb7Q3zg&s', N'Một khu di tích lịch sử kết hợp du lịch sinh thái tại Đồng Tháp, nơi tái hiện các căn cứ cách mạng trong rừng tràm thời kháng chiến.', N'Một khu di tích lịch sử kết hợp du lịch sinh thái tại Đồng Tháp, nơi tái hiện các căn cứ cách mạng trong rừng tràm thời kháng chiến.

- Đánh giá từ du khách: 3.5/5.0 sao.
- Địa phương: Đồng Tháp (Miền Nam).
- Đặc trưng nổi bật: địa danh nổi tiếng, biểu tượng.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Đồng Tháp, Việt Nam', 0),
(63, 2, N'Lăng cụ Nguyễn Sinh Sắc', 'https://scontent.iocvnpt.com/resources/portal/Images/DTP/superadminportal.dtp/trangchu/portal/luutru/diadiem/ditichnguyensinhsac/h1.jpg_636758375125902652.jpg', N'Nơi an nghỉ của cụ Nguyễn Sinh Sắc, thân sinh Chủ tịch Hồ Chí Minh. Lăng được thiết kế hài hòa giữa kiến trúc và cảnh quan thiên nhiên.', N'Nơi an nghỉ của cụ Nguyễn Sinh Sắc, thân sinh Chủ tịch Hồ Chí Minh. Lăng được thiết kế hài hòa giữa kiến trúc và cảnh quan thiên nhiên.

- Đánh giá từ du khách: 3.4/5.0 sao.
- Địa phương: Đồng Tháp (Miền Nam).
- Đặc trưng nổi bật: thư giãn, yên bình, du lịch sinh thái.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Đồng Tháp, Việt Nam', 0),
(63, 4, N'Chợ Cao Lãnh', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcREw0kvfKqWUVy7gogbII8hIDj_ivcyzfhDiQ&s', N'Một khu chợ sầm uất tại thành phố Cao Lãnh, nơi du khách có thể khám phá văn hóa ẩm thực và đời sống người dân địa phương.', N'Một khu chợ sầm uất tại thành phố Cao Lãnh, nơi du khách có thể khám phá văn hóa ẩm thực và đời sống người dân địa phương.

- Đánh giá từ du khách: 4.7/5.0 sao.
- Địa phương: Đồng Tháp (Miền Nam).
- Đặc trưng nổi bật: bảo tồn, động vật, thực vật.', N'Mở cửa tự do cả ngày', N'Miễn phí tham quan', N'Tỉnh/Thành phố Đồng Tháp, Việt Nam', 0),
(15, 4, N'Biển Hồ', 'https://sakos.vn/wp-content/uploads/2024/08/1-18.jpg', N'Một khu chợ sầm uất tại thành phố Cao Lãnh, nơi du khách có thể khám phá văn hóa ẩm thực và đời sống người dân địa phương.', N'Một khu chợ sầm uất tại thành phố Cao Lãnh, nơi du khách có thể khám phá văn hóa ẩm thực và đời sống người dân địa phương.

- Đánh giá từ du khách: 4.3/5.0 sao.
- Địa phương: Gia Lai (Miền Trung).
- Đặc trưng nổi bật: di sản, lịch sử, văn hóa.', N'Mở cửa tự do cả ngày', N'Miễn phí tham quan', N'Tỉnh/Thành phố Gia Lai, Việt Nam', 0),
(15, 2, N'Thác Phú Cường', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT_VHJsbvkvT0mm43ZwE4YjRaLmOPaDjxeXKQ&s', N'Một thác nước đẹp tại Gia Lai, nằm giữa rừng nguyên sinh. Thác nổi bật với dòng nước trắng xóa, đổ từ độ cao hơn 45m.', N'Một thác nước đẹp tại Gia Lai, nằm giữa rừng nguyên sinh. Thác nổi bật với dòng nước trắng xóa, đổ từ độ cao hơn 45m.

- Đánh giá từ du khách: 4.9/5.0 sao.
- Địa phương: Gia Lai (Miền Trung).
- Đặc trưng nổi bật: địa phương, độc đáo, khám phá.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Gia Lai, Việt Nam', 0),
(15, 2, N'Chùa Minh Thành', 'https://datviettour.com.vn/uploads/images/tin-tuc-SEO/tay-nguyen/danh-thang/chua-minh-thanh-pleiku.jpg', N'Ngôi chùa nổi tiếng ở Gia Lai, được xây dựng theo phong cách Phật giáo Nhật Bản, với kiến trúc độc đáo và không gian thanh tịnh.', N'Ngôi chùa nổi tiếng ở Gia Lai, được xây dựng theo phong cách Phật giáo Nhật Bản, với kiến trúc độc đáo và không gian thanh tịnh.

- Đánh giá từ du khách: 4.0/5.0 sao.
- Địa phương: Gia Lai (Miền Trung).
- Đặc trưng nổi bật: thiên nhiên, du lịch, hòa bình.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Gia Lai, Việt Nam', 0),
(15, 3, N'Quảng trường Đại Đoàn Kết', 'https://mia.vn/media/uploads/blog-du-lich/quang-truong-dai-doan-ket-noi-ket-tinh-tu-tuong-dan-toc-1659087815.jpg', N'Quảng trường lớn nhất Tây Nguyên, nằm tại Pleiku, Gia Lai. Đây là nơi tổ chức các sự kiện lớn và cũng là biểu tượng của đoàn kết dân tộc.', N'Quảng trường lớn nhất Tây Nguyên, nằm tại Pleiku, Gia Lai. Đây là nơi tổ chức các sự kiện lớn và cũng là biểu tượng của đoàn kết dân tộc.

- Đánh giá từ du khách: 4.7/5.0 sao.
- Địa phương: Gia Lai (Miền Trung).
- Đặc trưng nổi bật: cảnh quan, địa danh, nổi bật.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Gia Lai, Việt Nam', 0),
(15, 2, N'Đồi chè Bàu Cạn', 'https://mia.vn/media/uploads/blog-du-lich/ghe-tham-doi-che-bau-can-voi-sac-xanh-cuc-quyen-ru-02-1659459923.jpg', N'Đồi chè Bàu Cạn ở Gia Lai là một trong những đồi chè lâu đời nhất Việt Nam, nổi bật với những luống chè xanh mướt trải dài, mang vẻ đẹp yên bình. Đây là điểm đến lý tưởng để thư giãn và chụp ảnh giữa không gian thiên nhiên tươi mát.', N'Đồi chè Bàu Cạn ở Gia Lai là một trong những đồi chè lâu đời nhất Việt Nam, nổi bật với những luống chè xanh mướt trải dài, mang vẻ đẹp yên bình. Đây là điểm đến lý tưởng để thư giãn và chụp ảnh giữa không gian thiên nhiên tươi mát.

- Đánh giá từ du khách: 3.7/5.0 sao.
- Địa phương: Gia Lai (Miền Trung).
- Đặc trưng nổi bật: khám phá, thiên nhiên, thư giãn.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Gia Lai, Việt Nam', 0),
(16, 2, N'Cột cờ Lũng Cú', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSigfgZFV4EvIXqI5SCa9MfMv9bGaePC9_0VQ&s', N'Cột cờ Lũng Cú, nằm ở cực Bắc Việt Nam (Hà Giang), là biểu tượng thiêng liêng của chủ quyền quốc gia. Du khách chinh phục gần 800 bậc thang để chiêm ngưỡng lá cờ đỏ sao vàng tung bay trên đỉnh núi hùng vĩ.', N'Cột cờ Lũng Cú, nằm ở cực Bắc Việt Nam (Hà Giang), là biểu tượng thiêng liêng của chủ quyền quốc gia. Du khách chinh phục gần 800 bậc thang để chiêm ngưỡng lá cờ đỏ sao vàng tung bay trên đỉnh núi hùng vĩ.

- Đánh giá từ du khách: 3.9/5.0 sao.
- Địa phương: Hà Giang (Miền Bắc).
- Đặc trưng nổi bật: du lịch, thiên nhiên, cảnh đẹp.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Hà Giang, Việt Nam', 0),
(16, 2, N'Đèo Mã Pí Lèng', 'https://owa.bestprice.vn/images/destinations/uploads/deo-ma-pi-leng-6001155be6540.jpg', N'Đèo Mã Pí Lèng là cung đường hùng vĩ tại Hà Giang, với sông Nho Quế xanh ngọc chảy uốn lượn phía dưới. Đây là điểm thu hút phượt thủ và du khách yêu vẻ đẹp thiên nhiên hoang sơ.', N'Đèo Mã Pí Lèng là cung đường hùng vĩ tại Hà Giang, với sông Nho Quế xanh ngọc chảy uốn lượn phía dưới. Đây là điểm thu hút phượt thủ và du khách yêu vẻ đẹp thiên nhiên hoang sơ.

- Đánh giá từ du khách: 4.0/5.0 sao.
- Địa phương: Hà Giang (Miền Bắc).
- Đặc trưng nổi bật: lịch sử, văn hóa, khám phá.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Hà Giang, Việt Nam', 0),
(16, 4, N'Phố cổ Đồng Văn', 'https://tuyengiao.hagiang.gov.vn/upload/64711/fck/leminhtien.btgtu/2022_06_16_23_23_014.png', N'Phố cổ Đồng Văn (Hà Giang) lưu giữ nét kiến trúc cổ kính với những ngôi nhà tường đất, mái ngói âm dương. Phiên chợ cuối tuần nhộn nhịp là điểm nhấn văn hóa hấp dẫn.', N'Phố cổ Đồng Văn (Hà Giang) lưu giữ nét kiến trúc cổ kính với những ngôi nhà tường đất, mái ngói âm dương. Phiên chợ cuối tuần nhộn nhịp là điểm nhấn văn hóa hấp dẫn.

- Đánh giá từ du khách: 5.0/5.0 sao.
- Địa phương: Hà Giang (Miền Bắc).
- Đặc trưng nổi bật: địa danh nổi tiếng, biểu tượng.', N'Mở cửa tự do cả ngày', N'Miễn phí tham quan', N'Tỉnh/Thành phố Hà Giang, Việt Nam', 0),
(16, 3, N'Hẻm Tu Sản', 'https://images.baodantoc.vn/uploads/2022/Th%C3%A1ng%201/Ng%C3%A0y%207/NG%C3%82N/Tu%20S%E1%BA%A3n/kham-pha-ve-dep-hem-tu-san-hem-vuc-sau-nhat-tai-dong-nam-a-o-ha-giang3-1639281377835787560145.jpg', N'Hẻm Tu Sản, nơi sâu nhất Đông Nam Á, nổi bật với vách đá cao 800m và dòng sông Nho Quế xanh biếc. Du khách có thể chèo thuyền khám phá khung cảnh kỳ vĩ này.', N'Hẻm Tu Sản, nơi sâu nhất Đông Nam Á, nổi bật với vách đá cao 800m và dòng sông Nho Quế xanh biếc. Du khách có thể chèo thuyền khám phá khung cảnh kỳ vĩ này.

- Đánh giá từ du khách: 4.5/5.0 sao.
- Địa phương: Hà Giang (Miền Bắc).
- Đặc trưng nổi bật: thư giãn, yên bình, du lịch sinh thái.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Hà Giang, Việt Nam', 0),
(16, 2, N'Dinh Vua Mèo', 'https://i2.ex-cdn.com/crystalbay.com/files/content/2024/09/25/dinh-thu-vua-meo-1-1430.jpg', N'Dinh Vua Mèo (Hà Giang) là dinh thự cổ của dòng họ Vương, với kiến trúc kết hợp độc đáo giữa Trung Hoa, Pháp và văn hóa dân tộc H''Mông, thu hút nhiều du khách tham quan.', N'Dinh Vua Mèo (Hà Giang) là dinh thự cổ của dòng họ Vương, với kiến trúc kết hợp độc đáo giữa Trung Hoa, Pháp và văn hóa dân tộc H''Mông, thu hút nhiều du khách tham quan.

- Đánh giá từ du khách: 4.8/5.0 sao.
- Địa phương: Hà Giang (Miền Bắc).
- Đặc trưng nổi bật: bảo tồn, động vật, thực vật.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Hà Giang, Việt Nam', 0),
(17, 2, N'Chùa Tam Chúc', 'https://www.kynghidongduong.vn/images/product/img2/du-lich-chua-tam-chuc-kynghidongduong-004.jpg', N'Chùa Tam Chúc (Hà Nam) là một trong những quần thể chùa lớn nhất Việt Nam, nổi bật với kiến trúc hoành tráng và cảnh quan thiên nhiên tươi đẹp. Được bao quanh bởi những dãy núi, hồ nước trong xanh, đây là nơi thu hút tín đồ Phật giáo và du khách tham quan.', N'Chùa Tam Chúc (Hà Nam) là một trong những quần thể chùa lớn nhất Việt Nam, nổi bật với kiến trúc hoành tráng và cảnh quan thiên nhiên tươi đẹp. Được bao quanh bởi những dãy núi, hồ nước trong xanh, đây là nơi thu hút tín đồ Phật giáo và du khách tham quan.

- Đánh giá từ du khách: 4.0/5.0 sao.
- Địa phương: Hà Nam (Miền Bắc).
- Đặc trưng nổi bật: di sản, lịch sử, văn hóa.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Hà Nam, Việt Nam', 0),
(17, 2, N'Đền Trần Thương', 'https://mia.vn/media/uploads/blog-du-lich/den-tran-thuong-7-1696133302.jpg', N'Đền Trần Thương (Hà Nam) thờ các vị vua Trần, nổi bật với kiến trúc cổ kính và không gian thanh tịnh. Đền là điểm đến văn hóa, tâm linh, thu hút du khách vào mùa lễ hội.', N'Đền Trần Thương (Hà Nam) thờ các vị vua Trần, nổi bật với kiến trúc cổ kính và không gian thanh tịnh. Đền là điểm đến văn hóa, tâm linh, thu hút du khách vào mùa lễ hội.

- Đánh giá từ du khách: 4.9/5.0 sao.
- Địa phương: Hà Nam (Miền Bắc).
- Đặc trưng nổi bật: địa phương, độc đáo, khám phá.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Hà Nam, Việt Nam', 0),
(17, 2, N'Hang Luồn', 'https://www.dulichhalong.net/wp-content/uploads/Hang-Luon-Halong.jpg', N'Hang Luồn, nằm trong khu di tích Hạ Long, Quảng Ninh, nổi tiếng với hệ thống hang động kỳ vĩ. Du khách có thể chèo thuyền vào hang, khám phá vẻ đẹp hoang sơ của thiên nhiên.', N'Hang Luồn, nằm trong khu di tích Hạ Long, Quảng Ninh, nổi tiếng với hệ thống hang động kỳ vĩ. Du khách có thể chèo thuyền vào hang, khám phá vẻ đẹp hoang sơ của thiên nhiên.

- Đánh giá từ du khách: 4.1/5.0 sao.
- Địa phương: Hà Nam (Miền Bắc).
- Đặc trưng nổi bật: thiên nhiên, du lịch, hòa bình.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Hà Nam, Việt Nam', 0),
(17, 2, N'Đền Lảnh Giang', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRC0tZbj_KAypbee0hvzuXUKlPNYZrhTvMsCQ&s', N'Đền Lảnh Giang (Hưng Yên) là di tích lịch sử thờ các bậc vua hùng, mang đậm giá trị văn hóa và lịch sử. Đây là một điểm du lịch tâm linh nổi bật tại miền Bắc.', N'Đền Lảnh Giang (Hưng Yên) là di tích lịch sử thờ các bậc vua hùng, mang đậm giá trị văn hóa và lịch sử. Đây là một điểm du lịch tâm linh nổi bật tại miền Bắc.

- Đánh giá từ du khách: 3.1/5.0 sao.
- Địa phương: Hà Nam (Miền Bắc).
- Đặc trưng nổi bật: cảnh quan, địa danh, nổi bật.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Hà Nam, Việt Nam', 0),
(17, 2, N'Làng Vũ Đại', 'https://baogiaothong.mediacdn.vn/upload/images/2019-3/article_img/2019-09-12/ngo-i-nha-ba-kie-n-gio-tro-tha-nh-mo-t-die-m-tham-quan-mie-n-phi-cho-du-kha-ch--1568293960-width914height486.jpg', N'Làng Vũ Đại (Hà Nam) nổi tiếng nhờ sự gắn kết với tác phẩm "Chí Phèo" của nhà văn Nam Cao. Nơi đây có những ngôi nhà cổ, là điểm du lịch văn hóa, nơi lưu giữ nét đẹp văn hóa truyền thống.', N'Làng Vũ Đại (Hà Nam) nổi tiếng nhờ sự gắn kết với tác phẩm "Chí Phèo" của nhà văn Nam Cao. Nơi đây có những ngôi nhà cổ, là điểm du lịch văn hóa, nơi lưu giữ nét đẹp văn hóa truyền thống.

- Đánh giá từ du khách: 4.6/5.0 sao.
- Địa phương: Hà Nam (Miền Bắc).
- Đặc trưng nổi bật: khám phá, thiên nhiên, thư giãn.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Hà Nam, Việt Nam', 0),
(18, 2, N'Lăng Chủ tịch Hồ Chí Minh', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRMHx0pkR_hUf4DaJq8ywbEqYONg2J014vbnw&s', N'Lăng Chủ tịch Hồ Chí Minh (Hà Nội) là nơi lưu giữ thi hài của Chủ tịch Hồ Chí Minh, trở thành biểu tượng của lòng tôn kính và biết ơn của nhân dân Việt Nam.', N'Lăng Chủ tịch Hồ Chí Minh (Hà Nội) là nơi lưu giữ thi hài của Chủ tịch Hồ Chí Minh, trở thành biểu tượng của lòng tôn kính và biết ơn của nhân dân Việt Nam.

- Đánh giá từ du khách: 4.2/5.0 sao.
- Địa phương: Hà Nội (Miền Bắc).
- Đặc trưng nổi bật: du lịch, thiên nhiên, cảnh đẹp.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Hà Nội, Việt Nam', 0),
(18, 2, N'Hồ Gươm', 'https://images.vietnamtourism.gov.vn/vn/images/2021/ho_guom.jpg', N'Hồ Gươm (Hà Nội) là trung tâm của thủ đô, nổi bật với Tháp Rùa và cầu Thê Húc. Đây là điểm du lịch hấp dẫn, nơi người dân thư giãn và là biểu tượng của Hà Nội.', N'Hồ Gươm (Hà Nội) là trung tâm của thủ đô, nổi bật với Tháp Rùa và cầu Thê Húc. Đây là điểm du lịch hấp dẫn, nơi người dân thư giãn và là biểu tượng của Hà Nội.

- Đánh giá từ du khách: 3.2/5.0 sao.
- Địa phương: Hà Nội (Miền Bắc).
- Đặc trưng nổi bật: lịch sử, văn hóa, khám phá.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Hà Nội, Việt Nam', 0),
(18, 2, N'Văn Miếu - Quốc Tử Giám', 'https://honglam.vn/pic/general/images/van-mieu-quoc-tu-giam%20(5).png', N'Văn Miếu - Quốc Tử Giám (Hà Nội) là một di tích lịch sử và văn hóa, nơi thờ Khổng Tử và là trường đại học đầu tiên của Việt Nam. Đây là điểm tham quan giáo dục và văn hóa.', N'Văn Miếu - Quốc Tử Giám (Hà Nội) là một di tích lịch sử và văn hóa, nơi thờ Khổng Tử và là trường đại học đầu tiên của Việt Nam. Đây là điểm tham quan giáo dục và văn hóa.

- Đánh giá từ du khách: 3.1/5.0 sao.
- Địa phương: Hà Nội (Miền Bắc).
- Đặc trưng nổi bật: địa danh nổi tiếng, biểu tượng.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Hà Nội, Việt Nam', 0),
(18, 2, N'Hoàng thành Thăng Long', 'https://hoangthanhthanglong.vn/wp-content/uploads/2023/05/hoangthanh.jpg', N'Hoàng Thành Thăng Long (Hà Nội) là di tích lịch sử quan trọng của Việt Nam, từng là trung tâm quyền lực của nhiều triều đại. Di tích này mang đậm dấu ấn lịch sử và văn hóa dân tộc.', N'Hoàng Thành Thăng Long (Hà Nội) là di tích lịch sử quan trọng của Việt Nam, từng là trung tâm quyền lực của nhiều triều đại. Di tích này mang đậm dấu ấn lịch sử và văn hóa dân tộc.

- Đánh giá từ du khách: 3.6/5.0 sao.
- Địa phương: Hà Nội (Miền Bắc).
- Đặc trưng nổi bật: thư giãn, yên bình, du lịch sinh thái.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Hà Nội, Việt Nam', 0),
(18, 2, N'Cầu Long Biên', 'https://i2.ex-cdn.com/crystalbay.com/files/content/2024/09/12/cau-long-bien-1-1709.jpg', N'Cầu Long Biên (Hà Nội) là một trong những cây cầu lâu đời nhất, mang đậm giá trị lịch sử. Cầu nối liền hai bờ sông Hồng và là biểu tượng của thủ đô.', N'Cầu Long Biên (Hà Nội) là một trong những cây cầu lâu đời nhất, mang đậm giá trị lịch sử. Cầu nối liền hai bờ sông Hồng và là biểu tượng của thủ đô.

- Đánh giá từ du khách: 3.5/5.0 sao.
- Địa phương: Hà Nội (Miền Bắc).
- Đặc trưng nổi bật: bảo tồn, động vật, thực vật.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Hà Nội, Việt Nam', 0),
(19, 2, N'Ngã ba Đồng Lộc', 'https://lh5.googleusercontent.com/proxy/sF7ugItIUxhPD4gRthgCfsONGinLrN4hEqo_HzazT8C3WqdNtM-xAkxSX-huljbHsrCQLUpdXEgl5zs6Ne7fTaq__2Y', N'Ngã ba Đồng Lộc (Hà Tĩnh) là di tích lịch sử nổi tiếng gắn liền với cuộc kháng chiến chống Mỹ. Nơi đây là nơi tưởng niệm các liệt sĩ hy sinh trong chiến tranh.', N'Ngã ba Đồng Lộc (Hà Tĩnh) là di tích lịch sử nổi tiếng gắn liền với cuộc kháng chiến chống Mỹ. Nơi đây là nơi tưởng niệm các liệt sĩ hy sinh trong chiến tranh.

- Đánh giá từ du khách: 4.4/5.0 sao.
- Địa phương: Hà Tĩnh (Miền Trung).
- Đặc trưng nổi bật: di sản, lịch sử, văn hóa.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Hà Tĩnh, Việt Nam', 0),
(19, 2, N'Chùa Hương Tích', 'https://static.kinhtedothi.vn/images/upload/2021/12/20/7a462a22-c4d4-492f-b92a-c83c57c2e93d.jpg', N'Ngã ba Đồng Lộc (Hà Tĩnh) là di tích lịch sử nổi tiếng gắn liền với cuộc kháng chiến chống Mỹ. Nơi đây là nơi tưởng niệm các liệt sĩ hy sinh trong chiến tranh.', N'Ngã ba Đồng Lộc (Hà Tĩnh) là di tích lịch sử nổi tiếng gắn liền với cuộc kháng chiến chống Mỹ. Nơi đây là nơi tưởng niệm các liệt sĩ hy sinh trong chiến tranh.

- Đánh giá từ du khách: 3.9/5.0 sao.
- Địa phương: Hà Tĩnh (Miền Trung).
- Đặc trưng nổi bật: địa phương, độc đáo, khám phá.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Hà Tĩnh, Việt Nam', 0),
(19, 1, N'Biển Thiên Cầm', 'https://thiencam.net/wp-content/uploads/2017/04/thien-cam-ha-tinh.jpg', N'Biển Thiên Cầm (Hà Tĩnh) là bãi biển xinh đẹp với bãi cát dài và nước biển trong xanh, nơi du khách có thể thư giãn và tham gia các hoạt động thể thao biển.', N'Biển Thiên Cầm (Hà Tĩnh) là bãi biển xinh đẹp với bãi cát dài và nước biển trong xanh, nơi du khách có thể thư giãn và tham gia các hoạt động thể thao biển.

- Đánh giá từ du khách: 3.2/5.0 sao.
- Địa phương: Hà Tĩnh (Miền Trung).
- Đặc trưng nổi bật: thiên nhiên, du lịch, hòa bình.', N'Mở cửa tự do cả ngày', N'Miễn phí tham quan', N'Tỉnh/Thành phố Hà Tĩnh, Việt Nam', 0),
(19, 2, N'Khu di tích Nguyễn Du', 'https://bizweb.dktcdn.net/100/467/540/files/5e51f1b2-2e3d-495d-ba66-b2fc90acdf3f-c2174aa5-b9f4-484f-9089-1e386f3d8ff1.jpg?v=1695609583388', N'Khu di tích Nguyễn Du (Hà Tĩnh) là nơi tưởng niệm đại thi hào Nguyễn Du, tác giả của "Truyện Kiều". Di tích này giữ gìn những giá trị văn hóa, lịch sử về cuộc đời và sự nghiệp của ông.', N'Khu di tích Nguyễn Du (Hà Tĩnh) là nơi tưởng niệm đại thi hào Nguyễn Du, tác giả của "Truyện Kiều". Di tích này giữ gìn những giá trị văn hóa, lịch sử về cuộc đời và sự nghiệp của ông.

- Đánh giá từ du khách: 4.9/5.0 sao.
- Địa phương: Hà Tĩnh (Miền Trung).
- Đặc trưng nổi bật: cảnh quan, địa danh, nổi bật.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Hà Tĩnh, Việt Nam', 0),
(19, 2, N'Đèo Ngang', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSYlUKMe1H2ET_dO5xzAeo6GyQ6R07Ci3huow&s', N'Đèo Ngang (Quảng Bình) là một trong những con đèo đẹp nhất Việt Nam, nối liền hai tỉnh Quảng Bình và Hà Tĩnh. Đèo có cảnh quan hùng vĩ và thơ mộng.', N'Đèo Ngang (Quảng Bình) là một trong những con đèo đẹp nhất Việt Nam, nối liền hai tỉnh Quảng Bình và Hà Tĩnh. Đèo có cảnh quan hùng vĩ và thơ mộng.

- Đánh giá từ du khách: 4.3/5.0 sao.
- Địa phương: Hà Tĩnh (Miền Trung).
- Đặc trưng nổi bật: khám phá, thiên nhiên, thư giãn.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Hà Tĩnh, Việt Nam', 0),
(22, 2, N'Đảo Cò Chi Lăng Nam', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRpzhFtGutS_W02Fr-0hiSq89Y7JzA_vKdnSA&s', N'Đảo Cò Chi Lăng Nam (Hải Dương) là một khu vực bảo tồn thiên nhiên nổi bật với hàng nghìn con cò sinh sống. Đây là địa điểm du lịch sinh thái lý tưởng, với không gian yên bình và cảnh quan tuyệt đẹp.', N'Đảo Cò Chi Lăng Nam (Hải Dương) là một khu vực bảo tồn thiên nhiên nổi bật với hàng nghìn con cò sinh sống. Đây là địa điểm du lịch sinh thái lý tưởng, với không gian yên bình và cảnh quan tuyệt đẹp.

- Đánh giá từ du khách: 3.3/5.0 sao.
- Địa phương: Hải Dương (Miền Bắc).
- Đặc trưng nổi bật: du lịch, thiên nhiên, cảnh đẹp.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Hải Dương, Việt Nam', 0),
(22, 2, N'Chùa Côn Sơn', 'https://consonkiepbac.org.vn/wp-content/uploads/2021/03/Cuu-pham-3.jpg', N'Chùa Côn Sơn (Hải Dương) là di tích lịch sử và văn hóa, nổi bật với kiến trúc cổ kính và không gian thanh tịnh. Nơi đây là một trong những địa điểm du lịch tâm linh nổi tiếng ở miền Bắc.', N'Chùa Côn Sơn (Hải Dương) là di tích lịch sử và văn hóa, nổi bật với kiến trúc cổ kính và không gian thanh tịnh. Nơi đây là một trong những địa điểm du lịch tâm linh nổi tiếng ở miền Bắc.

- Đánh giá từ du khách: 3.5/5.0 sao.
- Địa phương: Hải Dương (Miền Bắc).
- Đặc trưng nổi bật: lịch sử, văn hóa, khám phá.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Hải Dương, Việt Nam', 0),
(22, 3, N'Làng rối nước Thanh Hải', 'https://luhanhvietnam.com.vn/du-lich/vnt_upload/news/06_2021/lang-roi-nuoc-thanh-hai-sa.png', N'Làng rối nước Thanh Hải (Hải Dương) là nơi bảo tồn và phát triển nghệ thuật rối nước truyền thống. Du khách có thể thưởng thức những màn rối đặc sắc trong không gian văn hóa dân gian đậm đà.', N'Làng rối nước Thanh Hải (Hải Dương) là nơi bảo tồn và phát triển nghệ thuật rối nước truyền thống. Du khách có thể thưởng thức những màn rối đặc sắc trong không gian văn hóa dân gian đậm đà.

- Đánh giá từ du khách: 4.1/5.0 sao.
- Địa phương: Hải Dương (Miền Bắc).
- Đặc trưng nổi bật: địa danh nổi tiếng, biểu tượng.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Hải Dương, Việt Nam', 0),
(22, 2, N'Đền Kiếp Bạc', 'https://vietsensetravel.com/view/at_den-kiep-bac_910af4a7a9046696946822e976e0a962.jpg', N'Đền Kiếp Bạc (Hải Dương) là nơi thờ Hưng Đạo Đại Vương Trần Quốc Tuấn, người có công lớn trong chiến tranh chống Nguyên. Đền mang đậm giá trị lịch sử và văn hóa.', N'Đền Kiếp Bạc (Hải Dương) là nơi thờ Hưng Đạo Đại Vương Trần Quốc Tuấn, người có công lớn trong chiến tranh chống Nguyên. Đền mang đậm giá trị lịch sử và văn hóa.

- Đánh giá từ du khách: 3.1/5.0 sao.
- Địa phương: Hải Dương (Miền Bắc).
- Đặc trưng nổi bật: thư giãn, yên bình, du lịch sinh thái.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Hải Dương, Việt Nam', 0),
(22, 4, N'Chợ Đông Ngô Quyền', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR5VsYHUiMpVj0SqNQ-3n5vB7orjjCW2v9jzw&s', N'Chợ Đông Ngô Quyền (Hải Phòng) là chợ truyền thống nổi tiếng với đa dạng mặt hàng và không khí tấp nập. Chợ là nơi giao thương của người dân địa phương và du khách.', N'Chợ Đông Ngô Quyền (Hải Phòng) là chợ truyền thống nổi tiếng với đa dạng mặt hàng và không khí tấp nập. Chợ là nơi giao thương của người dân địa phương và du khách.

- Đánh giá từ du khách: 3.5/5.0 sao.
- Địa phương: Hải Dương (Miền Bắc).
- Đặc trưng nổi bật: bảo tồn, động vật, thực vật.', N'Mở cửa tự do cả ngày', N'Miễn phí tham quan', N'Tỉnh/Thành phố Hải Dương, Việt Nam', 0),
(23, 2, N'Đồ Sơn', 'https://vietrapro.com/wp-content/uploads/2017/05/bai-bien-do-son-hai-phong.jpg', N'Đồ Sơn (Hải Phòng) là một bãi biển đẹp nổi tiếng với những dãy núi và biển xanh. Đây là khu du lịch biển với các hoạt động thể thao nước và thư giãn dưới ánh nắng.', N'Đồ Sơn (Hải Phòng) là một bãi biển đẹp nổi tiếng với những dãy núi và biển xanh. Đây là khu du lịch biển với các hoạt động thể thao nước và thư giãn dưới ánh nắng.

- Đánh giá từ du khách: 3.5/5.0 sao.
- Địa phương: Hải Phòng (Miền Bắc).
- Đặc trưng nổi bật: di sản, lịch sử, văn hóa.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Hải Phòng, Việt Nam', 0),
(23, 2, N'Cát Bà', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR3GEramqChIIWX08m0x2Cq_5N26odngXetIA&s', N'Cát Bà (Hải Phòng) là hòn đảo nổi tiếng với bãi biển tuyệt đẹp và hệ sinh thái đa dạng. Nơi đây là một điểm đến lý tưởng cho những ai yêu thích du lịch sinh thái và biển.', N'Cát Bà (Hải Phòng) là hòn đảo nổi tiếng với bãi biển tuyệt đẹp và hệ sinh thái đa dạng. Nơi đây là một điểm đến lý tưởng cho những ai yêu thích du lịch sinh thái và biển.

- Đánh giá từ du khách: 4.8/5.0 sao.
- Địa phương: Hải Phòng (Miền Bắc).
- Đặc trưng nổi bật: địa phương, độc đáo, khám phá.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Hải Phòng, Việt Nam', 0),
(23, 2, N'Bến Nghiêng - Bến K15', 'https://image.vietgoing.com/editor/image_czc1638431389.jpg', N'Bến Nghiêng (Bến K15) (Quảng Ninh) là một bến cảng nổi tiếng, gắn liền với lịch sử chiến tranh. Đây là một trong những điểm di tích lịch sử quan trọng của miền Bắc.', N'Bến Nghiêng (Bến K15) (Quảng Ninh) là một bến cảng nổi tiếng, gắn liền với lịch sử chiến tranh. Đây là một trong những điểm di tích lịch sử quan trọng của miền Bắc.

- Đánh giá từ du khách: 4.1/5.0 sao.
- Địa phương: Hải Phòng (Miền Bắc).
- Đặc trưng nổi bật: thiên nhiên, du lịch, hòa bình.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Hải Phòng, Việt Nam', 0),
(23, 2, N'Hải đăng Hòn Dấu', 'https://ticotravel.com.vn/wp-content/uploads/2022/05/Hai-dang-Hon-Dau-2.jpg', N'Hải đăng Hòn Dấu (Hải Phòng) là ngọn hải đăng cổ kính, nằm trên đảo Hòn Dấu. Đây là một trong những ngọn hải đăng quan trọng ở khu vực vịnh Bắc Bộ.', N'Hải đăng Hòn Dấu (Hải Phòng) là ngọn hải đăng cổ kính, nằm trên đảo Hòn Dấu. Đây là một trong những ngọn hải đăng quan trọng ở khu vực vịnh Bắc Bộ.

- Đánh giá từ du khách: 4.0/5.0 sao.
- Địa phương: Hải Phòng (Miền Bắc).
- Đặc trưng nổi bật: cảnh quan, địa danh, nổi bật.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Hải Phòng, Việt Nam', 0),
(23, 2, N'Cầu Hoàng Văn Thụ', 'https://imagev3.dantocmiennui.vn/w1000/Uploaded/2024/ngotzz/2022_08_25/cauhoangvanthu2.jpeg', N'Cầu Hoàng Văn Thụ (Hải Phòng) là một cây cầu huyết mạch nối liền các khu vực trong thành phố. Cầu nổi bật với kiến trúc hiện đại và là điểm đến tham quan chính của du khách.', N'Cầu Hoàng Văn Thụ (Hải Phòng) là một cây cầu huyết mạch nối liền các khu vực trong thành phố. Cầu nổi bật với kiến trúc hiện đại và là điểm đến tham quan chính của du khách.

- Đánh giá từ du khách: 3.3/5.0 sao.
- Địa phương: Hải Phòng (Miền Bắc).
- Đặc trưng nổi bật: khám phá, thiên nhiên, thư giãn.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Hải Phòng, Việt Nam', 0);
GO
INSERT INTO TouristSpots (location_id, category_id, spot_name, thumbnail_url, short_summary, detailed_article, opening_hours, ticket_price_info, address_detail, is_featured) VALUES
(24, 3, N'Khu du lịch Lung Ngọc Hoàng', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRCuDRxQuW4UyoIJKAcItE_ahWHE3_moYpOXg&s', N'Khu du lịch Lung Ngọc Hoàng (Hậu Giang) là khu bảo tồn thiên nhiên nổi bật với hệ sinh thái rừng ngập mặn. Đây là điểm đến lý tưởng cho những ai yêu thích du lịch sinh thái và nghiên cứu động thực vật.', N'Khu du lịch Lung Ngọc Hoàng (Hậu Giang) là khu bảo tồn thiên nhiên nổi bật với hệ sinh thái rừng ngập mặn. Đây là điểm đến lý tưởng cho những ai yêu thích du lịch sinh thái và nghiên cứu động thực vật.

- Đánh giá từ du khách: 5.0/5.0 sao.
- Địa phương: Hậu Giang (Miền Nam).
- Đặc trưng nổi bật: du lịch, thiên nhiên, cảnh đẹp.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Hậu Giang, Việt Nam', 1),
(24, 4, N'Chợ nổi Ngã Bảy', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTWb2p0D3meLtBculBebw-4Pea5g8O-zyvo1g&s', N'Chợ nổi Ngã Bảy (Hậu Giang) là một trong những chợ nổi nổi tiếng ở miền Tây. Du khách có thể trải nghiệm việc mua bán trên sông và khám phá nền văn hóa chợ nổi đặc sắc.', N'Chợ nổi Ngã Bảy (Hậu Giang) là một trong những chợ nổi nổi tiếng ở miền Tây. Du khách có thể trải nghiệm việc mua bán trên sông và khám phá nền văn hóa chợ nổi đặc sắc.

- Đánh giá từ du khách: 3.0/5.0 sao.
- Địa phương: Hậu Giang (Miền Nam).
- Đặc trưng nổi bật: lịch sử, văn hóa, khám phá.', N'Mở cửa tự do cả ngày', N'Miễn phí tham quan', N'Tỉnh/Thành phố Hậu Giang, Việt Nam', 0),
(24, 5, N'Công viên giải trí Vinpearl Hậu Giang', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTKcf2MdvR1tzFaSudJbTNbCmNy5Jxo-qQoIw&s', N'Công viên giải trí Vinpearl Hậu Giang là khu vui chơi giải trí hiện đại, với nhiều trò chơi hấp dẫn cho cả gia đình. Đây là điểm đến lý tưởng cho du khách tìm kiếm sự giải trí và thư giãn.', N'Công viên giải trí Vinpearl Hậu Giang là khu vui chơi giải trí hiện đại, với nhiều trò chơi hấp dẫn cho cả gia đình. Đây là điểm đến lý tưởng cho du khách tìm kiếm sự giải trí và thư giãn.

- Đánh giá từ du khách: 4.3/5.0 sao.
- Địa phương: Hậu Giang (Miền Nam).
- Đặc trưng nổi bật: địa danh nổi tiếng, biểu tượng.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Hậu Giang, Việt Nam', 0),
(24, 3, N'Khu du lịch Mùa Xuân', 'https://thamhiemmekong.com/wp-content/uploads/2025/06/khu-du-lich-mua-xuan3.jpg', N'Khu du lịch sinh thái Nông nghiệp Mùa Xuân (Hậu Giang) là khu rừng tràm và vườn chim tự nhiên trù phú. Du khách có thể đi xuồng ngắm đàn cò bay lượn trong không gian yên bình', N'Khu du lịch sinh thái Nông nghiệp Mùa Xuân (Hậu Giang) là khu rừng tràm và vườn chim tự nhiên trù phú. Du khách có thể đi xuồng ngắm đàn cò bay lượn trong không gian yên bình

- Đánh giá từ du khách: 4.5/5.0 sao.
- Địa phương: Hậu Giang (Miền Nam).
- Đặc trưng nổi bật: thư giãn, yên bình, du lịch sinh thái.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Hậu Giang, Việt Nam', 0),
(24, 3, N'Sông Cái Lớn', 'https://cdn.tuoitre.vn/thumb_w/480/2022/3/13/logo-dptrungnam7-1647141329088927871571.jpg', N'Sông Cái Lớn (Cà Mau) là con sông dài, chảy qua các tỉnh miền Tây. Nơi đây có hệ sinh thái phong phú và là điểm du lịch sinh thái nổi bật của vùng đồng bằng sông Cửu Long.', N'Sông Cái Lớn (Cà Mau) là con sông dài, chảy qua các tỉnh miền Tây. Nơi đây có hệ sinh thái phong phú và là điểm du lịch sinh thái nổi bật của vùng đồng bằng sông Cửu Long.

- Đánh giá từ du khách: 3.2/5.0 sao.
- Địa phương: Hậu Giang (Miền Nam).
- Đặc trưng nổi bật: bảo tồn, động vật, thực vật.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Hậu Giang, Việt Nam', 0),
(20, 2, N'Thung Nai', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQYz1fmShZLDoqjX0N9o-8uDiP5fvlaUGP4Ow&s', N'Thung Nai (Hòa Bình) là khu du lịch nổi tiếng với cảnh sắc thiên nhiên hùng vĩ, bao gồm hồ nước rộng lớn và các dãy núi bao quanh. Nơi đây là địa điểm lý tưởng cho du khách yêu thích du lịch sinh thái và tham gia các hoạt động ngoài trời như chèo thuyền.', N'Thung Nai (Hòa Bình) là khu du lịch nổi tiếng với cảnh sắc thiên nhiên hùng vĩ, bao gồm hồ nước rộng lớn và các dãy núi bao quanh. Nơi đây là địa điểm lý tưởng cho du khách yêu thích du lịch sinh thái và tham gia các hoạt động ngoài trời như chèo thuyền.

- Đánh giá từ du khách: 4.7/5.0 sao.
- Địa phương: Hòa Bình (Miền Bắc).
- Đặc trưng nổi bật: di sản, lịch sử, văn hóa.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Hòa Bình, Việt Nam', 1),
(20, 2, N'Mai Châu', 'https://vcdn1-dulich.vnecdn.net/2022/04/12/du-lich-Mai-Chau-thang-07-mobi-5431-9625-1649760588.jpg?w=0&h=0&q=100&dpr=1&fit=crop&s=5cITecmks1K0MS75q6iQnQ', N'Mai Châu (Hòa Bình) là một thung lũng xinh đẹp, nổi tiếng với những ngôi nhà sàn và cảnh sắc thiên nhiên hoang sơ. Mai Châu thu hút du khách bởi không khí trong lành, cộng với nền văn hóa đặc sắc của đồng bào dân tộc Thái.', N'Mai Châu (Hòa Bình) là một thung lũng xinh đẹp, nổi tiếng với những ngôi nhà sàn và cảnh sắc thiên nhiên hoang sơ. Mai Châu thu hút du khách bởi không khí trong lành, cộng với nền văn hóa đặc sắc của đồng bào dân tộc Thái.

- Đánh giá từ du khách: 4.2/5.0 sao.
- Địa phương: Hòa Bình (Miền Bắc).
- Đặc trưng nổi bật: địa phương, độc đáo, khám phá.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Hòa Bình, Việt Nam', 0),
(20, 2, N'Động Đá Bạc', 'https://tour.dulichvietnam.com.vn/uploads/image/a-dia-danh-du-lich/dong-da-bac-1.jpg', N'Động Đá Bạc (Quảng Ninh) là một hang động tự nhiên nổi bật với những khối đá vôi kỳ lạ và vẻ đẹp huyền bí. Du khách có thể khám phá hệ thống thạch nhũ và các tạo hình đá độc đáo trong không gian yên tĩnh của động.', N'Động Đá Bạc (Quảng Ninh) là một hang động tự nhiên nổi bật với những khối đá vôi kỳ lạ và vẻ đẹp huyền bí. Du khách có thể khám phá hệ thống thạch nhũ và các tạo hình đá độc đáo trong không gian yên tĩnh của động.

- Đánh giá từ du khách: 3.9/5.0 sao.
- Địa phương: Hòa Bình (Miền Bắc).
- Đặc trưng nổi bật: thiên nhiên, du lịch, hòa bình.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Hòa Bình, Việt Nam', 0),
(20, 2, N'Cửu thác Tú Sơn', 'https://dulichbennghe.cdn.vccloud.vn/wp-content/uploads/2020/03/du-lich-ben-nghe-cuu-thac-tu-son.jpg', N'Cửu thác Tú Sơn (Hà Giang) là một hệ thống 9 thác nước lớn nhỏ nằm giữa thiên nhiên hoang sơ. Đây là điểm đến lý tưởng cho những ai yêu thích khám phá và tìm hiểu các thác nước giữa không gian núi rừng.', N'Cửu thác Tú Sơn (Hà Giang) là một hệ thống 9 thác nước lớn nhỏ nằm giữa thiên nhiên hoang sơ. Đây là điểm đến lý tưởng cho những ai yêu thích khám phá và tìm hiểu các thác nước giữa không gian núi rừng.

- Đánh giá từ du khách: 3.2/5.0 sao.
- Địa phương: Hòa Bình (Miền Bắc).
- Đặc trưng nổi bật: cảnh quan, địa danh, nổi bật.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Hòa Bình, Việt Nam', 0),
(20, 2, N'Đền Thác Bờ', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcShxh5UJa4Rwa6DjOg-8EmOofNkwvzf9QuAQA&s', N'Đền Thác Bờ (Hòa Bình) là một di tích lịch sử, thờ nữ tướng Cao Thị Lịch. Đền nằm gần thác Bờ, có khung cảnh huyền bí và là nơi linh thiêng, thu hút du khách đến tham quan và cầu nguyện.', N'Đền Thác Bờ (Hòa Bình) là một di tích lịch sử, thờ nữ tướng Cao Thị Lịch. Đền nằm gần thác Bờ, có khung cảnh huyền bí và là nơi linh thiêng, thu hút du khách đến tham quan và cầu nguyện.

- Đánh giá từ du khách: 4.4/5.0 sao.
- Địa phương: Hòa Bình (Miền Bắc).
- Đặc trưng nổi bật: khám phá, thiên nhiên, thư giãn.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Hòa Bình, Việt Nam', 0),
(21, 2, N'Phố Hiến', 'https://media.thanhtra.com.vn/public/data/images/0/2022/02/19/travan/pho%CC%82%CC%81-hie%CC%82%CC%81n-1.jpeg', N'Phố Hiến (Hưng Yên) là một khu phố cổ nổi tiếng với những công trình kiến trúc mang đậm dấu ấn lịch sử. Đây là một điểm đến hấp dẫn cho du khách muốn tìm hiểu về lịch sử, văn hóa và thưởng thức ẩm thực địa phương.', N'Phố Hiến (Hưng Yên) là một khu phố cổ nổi tiếng với những công trình kiến trúc mang đậm dấu ấn lịch sử. Đây là một điểm đến hấp dẫn cho du khách muốn tìm hiểu về lịch sử, văn hóa và thưởng thức ẩm thực địa phương.

- Đánh giá từ du khách: 4.0/5.0 sao.
- Địa phương: Hưng Yên (Miền Bắc).
- Đặc trưng nổi bật: du lịch, thiên nhiên, cảnh đẹp.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Hưng Yên, Việt Nam', 0),
(21, 2, N'Chùa Chuông', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTN_eID3pJlJkMN1b66P0GMq8yYTTUBj05Y6w&s', N'Chùa Chuông (Hà Nội) là một ngôi chùa cổ có kiến trúc độc đáo, nằm trong khuôn viên rộng rãi, thanh tịnh. Đây là một địa điểm hành hương nổi tiếng, thu hút đông đảo phật tử và du khách đến tham quan.', N'Chùa Chuông (Hà Nội) là một ngôi chùa cổ có kiến trúc độc đáo, nằm trong khuôn viên rộng rãi, thanh tịnh. Đây là một địa điểm hành hương nổi tiếng, thu hút đông đảo phật tử và du khách đến tham quan.

- Đánh giá từ du khách: 4.3/5.0 sao.
- Địa phương: Hưng Yên (Miền Bắc).
- Đặc trưng nổi bật: lịch sử, văn hóa, khám phá.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Hưng Yên, Việt Nam', 0),
(21, 4, N'Làng nghề đúc đồng Lộng Thượng', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSZBAnp--Ji_JlUPtWDWROIXwNRBCdT5cjONQ&s', N'Làng nghề đúc đồng Lộng Thượng (Hà Nội) nổi tiếng với nghề đúc đồng truyền thống từ lâu đời. Du khách có thể tham quan quy trình sản xuất các sản phẩm đồng thủ công mỹ nghệ và tìm hiểu về lịch sử làng nghề.', N'Làng nghề đúc đồng Lộng Thượng (Hà Nội) nổi tiếng với nghề đúc đồng truyền thống từ lâu đời. Du khách có thể tham quan quy trình sản xuất các sản phẩm đồng thủ công mỹ nghệ và tìm hiểu về lịch sử làng nghề.

- Đánh giá từ du khách: 4.7/5.0 sao.
- Địa phương: Hưng Yên (Miền Bắc).
- Đặc trưng nổi bật: địa danh nổi tiếng, biểu tượng.', N'Mở cửa tự do cả ngày', N'Miễn phí tham quan', N'Tỉnh/Thành phố Hưng Yên, Việt Nam', 0),
(21, 2, N'Đền Phù Ủng', 'https://s-aicmscdn.vietnamhoinhap.vn/vnhn-media/20/1/26/img_2020-01-26_1580004165.jpg', N'Đền Phù Ủng (Hưng Yên) là di tích lịch sử, thờ Đức thánh Phù Ủng, người có công giúp vua Hùng trong các cuộc chiến. Đền nằm trong khuôn viên rộng lớn, với không gian thanh tịnh và linh thiêng.', N'Đền Phù Ủng (Hưng Yên) là di tích lịch sử, thờ Đức thánh Phù Ủng, người có công giúp vua Hùng trong các cuộc chiến. Đền nằm trong khuôn viên rộng lớn, với không gian thanh tịnh và linh thiêng.

- Đánh giá từ du khách: 4.6/5.0 sao.
- Địa phương: Hưng Yên (Miền Bắc).
- Đặc trưng nổi bật: thư giãn, yên bình, du lịch sinh thái.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Hưng Yên, Việt Nam', 0),
(21, 2, N'Đình làng Nôm', 'https://imagev3.vietnamplus.vn/w1000/Uploaded/2024/qfsqy/2022_11_04/dinh_lang_nom.JPG.webp', N'Đình làng Nôm (Hưng Yên) là một di tích văn hóa đặc sắc, nổi bật với kiến trúc cổ truyền và các hoạt động lễ hội dân gian. Đây là điểm đến thu hút du khách khám phá những giá trị văn hóa truyền thống.', N'Đình làng Nôm (Hưng Yên) là một di tích văn hóa đặc sắc, nổi bật với kiến trúc cổ truyền và các hoạt động lễ hội dân gian. Đây là điểm đến thu hút du khách khám phá những giá trị văn hóa truyền thống.

- Đánh giá từ du khách: 3.9/5.0 sao.
- Địa phương: Hưng Yên (Miền Bắc).
- Đặc trưng nổi bật: bảo tồn, động vật, thực vật.', N'07:00 - 18:00 hàng ngày', N'Từ $2.00 - $25.00 / khách (tùy dịch vụ)', N'Tỉnh/Thành phố Hưng Yên, Việt Nam', 0);
GO

-- 5. DỮ LIỆU KHÁCH SẠN / RESORT / NHÀ HÀNG TRẢI ĐỀU 63 TỈNH THÀNH (ServiceProviders)
INSERT INTO ServiceProviders (location_id, service_type, provider_name, star_rating, address, phone, website, min_price, max_price, short_intro, detailed_description, amenities, check_in_out_policy, thumbnail_url, is_active) VALUES
(1, 'Hotel', N'Victoria Chau Doc Hotel', 4, N'Số 1 Lê Lợi, TP. Châu Đốc, An Giang', '02963865010', NULL, 85.00, 190.00, N'Khách sạn di sản kiến trúc Pháp bên ngã ba sông Hậu.', N'Victoria Chau Doc Hotel tọa lạc tại Số 1 Lê Lợi, TP. Châu Đốc, An Giang, là điểm dừng chân lý tưởng khi du lịch An Giang. Khách sạn di sản kiến trúc Pháp bên ngã ba sông Hậu. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 4 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://s.net.vn/PSFP', 1),
(1, 'Resort', N'Victoria Nui Sam Lodge', 4, N'Vĩnh Đông 1, Núi Sam, Châu Đốc, An Giang', '02963575888', NULL, 95.00, 210.00, N'Khu nghỉ dưỡng trên sườn Núi Sam với hồ bơi vô cực ngắm toàn cảnh đồng bằng.', N'Victoria Nui Sam Lodge tọa lạc tại Vĩnh Đông 1, Núi Sam, Châu Đốc, An Giang, là điểm dừng chân lý tưởng khi du lịch An Giang. Khu nghỉ dưỡng trên sườn Núi Sam với hồ bơi vô cực ngắm toàn cảnh đồng bằng. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 4 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://s.net.vn/PSFP', 1),
(2, 'Resort', N'The Grand Ho Tram Strip Resort', 5, N'Phước Thuận, Xuyên Mộc, Bà Rịa - Vũng Tàu', '02543788888', NULL, 145.00, 420.00, N'Tổ hợp nghỉ dưỡng biển 5 sao đẳng cấp quốc tế tại Hồ Tràm.', N'The Grand Ho Tram Strip Resort tọa lạc tại Phước Thuận, Xuyên Mộc, Bà Rịa - Vũng Tàu, là điểm dừng chân lý tưởng khi du lịch Bà Rịa - Vũng Tàu. Tổ hợp nghỉ dưỡng biển 5 sao đẳng cấp quốc tế tại Hồ Tràm. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQK5hQDfkci2z3IWc-qBxtVU6KPcIMwYRc7lQ&s', 1),
(2, 'Hotel', N'The Imperial Vung Tau Hotel', 5, N'159 Thùy Vân, Thắng Tam, TP. Vũng Tàu', '02543628888', NULL, 110.00, 290.00, N'Khách sạn 5 sao phong cách Victoria cổ điển ngay Bãi Sau Vũng Tàu.', N'The Imperial Vung Tau Hotel tọa lạc tại 159 Thùy Vân, Thắng Tam, TP. Vũng Tàu, là điểm dừng chân lý tưởng khi du lịch Bà Rịa - Vũng Tàu. Khách sạn 5 sao phong cách Victoria cổ điển ngay Bãi Sau Vũng Tàu. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQK5hQDfkci2z3IWc-qBxtVU6KPcIMwYRc7lQ&s', 1),
(2, 'Resort', N'Six Senses Con Dao', 5, N'Bãi Đất Dốc, Huyện Côn Đảo, Bà Rịa - Vũng Tàu', '02543831222', NULL, 550.00, 1200.00, N'Khu nghỉ dưỡng sinh thái biệt lập sang trọng bậc nhất Côn Đảo.', N'Six Senses Con Dao tọa lạc tại Bãi Đất Dốc, Huyện Côn Đảo, Bà Rịa - Vũng Tàu, là điểm dừng chân lý tưởng khi du lịch Bà Rịa - Vũng Tàu. Khu nghỉ dưỡng sinh thái biệt lập sang trọng bậc nhất Côn Đảo. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQK5hQDfkci2z3IWc-qBxtVU6KPcIMwYRc7lQ&s', 1),
(3, 'Hotel', N'Becamex Hotel New City', 4, N'Đường Hùng Vương, TP. Mới Bình Dương', '02743801118', NULL, 55.00, 130.00, N'Khách sạn hiện đại ngay trung tâm Thành phố Mới Bình Dương.', N'Becamex Hotel New City tọa lạc tại Đường Hùng Vương, TP. Mới Bình Dương, là điểm dừng chân lý tưởng khi du lịch Bình Dương. Khách sạn hiện đại ngay trung tâm Thành phố Mới Bình Dương. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 4 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://bizweb.dktcdn.net/100/405/413/articles/ngoi-chua-tay-tang-thu-dau-mot-binh-duong.jpg?v=1695654021547', 1),
(3, 'Resort', N'An Lam Retreats Saigon River', 5, N'21/4 Trung Street, Thuận An, Bình Dương', '02743785555', NULL, 220.00, 480.00, N'Khu nghỉ dưỡng xanh ven sông Sài Gòn cách trung tâm TP.HCM chỉ 25 phút.', N'An Lam Retreats Saigon River tọa lạc tại 21/4 Trung Street, Thuận An, Bình Dương, là điểm dừng chân lý tưởng khi du lịch Bình Dương. Khu nghỉ dưỡng xanh ven sông Sài Gòn cách trung tâm TP.HCM chỉ 25 phút. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://bizweb.dktcdn.net/100/405/413/articles/ngoi-chua-tay-tang-thu-dau-mot-binh-duong.jpg?v=1695654021547', 1),
(4, 'Hotel', N'Bom Bo Hotel Dong Xoai', 3, N'Quốc lộ 14, Tân Phú, TP. Đồng Xoài, Bình Phước', '02713881999', NULL, 35.00, 80.00, N'Khách sạn trung tâm TP. Đồng Xoài thuận tiện khám phá Bù Lạch và Núi Bà Rá.', N'Bom Bo Hotel Dong Xoai tọa lạc tại Quốc lộ 14, Tân Phú, TP. Đồng Xoài, Bình Phước, là điểm dừng chân lý tưởng khi du lịch Bình Phước. Khách sạn trung tâm TP. Đồng Xoài thuận tiện khám phá Bù Lạch và Núi Bà Rá. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 3 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://media.baobinhphuoc.com.vn/upload/news/3_2021/b5_12320005032021.jpg', 1),
(5, 'Resort', N'Anantara Mui Ne Resort', 5, N'12A Nguyễn Đình Chiểu, Hàm Tiến, Phan Thiết, Bình Thuận', '02523741888', NULL, 160.00, 450.00, N'Khu nghỉ dưỡng 5 sao mang đậm nét văn hóa Việt bên bãi biển Mũi Né.', N'Anantara Mui Ne Resort tọa lạc tại 12A Nguyễn Đình Chiểu, Hàm Tiến, Phan Thiết, Bình Thuận, là điểm dừng chân lý tưởng khi du lịch Bình Thuận. Khu nghỉ dưỡng 5 sao mang đậm nét văn hóa Việt bên bãi biển Mũi Né. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRxa7SzvqYuT8ZjhCcm7N3DyjfMyTL3BdJUuw&s', 1),
(5, 'Resort', N'Centara Mirage Resort Mui Ne', 5, N'Huỳnh Thúc Kháng, Mũi Né, Phan Thiết, Bình Thuận', '02522222202', NULL, 115.00, 320.00, N'Khu nghỉ dưỡng phong cách Địa Trung Hải tích hợp công viên nước giải trí.', N'Centara Mirage Resort Mui Ne tọa lạc tại Huỳnh Thúc Kháng, Mũi Né, Phan Thiết, Bình Thuận, là điểm dừng chân lý tưởng khi du lịch Bình Thuận. Khu nghỉ dưỡng phong cách Địa Trung Hải tích hợp công viên nước giải trí. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRxa7SzvqYuT8ZjhCcm7N3DyjfMyTL3BdJUuw&s', 1),
(6, 'Resort', N'FLC Luxury Resort Quy Nhon', 5, N'Khu 4, Nhơn Lý - Bãi biển Cát Tiến, TP. Quy Nhơn, Bình Định', '02566288888', NULL, 135.00, 380.00, N'Quần thể nghỉ dưỡng biển 5 sao gần Eo Gió và Kỳ Co.', N'FLC Luxury Resort Quy Nhon tọa lạc tại Khu 4, Nhơn Lý - Bãi biển Cát Tiến, TP. Quy Nhơn, Bình Định, là điểm dừng chân lý tưởng khi du lịch Bình Định. Quần thể nghỉ dưỡng biển 5 sao gần Eo Gió và Kỳ Co. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://quynhontourist.com/wp-content/uploads/2019/01/kinh-nghiem-du-lich-quy-nhon-1-ngay-quy-nhon-tourist.jpg', 1),
(6, 'Hotel', N'Anya Premier Hotel Quy Nhon', 5, N'44 An Dương Vương, TP. Quy Nhơn, Bình Định', '02562222268', NULL, 75.00, 195.00, N'Khách sạn 5 sao hiện đại ngay trung tâm biển Quy Nhơn.', N'Anya Premier Hotel Quy Nhon tọa lạc tại 44 An Dương Vương, TP. Quy Nhơn, Bình Định, là điểm dừng chân lý tưởng khi du lịch Bình Định. Khách sạn 5 sao hiện đại ngay trung tâm biển Quy Nhơn. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://quynhontourist.com/wp-content/uploads/2019/01/kinh-nghiem-du-lich-quy-nhon-1-ngay-quy-nhon-tourist.jpg', 1),
(7, 'Hotel', N'Sai Gon Bac Lieu Hotel', 3, N'2-4-6 Hoàng Văn Thụ, Phường 3, TP. Bạc Liêu', '02913959666', NULL, 40.00, 95.00, N'Khách sạn trung tâm ngay cạnh khu Nhà Công Tử Bạc Liêu.', N'Sai Gon Bac Lieu Hotel tọa lạc tại 2-4-6 Hoàng Văn Thụ, Phường 3, TP. Bạc Liêu, là điểm dừng chân lý tưởng khi du lịch Bạc Liêu. Khách sạn trung tâm ngay cạnh khu Nhà Công Tử Bạc Liêu. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 3 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR3TOKOlNtvhExvWc2nlN8dZ6yeyH9KKd1kPw&s', 1),
(8, 'Hotel', N'Muong Thanh Grand Bac Giang Hotel', 4, N'Quảng trường 3/2, Hoàng Văn Thụ, TP. Bắc Giang', '02043525555', NULL, 50.00, 120.00, N'Khách sạn 4 sao tiêu chuẩn quốc tế tại trung tâm TP. Bắc Giang.', N'Muong Thanh Grand Bac Giang Hotel tọa lạc tại Quảng trường 3/2, Hoàng Văn Thụ, TP. Bắc Giang, là điểm dừng chân lý tưởng khi du lịch Bắc Giang. Khách sạn 4 sao tiêu chuẩn quốc tế tại trung tâm TP. Bắc Giang. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 4 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRS1BhO9oORxURb02dkvJIwVfm1Fy4TQFzJdg&s', 1),
(9, 'Resort', N'Ba Be Legend Hotel & Lodge', 3, N'Bản Pác Ngòi, Nam Mẫu, Ba Bể, Bắc Kạn', '02093894666', NULL, 42.00, 95.00, N'Khu lưu trú sinh thái view thẳng ra Hồ Ba Bể thơ mộng.', N'Ba Be Legend Hotel & Lodge tọa lạc tại Bản Pác Ngòi, Nam Mẫu, Ba Bể, Bắc Kạn, là điểm dừng chân lý tưởng khi du lịch Bắc Kạn. Khu lưu trú sinh thái view thẳng ra Hồ Ba Bể thơ mộng. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 3 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQrQ6YAFJJdX2oBI1bRf6xLlQoBezJNbvWUyw&s', 1),
(10, 'Hotel', N'Muong Thanh Luxury Bac Ninh Hotel', 5, N'395 Ngô Gia Tự, Tiền An, TP. Bắc Ninh', '02223665555', NULL, 65.00, 160.00, N'Khách sạn 5 sao sang trọng bậc nhất vùng Kinh Bắc.', N'Muong Thanh Luxury Bac Ninh Hotel tọa lạc tại 395 Ngô Gia Tự, Tiền An, TP. Bắc Ninh, là điểm dừng chân lý tưởng khi du lịch Bắc Ninh. Khách sạn 5 sao sang trọng bậc nhất vùng Kinh Bắc. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://owa.bestprice.vn/images/destinations/uploads/chua-phat-tich-600fc98393ec1.jpg', 1),
(11, 'Resort', N'Ben Tre Riverside Resort', 4, N'708 Nguyễn Văn Tư, Phường 7, TP. Bến Tre', '02753545454', NULL, 65.00, 150.00, N'Khu nghỉ dưỡng ven sông Hàm Luông đậm chất miệt vườn xứ Dừa.', N'Ben Tre Riverside Resort tọa lạc tại 708 Nguyễn Văn Tư, Phường 7, TP. Bến Tre, là điểm dừng chân lý tưởng khi du lịch Bến Tre. Khu nghỉ dưỡng ven sông Hàm Luông đậm chất miệt vườn xứ Dừa. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 4 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://gaohouse.vn/wp-content/uploads/2023/07/khu_du_lich_con_phung_de3cc60e04844e7da58abea32a4ddecd_grande.jpg', 1),
(12, 'Resort', N'Saigon Ban Gioc Resort', 4, N'Đàm Thủy, Trùng Khánh, Cao Bằng', '02063828222', NULL, 60.00, 145.00, N'Khu nghỉ dưỡng duy nhất nhìn thẳng ra Thác Bản Giốc hùng vĩ.', N'Saigon Ban Gioc Resort tọa lạc tại Đàm Thủy, Trùng Khánh, Cao Bằng, là điểm dừng chân lý tưởng khi du lịch Cao Bằng. Khu nghỉ dưỡng duy nhất nhìn thẳng ra Thác Bản Giốc hùng vĩ. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 4 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR8q5L6WXqDFFhtORzBnJg_oAuNoZL_HOk12A&s', 1),
(12, 'Hotel', N'Muong Thanh Luxury Cao Bang', 5, N'42 Kim Đồng, Hợp Giang, TP. Cao Bằng', '02063958888', NULL, 65.00, 155.00, N'Khách sạn 5 sao ngay trung tâm thành phố Cao Bằng.', N'Muong Thanh Luxury Cao Bang tọa lạc tại 42 Kim Đồng, Hợp Giang, TP. Cao Bằng, là điểm dừng chân lý tưởng khi du lịch Cao Bằng. Khách sạn 5 sao ngay trung tâm thành phố Cao Bằng. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR8q5L6WXqDFFhtORzBnJg_oAuNoZL_HOk12A&s', 1),
(13, 'Hotel', N'Muong Thanh Luxury Ca Mau Hotel', 5, N'Khu đô thị Tài Lộc, Phường 5, TP. Cà Mau', '02902228888', NULL, 60.00, 150.00, N'Khách sạn 5 sao đầu tiên tại vùng đất cực Nam Tổ quốc.', N'Muong Thanh Luxury Ca Mau Hotel tọa lạc tại Khu đô thị Tài Lộc, Phường 5, TP. Cà Mau, là điểm dừng chân lý tưởng khi du lịch Cà Mau. Khách sạn 5 sao đầu tiên tại vùng đất cực Nam Tổ quốc. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://diemdenantoan.sgtiepthi.vn/wp-content/uploads/2023/08/muicamau-9.jpg', 1),
(14, 'Resort', N'Azerai Can Tho Resort', 5, N'Cồn Ấu, Hưng Phú, Cái Răng, TP. Cần Thơ', '02923627888', NULL, 240.00, 580.00, N'Khu nghỉ dưỡng biệt lập trên Cồn Ấu giữa dòng sông Hậu.', N'Azerai Can Tho Resort tọa lạc tại Cồn Ấu, Hưng Phú, Cái Răng, TP. Cần Thơ, là điểm dừng chân lý tưởng khi du lịch Cần Thơ. Khu nghỉ dưỡng biệt lập trên Cồn Ấu giữa dòng sông Hậu. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://vemekong.com/wp-content/uploads/2021/04/can-tho-bridge-vietnam-7a-1024x576.jpg', 1),
(14, 'Hotel', N'Sheraton Can Tho Hotel', 5, N'209 Đường 30/4, Xuân Khánh, Ninh Kiều, TP. Cần Thơ', '02923761888', NULL, 95.00, 240.00, N'Khách sạn cao nhất vùng Đồng bằng sông Cửu Long với tầm nhìn toàn cảnh Bến Ninh Kiều.', N'Sheraton Can Tho Hotel tọa lạc tại 209 Đường 30/4, Xuân Khánh, Ninh Kiều, TP. Cần Thơ, là điểm dừng chân lý tưởng khi du lịch Cần Thơ. Khách sạn cao nhất vùng Đồng bằng sông Cửu Long với tầm nhìn toàn cảnh Bến Ninh Kiều. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://vemekong.com/wp-content/uploads/2021/04/can-tho-bridge-vietnam-7a-1024x576.jpg', 1),
(15, 'Hotel', N'Muong Thanh Grand Gia Lai Hotel', 4, N'537 Hùng Vương, Phù Đổng, TP. Pleiku, Gia Lai', '02693658888', NULL, 50.00, 125.00, N'Khách sạn 4 sao ngay trung tâm phố núi Pleiku.', N'Muong Thanh Grand Gia Lai Hotel tọa lạc tại 537 Hùng Vương, Phù Đổng, TP. Pleiku, Gia Lai, là điểm dừng chân lý tưởng khi du lịch Gia Lai. Khách sạn 4 sao ngay trung tâm phố núi Pleiku. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 4 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://sakos.vn/wp-content/uploads/2024/08/1-18.jpg', 1),
(16, 'Resort', N'Papiu Resort Ha Giang', 5, N'Xã Yên Định, Huyện Bắc Mê, Hà Giang', '02193841999', NULL, 320.00, 650.00, N'Khu nghỉ dưỡng độc bản giữa núi rừng Đông Bắc dành cho các cặp đôi.', N'Papiu Resort Ha Giang tọa lạc tại Xã Yên Định, Huyện Bắc Mê, Hà Giang, là điểm dừng chân lý tưởng khi du lịch Hà Giang. Khu nghỉ dưỡng độc bản giữa núi rừng Đông Bắc dành cho các cặp đôi. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSigfgZFV4EvIXqI5SCa9MfMv9bGaePC9_0VQ&s', 1),
(16, 'Resort', N'HMong Village Resort', 4, N'Khu Tráng Kìm, Đông Hà, Quản Bạ, Hà Giang', '02193836868', NULL, 85.00, 195.00, N'Khu nghỉ dưỡng văn hóa dân tộc Mông độc đáo trên cao nguyên đá Đồng Văn.', N'HMong Village Resort tọa lạc tại Khu Tráng Kìm, Đông Hà, Quản Bạ, Hà Giang, là điểm dừng chân lý tưởng khi du lịch Hà Giang. Khu nghỉ dưỡng văn hóa dân tộc Mông độc đáo trên cao nguyên đá Đồng Văn. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 4 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSigfgZFV4EvIXqI5SCa9MfMv9bGaePC9_0VQ&s', 1),
(17, 'Hotel', N'Melia Vinpearl Phu Ly', 5, N'60 Biên Hòa, Minh Khai, TP. Phủ Lý, Hà Nam', '02263522222', NULL, 75.00, 180.00, N'Khách sạn 5 sao cao cấp thuận tiện tham quan quần thể Chùa Tam Chúc.', N'Melia Vinpearl Phu Ly tọa lạc tại 60 Biên Hòa, Minh Khai, TP. Phủ Lý, Hà Nam, là điểm dừng chân lý tưởng khi du lịch Hà Nam. Khách sạn 5 sao cao cấp thuận tiện tham quan quần thể Chùa Tam Chúc. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://www.kynghidongduong.vn/images/product/img2/du-lich-chua-tam-chuc-kynghidongduong-004.jpg', 1),
(18, 'Hotel', N'Sofitel Legend Metropole Hanoi', 5, N'15 Ngô Quyền, Hoàn Kiếm, Hà Nội', '02438266919', NULL, 280.00, 750.00, N'Khách sạn biểu tượng lịch sử hơn 120 năm ngay trung tâm Thủ đô gần Hồ Gươm.', N'Sofitel Legend Metropole Hanoi tọa lạc tại 15 Ngô Quyền, Hoàn Kiếm, Hà Nội, là điểm dừng chân lý tưởng khi du lịch Hà Nội. Khách sạn biểu tượng lịch sử hơn 120 năm ngay trung tâm Thủ đô gần Hồ Gươm. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRMHx0pkR_hUf4DaJq8ywbEqYONg2J014vbnw&s', 1),
(18, 'Hotel', N'Lotte Hotel Hanoi', 5, N'54 Liễu Giai, Ba Đình, Hà Nội', '02433331000', NULL, 175.00, 420.00, N'Khách sạn 5 sao trên tòa tháp Lotte Center với tầm nhìn toàn cảnh Hà Nội.', N'Lotte Hotel Hanoi tọa lạc tại 54 Liễu Giai, Ba Đình, Hà Nội, là điểm dừng chân lý tưởng khi du lịch Hà Nội. Khách sạn 5 sao trên tòa tháp Lotte Center với tầm nhìn toàn cảnh Hà Nội. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRMHx0pkR_hUf4DaJq8ywbEqYONg2J014vbnw&s', 1),
(18, 'Restaurant', N'Cha Ca Thang Long Restaurant', 4, N'6B Đường Thành, Hoàn Kiếm, Hà Nội', '02438245115', NULL, 15.00, 45.00, N'Nhà hàng đặc sản Chả cá Lã Vọng truyền thống ngay phố cổ Hà Nội.', N'Cha Ca Thang Long Restaurant tọa lạc tại 6B Đường Thành, Hoàn Kiếm, Hà Nội, là điểm dừng chân lý tưởng khi du lịch Hà Nội. Nhà hàng đặc sản Chả cá Lã Vọng truyền thống ngay phố cổ Hà Nội. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 4 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Điều hòa, Phòng VIP, Thực đơn đặc sản địa phương, Bãi đỗ xe rộng, Wifi miễn phí', N'Giờ mở cửa: 09:00 - 22:00 hàng ngày. Hỗ trợ đặt bàn đoàn trước.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRMHx0pkR_hUf4DaJq8ywbEqYONg2J014vbnw&s', 1),
(19, 'Hotel', N'Melia Vinpearl Ha Tinh', 5, N'Ngã tư Hà Huy Tập - Hàm Nghi, TP. Hà Tĩnh', '02393638888', NULL, 70.00, 175.00, N'Tòa tháp khách sạn 5 sao biểu tượng tại trung tâm tỉnh Hà Tĩnh.', N'Melia Vinpearl Ha Tinh tọa lạc tại Ngã tư Hà Huy Tập - Hàm Nghi, TP. Hà Tĩnh, là điểm dừng chân lý tưởng khi du lịch Hà Tĩnh. Tòa tháp khách sạn 5 sao biểu tượng tại trung tâm tỉnh Hà Tĩnh. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://lh5.googleusercontent.com/proxy/sF7ugItIUxhPD4gRthgCfsONGinLrN4hEqo_HzazT8C3WqdNtM-xAkxSX-huljbHsrCQLUpdXEgl5zs6Ne7fTaq__2Y', 1),
(19, 'Resort', N'Melia Vinpearl Cua Sot Beach Resort', 5, N'Xã Thịnh Lộc, Huyện Lộc Hà, Hà Tĩnh', '02393628888', NULL, 110.00, 290.00, N'Khu biệt thự nghỉ dưỡng ven biển Xuân Hải yên bình.', N'Melia Vinpearl Cua Sot Beach Resort tọa lạc tại Xã Thịnh Lộc, Huyện Lộc Hà, Hà Tĩnh, là điểm dừng chân lý tưởng khi du lịch Hà Tĩnh. Khu biệt thự nghỉ dưỡng ven biển Xuân Hải yên bình. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://lh5.googleusercontent.com/proxy/sF7ugItIUxhPD4gRthgCfsONGinLrN4hEqo_HzazT8C3WqdNtM-xAkxSX-huljbHsrCQLUpdXEgl5zs6Ne7fTaq__2Y', 1),
(20, 'Resort', N'Mai Chau Ecolodge', 4, N'Bản Nà Chiềng, Xã Nà Phòn, Mai Châu, Hòa Bình', '02183819888', NULL, 95.00, 220.00, N'Khu nghỉ dưỡng sinh thái trên ngọn đồi riêng giữa thung lũng Mai Châu.', N'Mai Chau Ecolodge tọa lạc tại Bản Nà Chiềng, Xã Nà Phòn, Mai Châu, Hòa Bình, là điểm dừng chân lý tưởng khi du lịch Hòa Bình. Khu nghỉ dưỡng sinh thái trên ngọn đồi riêng giữa thung lũng Mai Châu. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 4 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQYz1fmShZLDoqjX0N9o-8uDiP5fvlaUGP4Ow&s', 1),
(20, 'Resort', N'Serena Resort Kim Boi', 4, N'Khai Đồi, Sào Báy, Kim Bôi, Hòa Bình', '02186256666', NULL, 105.00, 250.00, N'Khu nghỉ dưỡng suối khoáng nóng tự nhiên nổi tiếng bậc nhất Hòa Bình.', N'Serena Resort Kim Boi tọa lạc tại Khai Đồi, Sào Báy, Kim Bôi, Hòa Bình, là điểm dừng chân lý tưởng khi du lịch Hòa Bình. Khu nghỉ dưỡng suối khoáng nóng tự nhiên nổi tiếng bậc nhất Hòa Bình. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 4 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQYz1fmShZLDoqjX0N9o-8uDiP5fvlaUGP4Ow&s', 1),
(21, 'Hotel', N'Sen Hotel Pho Hien', 3, N'Đường Nguyễn Văn Linh, TP. Hưng Yên', '02213863666', NULL, 38.00, 85.00, N'Khách sạn tiện nghi ngay trung tâm di tích Phố Hiến.', N'Sen Hotel Pho Hien tọa lạc tại Đường Nguyễn Văn Linh, TP. Hưng Yên, là điểm dừng chân lý tưởng khi du lịch Hưng Yên. Khách sạn tiện nghi ngay trung tâm di tích Phố Hiến. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 3 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://media.thanhtra.com.vn/public/data/images/0/2022/02/19/travan/pho%CC%82%CC%81-hie%CC%82%CC%81n-1.jpeg', 1),
(22, 'Hotel', N'Nam Cuong Hai Duong Hotel', 4, N'Số 1 Đại lộ Võ Nguyên Giáp, TP. Hải Dương', '02203894888', NULL, 55.00, 135.00, N'Khách sạn 4 sao sang trọng tại cửa ngõ TP. Hải Dương.', N'Nam Cuong Hai Duong Hotel tọa lạc tại Số 1 Đại lộ Võ Nguyên Giáp, TP. Hải Dương, là điểm dừng chân lý tưởng khi du lịch Hải Dương. Khách sạn 4 sao sang trọng tại cửa ngõ TP. Hải Dương. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 4 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRpzhFtGutS_W02Fr-0hiSq89Y7JzA_vKdnSA&s', 1),
(23, 'Resort', N'Flamingo Cat Ba Beach Resort', 5, N'Bãi biển Cát Cò 1 & 2, Cát Hải, Hải Phòng', '02253888686', NULL, 125.00, 340.00, N'Tổ hợp nghỉ dưỡng 5 sao hướng vịnh Lan Hạ tại đảo ngọc Cát Bà.', N'Flamingo Cat Ba Beach Resort tọa lạc tại Bãi biển Cát Cò 1 & 2, Cát Hải, Hải Phòng, là điểm dừng chân lý tưởng khi du lịch Hải Phòng. Tổ hợp nghỉ dưỡng 5 sao hướng vịnh Lan Hạ tại đảo ngọc Cát Bà. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://vietrapro.com/wp-content/uploads/2017/05/bai-bien-do-son-hai-phong.jpg', 1),
(23, 'Hotel', N'Mercure Hai Phong', 5, N'12 Lạch Tray, Ngô Quyền, TP. Hải Phòng', '02253240999', NULL, 85.00, 210.00, N'Khách sạn 5 sao phong cách hiện đại ngay trung tâm thành phố Cảng.', N'Mercure Hai Phong tọa lạc tại 12 Lạch Tray, Ngô Quyền, TP. Hải Phòng, là điểm dừng chân lý tưởng khi du lịch Hải Phòng. Khách sạn 5 sao phong cách hiện đại ngay trung tâm thành phố Cảng. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://vietrapro.com/wp-content/uploads/2017/05/bai-bien-do-son-hai-phong.jpg', 1),
(24, 'Hotel', N'Van Phat Hau Giang Hotel', 3, N'Khu vực 4, Phường 5, TP. Vị Thanh, Hậu Giang', '02933583999', NULL, 38.00, 90.00, N'Khách sạn trung tâm TP. Vị Thanh thuận tiện tham quan Lung Ngọc Hoàng.', N'Van Phat Hau Giang Hotel tọa lạc tại Khu vực 4, Phường 5, TP. Vị Thanh, Hậu Giang, là điểm dừng chân lý tưởng khi du lịch Hậu Giang. Khách sạn trung tâm TP. Vị Thanh thuận tiện tham quan Lung Ngọc Hoàng. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 3 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRCuDRxQuW4UyoIJKAcItE_ahWHE3_moYpOXg&s', 1),
(25, 'Resort', N'Vinpearl Resort Nha Trang', 5, N'Đảo Hòn Tre, Vĩnh Nguyên, TP. Nha Trang, Khánh Hòa', '02583598900', NULL, 150.00, 420.00, N'Khu nghỉ dưỡng 5 sao kiến trúc Indochine bên bãi biển riêng trên đảo Hòn Tre.', N'Vinpearl Resort Nha Trang tọa lạc tại Đảo Hòn Tre, Vĩnh Nguyên, TP. Nha Trang, Khánh Hòa, là điểm dừng chân lý tưởng khi du lịch Khánh Hòa. Khu nghỉ dưỡng 5 sao kiến trúc Indochine bên bãi biển riêng trên đảo Hòn Tre. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://www.uncovervietnam.com/wp-content/uploads/2021/06/bai-dai-beach-cam-ranh-vietnam.jpg', 1),
(25, 'Resort', N'Alma Resort Cam Ranh', 5, N'Bãi Dài, Cam Hải Đông, Cam Lâm, Khánh Hòa', '02583991666', NULL, 165.00, 450.00, N'Khu nghỉ dưỡng gia đình 5 sao sát Bãi Dài Cam Ranh với công viên nước riêng.', N'Alma Resort Cam Ranh tọa lạc tại Bãi Dài, Cam Hải Đông, Cam Lâm, Khánh Hòa, là điểm dừng chân lý tưởng khi du lịch Khánh Hòa. Khu nghỉ dưỡng gia đình 5 sao sát Bãi Dài Cam Ranh với công viên nước riêng. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://www.uncovervietnam.com/wp-content/uploads/2021/06/bai-dai-beach-cam-ranh-vietnam.jpg', 1),
(25, 'Hotel', N'InterContinental Nha Trang', 5, N'32-34 Trần Phú, Lộc Thọ, TP. Nha Trang, Khánh Hòa', '02583887777', NULL, 135.00, 350.00, N'Khách sạn 5 sao quốc tế nằm trên cung đường biển Trần Phú sầm uất.', N'InterContinental Nha Trang tọa lạc tại 32-34 Trần Phú, Lộc Thọ, TP. Nha Trang, Khánh Hòa, là điểm dừng chân lý tưởng khi du lịch Khánh Hòa. Khách sạn 5 sao quốc tế nằm trên cung đường biển Trần Phú sầm uất. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://www.uncovervietnam.com/wp-content/uploads/2021/06/bai-dai-beach-cam-ranh-vietnam.jpg', 1),
(26, 'Resort', N'JW Marriott Phu Quoc Emerald Bay Resort', 5, N'Bãi Khem, An Thới, TP. Phú Quốc, Kiên Giang', '02973779999', NULL, 320.00, 850.00, N'Kiệt tác nghỉ dưỡng 5 sao bên Bãi Khem Phú Quốc.', N'JW Marriott Phu Quoc Emerald Bay Resort tọa lạc tại Bãi Khem, An Thới, TP. Phú Quốc, Kiên Giang, là điểm dừng chân lý tưởng khi du lịch Kiên Giang. Kiệt tác nghỉ dưỡng 5 sao bên Bãi Khem Phú Quốc. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://vietnam.travel/sites/default/files/inline-images/du-lich-phu-quoc-thang-10-.jpeg', 1),
(26, 'Resort', N'Vinpearl Resort & Spa Phu Quoc', 5, N'Bãi Dài, Gành Dầu, TP. Phú Quốc, Kiên Giang', '02973550550', NULL, 140.00, 380.00, N'Khu nghỉ dưỡng 5 sao cạnh VinWonders và Grand World Phú Quốc.', N'Vinpearl Resort & Spa Phu Quoc tọa lạc tại Bãi Dài, Gành Dầu, TP. Phú Quốc, Kiên Giang, là điểm dừng chân lý tưởng khi du lịch Kiên Giang. Khu nghỉ dưỡng 5 sao cạnh VinWonders và Grand World Phú Quốc. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://vietnam.travel/sites/default/files/inline-images/du-lich-phu-quoc-thang-10-.jpeg', 1),
(26, 'Hotel', N'Sai Gon Rach Gia Hotel', 4, N'844 Nguyễn Trung Trực, TP. Rạch Giá, Kiên Giang', '02973812222', NULL, 55.00, 130.00, N'Khách sạn 4 sao ngay trung tâm Rạch Giá, điểm trung chuyển tàu cao tốc ra đảo.', N'Sai Gon Rach Gia Hotel tọa lạc tại 844 Nguyễn Trung Trực, TP. Rạch Giá, Kiên Giang, là điểm dừng chân lý tưởng khi du lịch Kiên Giang. Khách sạn 4 sao ngay trung tâm Rạch Giá, điểm trung chuyển tàu cao tốc ra đảo. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 4 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://vietnam.travel/sites/default/files/inline-images/du-lich-phu-quoc-thang-10-.jpeg', 1),
(27, 'Hotel', N'Window 1 Hotel Kon Tum', 3, N'204 Trần Hưng Đạo, Quyết Thắng, TP. Kon Tum', '02603915999', NULL, 38.00, 90.00, N'Khách sạn trung tâm gần Nhà Thờ Gỗ và Cầu Treo Kon Klor.', N'Window 1 Hotel Kon Tum tọa lạc tại 204 Trần Hưng Đạo, Quyết Thắng, TP. Kon Tum, là điểm dừng chân lý tưởng khi du lịch Kon Tum. Khách sạn trung tâm gần Nhà Thờ Gỗ và Cầu Treo Kon Klor. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 3 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://tse1.mm.bing.net/th?id=OIP.RzH7A5ksQ9692U5WrfW10gHaFu&pid=Api&P=0&h=220', 1),
(28, 'Hotel', N'Muong Thanh Luxury Lai Chau Hotel', 5, N'113 Lê Duẩn, Tân Phong, TP. Lai Châu', '02133792888', NULL, 55.00, 135.00, N'Khách sạn 5 sao lớn nhất tỉnh Lai Châu, điểm dừng chân chinh phục Pu Ta Leng và Ô Quy Hồ.', N'Muong Thanh Luxury Lai Chau Hotel tọa lạc tại 113 Lê Duẩn, Tân Phong, TP. Lai Châu, là điểm dừng chân lý tưởng khi du lịch Lai Châu. Khách sạn 5 sao lớn nhất tỉnh Lai Châu, điểm dừng chân chinh phục Pu Ta Leng và Ô Quy Hồ. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://www.kynghidongduong.vn/userfiles/images/Vietnam/Sapa/deo-o-quy-ho-sapa-kynghidongduong.vn%20(02).jpg', 1),
(29, 'Resort', N'Tan Lap Floating Village Resort', 3, N'Quốc lộ 62, Xã Tân Lập, Mộc Hóa, Long An', '02723968133', NULL, 45.00, 110.00, N'Khu nghỉ dưỡng sinh thái ngay bên trong rừng tràm Làng nổi Tân Lập.', N'Tan Lap Floating Village Resort tọa lạc tại Quốc lộ 62, Xã Tân Lập, Mộc Hóa, Long An, là điểm dừng chân lý tưởng khi du lịch Long An. Khu nghỉ dưỡng sinh thái ngay bên trong rừng tràm Làng nổi Tân Lập. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 3 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://disantrangan.vn/wp-content/uploads/2021/05/lang_noi_tan_lap_18-1600x1066.jpg', 1),
(30, 'Hotel', N'Hotel de la Coupole - MGallery Sapa', 5, N'Số 1 Hoàng Liên, Thị xã Sa Pa, Lào Cai', '02143629999', NULL, 185.00, 480.00, N'Khách sạn 5 sao phong cách Haute Couture Pháp ngay trung tâm thị xã Sa Pa.', N'Hotel de la Coupole - MGallery Sapa tọa lạc tại Số 1 Hoàng Liên, Thị xã Sa Pa, Lào Cai, là điểm dừng chân lý tưởng khi du lịch Lào Cai. Khách sạn 5 sao phong cách Haute Couture Pháp ngay trung tâm thị xã Sa Pa. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://limtravel.vn/wp-content/uploads/2020/10/tour-leo-nui-fansipan-3-1.jpg', 1),
(30, 'Resort', N'Topas Ecolodge Sapa', 4, N'Thanh Kim, Thị xã Sa Pa, Lào Cai', '02437151005', NULL, 240.00, 520.00, N'Khu nghỉ dưỡng sinh thái trên đỉnh đồi nhìn xuống thung lũng Mường Hoa.', N'Topas Ecolodge Sapa tọa lạc tại Thanh Kim, Thị xã Sa Pa, Lào Cai, là điểm dừng chân lý tưởng khi du lịch Lào Cai. Khu nghỉ dưỡng sinh thái trên đỉnh đồi nhìn xuống thung lũng Mường Hoa. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 4 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://limtravel.vn/wp-content/uploads/2020/10/tour-leo-nui-fansipan-3-1.jpg', 1),
(31, 'Hotel', N'Dalat Palace Heritage Hotel', 5, N'Số 2 Trần Phú, Phường 3, TP. Đà Lạt, Lâm Đồng', '02633825444', NULL, 175.00, 450.00, N'Khách sạn di sản Pháp sang trọng nhìn thẳng ra Hồ Xuân Hương Đà Lạt.', N'Dalat Palace Heritage Hotel tọa lạc tại Số 2 Trần Phú, Phường 3, TP. Đà Lạt, Lâm Đồng, là điểm dừng chân lý tưởng khi du lịch Lâm Đồng. Khách sạn di sản Pháp sang trọng nhìn thẳng ra Hồ Xuân Hương Đà Lạt. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://tse3.mm.bing.net/th?id=OIP.chmIO_bl-TWTEivpGFWdCAHaFj&pid=Api&P=0&h=220', 1);
GO
INSERT INTO ServiceProviders (location_id, service_type, provider_name, star_rating, address, phone, website, min_price, max_price, short_intro, detailed_description, amenities, check_in_out_policy, thumbnail_url, is_active) VALUES
(31, 'Resort', N'Ana Mandara Villas Dalat Resort & Spa', 5, N'Đường Lê Lai, Phường 5, TP. Đà Lạt, Lâm Đồng', '02633555888', NULL, 155.00, 390.00, N'Quần thể biệt thự Pháp cổ ẩn mình giữa rừng thông Đà Lạt.', N'Ana Mandara Villas Dalat Resort & Spa tọa lạc tại Đường Lê Lai, Phường 5, TP. Đà Lạt, Lâm Đồng, là điểm dừng chân lý tưởng khi du lịch Lâm Đồng. Quần thể biệt thự Pháp cổ ẩn mình giữa rừng thông Đà Lạt. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://tse3.mm.bing.net/th?id=OIP.chmIO_bl-TWTEivpGFWdCAHaFj&pid=Api&P=0&h=220', 1),
(32, 'Hotel', N'Muong Thanh Luxury Lang Son Hotel', 5, N'68 Ngô Quyền, Vĩnh Trại, TP. Lạng Sơn', '02053866668', NULL, 60.00, 145.00, N'Khách sạn 5 sao ngay trung tâm TP. Lạng Sơn, thuận tiện đi Chợ Đông Kinh và Cửa khẩu Hữu Nghị.', N'Muong Thanh Luxury Lang Son Hotel tọa lạc tại 68 Ngô Quyền, Vĩnh Trại, TP. Lạng Sơn, là điểm dừng chân lý tưởng khi du lịch Lạng Sơn. Khách sạn 5 sao ngay trung tâm TP. Lạng Sơn, thuận tiện đi Chợ Đông Kinh và Cửa khẩu Hữu Nghị. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://cdn.vntrip.vn/cam-nang/wp-content/uploads/2017/03/Tam-Thanh.jpg', 1),
(33, 'Hotel', N'Nam Cuong Nam Dinh Hotel', 4, N'538 Trần Hưng Đạo, Lộc Vượng, TP. Nam Định', '02283668888', NULL, 50.00, 125.00, N'Khách sạn 4 sao ngay trung tâm thành phố Nam Định, gần Đền Trần.', N'Nam Cuong Nam Dinh Hotel tọa lạc tại 538 Trần Hưng Đạo, Lộc Vượng, TP. Nam Định, là điểm dừng chân lý tưởng khi du lịch Nam Định. Khách sạn 4 sao ngay trung tâm thành phố Nam Định, gần Đền Trần. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 4 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://photo-cms-vovworld.zadn.vn/w500/Uploaded/vovworld/yzfsm/2020_01_10/kpvn014_AXJU.jpg', 1),
(34, 'Resort', N'Melia Vinpearl Cua Hoi Beach Resort', 5, N'Đường Bình Minh, Nghi Hải, Cửa Lò, Nghệ An', '02383968888', NULL, 105.00, 270.00, N'Khu nghỉ dưỡng biệt thự biển sang trọng ngay bãi biển Cửa Lò.', N'Melia Vinpearl Cua Hoi Beach Resort tọa lạc tại Đường Bình Minh, Nghi Hải, Cửa Lò, Nghệ An, là điểm dừng chân lý tưởng khi du lịch Nghệ An. Khu nghỉ dưỡng biệt thự biển sang trọng ngay bãi biển Cửa Lò. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://tse3.mm.bing.net/th?id=OIP.3gHvKfVcK1kovpdqLo2OtwAAAA&pid=Api&P=0&h=220', 1),
(34, 'Hotel', N'Muong Thanh Luxury Song Lam Hotel', 5, N'13 Quang Trung, TP. Vinh, Nghệ An', '02383737888', NULL, 65.00, 160.00, N'Khách sạn 5 sao tiêu chuẩn quốc tế tại trung tâm TP. Vinh.', N'Muong Thanh Luxury Song Lam Hotel tọa lạc tại 13 Quang Trung, TP. Vinh, Nghệ An, là điểm dừng chân lý tưởng khi du lịch Nghệ An. Khách sạn 5 sao tiêu chuẩn quốc tế tại trung tâm TP. Vinh. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://tse3.mm.bing.net/th?id=OIP.3gHvKfVcK1kovpdqLo2OtwAAAA&pid=Api&P=0&h=220', 1),
(35, 'Resort', N'Emeralda Resort Ninh Binh', 5, N'Khu bảo tồn Vân Long, Gia Vân, Gia Viễn, Ninh Bình', '02293658333', NULL, 115.00, 280.00, N'Khu nghỉ dưỡng sinh thái mang kiến trúc làng quê Bắc Bộ giữa quần thể di sản Ninh Bình.', N'Emeralda Resort Ninh Binh tọa lạc tại Khu bảo tồn Vân Long, Gia Vân, Gia Viễn, Ninh Bình, là điểm dừng chân lý tưởng khi du lịch Ninh Bình. Khu nghỉ dưỡng sinh thái mang kiến trúc làng quê Bắc Bộ giữa quần thể di sản Ninh Bình. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://dulichninhbinh.com.vn/mypicture/images/2020/10/Trang-An-2.jpg', 1),
(35, 'Resort', N'Tam Coc Garden Resort', 4, N'Thôn Hải Nham, Ninh Hải, Hoa Lư, Ninh Bình', '02293623678', NULL, 145.00, 320.00, N'Khu nghỉ dưỡng boutique giữa cánh đồng lúa và núi đá vôi Tam Cốc.', N'Tam Coc Garden Resort tọa lạc tại Thôn Hải Nham, Ninh Hải, Hoa Lư, Ninh Bình, là điểm dừng chân lý tưởng khi du lịch Ninh Bình. Khu nghỉ dưỡng boutique giữa cánh đồng lúa và núi đá vôi Tam Cốc. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 4 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://dulichninhbinh.com.vn/mypicture/images/2020/10/Trang-An-2.jpg', 1),
(36, 'Resort', N'Amanoi Resort Ninh Thuan', 5, N'Thôn Vĩnh Hy, Xã Vĩnh Hải, Ninh Hải, Ninh Thuận', '02593770777', NULL, 750.00, 1800.00, N'Khu nghỉ dưỡng 6 sao đẳng cấp thế giới nằm trong Vườn quốc gia Núi Chúa nhìn ra Vịnh Vĩnh Hy.', N'Amanoi Resort Ninh Thuan tọa lạc tại Thôn Vĩnh Hy, Xã Vĩnh Hải, Ninh Hải, Ninh Thuận, là điểm dừng chân lý tưởng khi du lịch Ninh Thuận. Khu nghỉ dưỡng 6 sao đẳng cấp thế giới nằm trong Vườn quốc gia Núi Chúa nhìn ra Vịnh Vĩnh Hy. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://tse1.mm.bing.net/th?id=OIP.1gJ08quIQVapIDmYLV1GRgHaE7&pid=Api&P=0&h=220', 1),
(36, 'Resort', N'Aniise Villa Resort Ninh Chu', 4, N'173 Yên Ninh, Thị trấn Khánh Hải, Ninh Hải, Ninh Thuận', '02592478222', NULL, 65.00, 160.00, N'Khu nghỉ dưỡng ven biển Ninh Chữ thuận tiện khám phá Vịnh Vĩnh Hy và Tháp Chàm.', N'Aniise Villa Resort Ninh Chu tọa lạc tại 173 Yên Ninh, Thị trấn Khánh Hải, Ninh Hải, Ninh Thuận, là điểm dừng chân lý tưởng khi du lịch Ninh Thuận. Khu nghỉ dưỡng ven biển Ninh Chữ thuận tiện khám phá Vịnh Vĩnh Hy và Tháp Chàm. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 4 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://tse1.mm.bing.net/th?id=OIP.1gJ08quIQVapIDmYLV1GRgHaE7&pid=Api&P=0&h=220', 1),
(37, 'Resort', N'Wyndham Lynn Times Thanh Thuy', 5, N'Bảo Yên, Thanh Thủy, Phú Thọ', '02106279999', NULL, 95.00, 240.00, N'Tổ hợp nghỉ dưỡng khoáng nóng 5 sao chuẩn Nhật Bản tại Thanh Thủy.', N'Wyndham Lynn Times Thanh Thuy tọa lạc tại Bảo Yên, Thanh Thủy, Phú Thọ, là điểm dừng chân lý tưởng khi du lịch Phú Thọ. Tổ hợp nghỉ dưỡng khoáng nóng 5 sao chuẩn Nhật Bản tại Thanh Thủy. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://tse4.mm.bing.net/th?id=OIP.14_huh2INyBfjWTu11d8hAHaDX&pid=Api&P=0&h=220', 1),
(37, 'Hotel', N'Muong Thanh Luxury Phu Tho Hotel', 5, N'Lô CC17 Quảng trường Hùng Vương, TP. Việt Trì, Phú Thọ', '02103616666', NULL, 60.00, 145.00, N'Khách sạn 5 sao ngay trung tâm Việt Trì, gần Khu di tích Đền Hùng.', N'Muong Thanh Luxury Phu Tho Hotel tọa lạc tại Lô CC17 Quảng trường Hùng Vương, TP. Việt Trì, Phú Thọ, là điểm dừng chân lý tưởng khi du lịch Phú Thọ. Khách sạn 5 sao ngay trung tâm Việt Trì, gần Khu di tích Đền Hùng. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://tse4.mm.bing.net/th?id=OIP.14_huh2INyBfjWTu11d8hAHaDX&pid=Api&P=0&h=220', 1),
(38, 'Resort', N'Zannier Hotels Bai San Ho', 5, N'Hòa Thạnh, Xuân Cảnh, Sông Cầu, Phú Yên', '02573830000', NULL, 380.00, 950.00, N'Khu nghỉ dưỡng sinh thái sang trọng bên vịnh biển hoang sơ Phú Yên.', N'Zannier Hotels Bai San Ho tọa lạc tại Hòa Thạnh, Xuân Cảnh, Sông Cầu, Phú Yên, là điểm dừng chân lý tưởng khi du lịch Phú Yên. Khu nghỉ dưỡng sinh thái sang trọng bên vịnh biển hoang sơ Phú Yên. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://tse4.mm.bing.net/th?id=OIP.wBFmyTIu6USelBkHI5SOBQHaE7&pid=Api&P=0&h=220', 1),
(38, 'Hotel', N'Sala Grand Tuy Hoa Hotel', 4, N'09 Độc Lập, Phường 7, TP. Tuy Hòa, Phú Yên', '02573686666', NULL, 60.00, 150.00, N'Khách sạn ven biển Tuy Hòa thuận tiện khám phá Gành Đá Đĩa và Tháp Nhạn.', N'Sala Grand Tuy Hoa Hotel tọa lạc tại 09 Độc Lập, Phường 7, TP. Tuy Hòa, Phú Yên, là điểm dừng chân lý tưởng khi du lịch Phú Yên. Khách sạn ven biển Tuy Hòa thuận tiện khám phá Gành Đá Đĩa và Tháp Nhạn. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 4 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://tse4.mm.bing.net/th?id=OIP.wBFmyTIu6USelBkHI5SOBQHaE7&pid=Api&P=0&h=220', 1),
(39, 'Resort', N'Sun Spa Resort Quang Binh', 5, N'Mỹ Cảnh, Bảo Ninh, TP. Đồng Hới, Quảng Bình', '02323842999', NULL, 95.00, 250.00, N'Khu nghỉ dưỡng 5 sao trên bán đảo Bảo Ninh bên dòng sông Nhật Lệ.', N'Sun Spa Resort Quang Binh tọa lạc tại Mỹ Cảnh, Bảo Ninh, TP. Đồng Hới, Quảng Bình, là điểm dừng chân lý tưởng khi du lịch Quảng Bình. Khu nghỉ dưỡng 5 sao trên bán đảo Bảo Ninh bên dòng sông Nhật Lệ. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://tse4.mm.bing.net/th?id=OIP.JdKfzuou2kznDok9wau7EQHaD8&pid=Api&P=0&h=220', 1),
(39, 'Resort', N'Chay Lap Farmstay & Resort', 4, N'Thôn Chày, Phúc Trạch, Bố Trạch, Quảng Bình', '02323678678', NULL, 75.00, 180.00, N'Khu nghỉ dưỡng sinh thái ngay cửa ngõ Vườn quốc gia Phong Nha - Kẻ Bàng.', N'Chay Lap Farmstay & Resort tọa lạc tại Thôn Chày, Phúc Trạch, Bố Trạch, Quảng Bình, là điểm dừng chân lý tưởng khi du lịch Quảng Bình. Khu nghỉ dưỡng sinh thái ngay cửa ngõ Vườn quốc gia Phong Nha - Kẻ Bàng. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 4 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://tse4.mm.bing.net/th?id=OIP.JdKfzuou2kznDok9wau7EQHaD8&pid=Api&P=0&h=220', 1),
(40, 'Resort', N'Four Seasons Resort The Nam Hai', 5, N'Khối Hà My Đông B, Điện Dương, Điện Bàn, Quảng Nam', '02353940000', NULL, 650.00, 1600.00, N'Khu nghỉ dưỡng biệt thự biển 5 sao hàng đầu thế giới gần Phố cổ Hội An.', N'Four Seasons Resort The Nam Hai tọa lạc tại Khối Hà My Đông B, Điện Dương, Điện Bàn, Quảng Nam, là điểm dừng chân lý tưởng khi du lịch Quảng Nam. Khu nghỉ dưỡng biệt thự biển 5 sao hàng đầu thế giới gần Phố cổ Hội An. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'http://surl.li/tocerf', 1),
(40, 'Resort', N'Anantara Hoi An Resort', 5, N'Số 1 Phạm Hồng Thái, Cẩm Châu, TP. Hội An, Quảng Nam', '02353914555', NULL, 180.00, 420.00, N'Khu nghỉ dưỡng sang trọng ven sông Thu Bồn chỉ cách Phố cổ Hội An vài phút đi bộ.', N'Anantara Hoi An Resort tọa lạc tại Số 1 Phạm Hồng Thái, Cẩm Châu, TP. Hội An, Quảng Nam, là điểm dừng chân lý tưởng khi du lịch Quảng Nam. Khu nghỉ dưỡng sang trọng ven sông Thu Bồn chỉ cách Phố cổ Hội An vài phút đi bộ. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'http://surl.li/tocerf', 1),
(41, 'Hotel', N'Central Hotel Quang Ngai', 4, N'Số 1 Lê Lợi, Chánh Lộ, TP. Quảng Ngãi', '02553829999', NULL, 48.00, 115.00, N'Khách sạn 4 sao ngay trung tâm TP. Quảng Ngãi, thuận tiện đi biển Mỹ Khê và Lý Sơn.', N'Central Hotel Quang Ngai tọa lạc tại Số 1 Lê Lợi, Chánh Lộ, TP. Quảng Ngãi, là điểm dừng chân lý tưởng khi du lịch Quảng Ngãi. Khách sạn 4 sao ngay trung tâm TP. Quảng Ngãi, thuận tiện đi biển Mỹ Khê và Lý Sơn. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 4 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'http://surl.li/xvbmjs', 1),
(42, 'Resort', N'Vinpearl Resort & Spa Ha Long', 5, N'Đảo Rều, Bãi Cháy, TP. Hạ Long, Quảng Ninh', '02033857858', NULL, 135.00, 360.00, N'Khu nghỉ dưỡng 5 sao tọa lạc hoàn toàn trên đảo Rều giữa Vịnh Hạ Long.', N'Vinpearl Resort & Spa Ha Long tọa lạc tại Đảo Rều, Bãi Cháy, TP. Hạ Long, Quảng Ninh, là điểm dừng chân lý tưởng khi du lịch Quảng Ninh. Khu nghỉ dưỡng 5 sao tọa lạc hoàn toàn trên đảo Rều giữa Vịnh Hạ Long. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'http://surl.li/oadeki', 1),
(42, 'Hotel', N'Muong Thanh Luxury Quang Ninh Hotel', 5, N'Tổ 1, Khu 2, Bãi Cháy, TP. Hạ Long, Quảng Ninh', '02033646618', NULL, 75.00, 195.00, N'Khách sạn 5 sao ngay trung tâm khu du lịch Bãi Cháy và Sun World Hạ Long.', N'Muong Thanh Luxury Quang Ninh Hotel tọa lạc tại Tổ 1, Khu 2, Bãi Cháy, TP. Hạ Long, Quảng Ninh, là điểm dừng chân lý tưởng khi du lịch Quảng Ninh. Khách sạn 5 sao ngay trung tâm khu du lịch Bãi Cháy và Sun World Hạ Long. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'http://surl.li/oadeki', 1),
(43, 'Hotel', N'Muong Thanh Grand Quang Tri Hotel', 4, N'68 Lê Duẩn, Phường 1, TP. Đông Hà, Quảng Trị', '02333818888', NULL, 48.00, 115.00, N'Khách sạn 4 sao tại trung tâm Đông Hà, điểm xuất phát tham quan Địa đạo Vịnh Mốc và Thành cổ.', N'Muong Thanh Grand Quang Tri Hotel tọa lạc tại 68 Lê Duẩn, Phường 1, TP. Đông Hà, Quảng Trị, là điểm dừng chân lý tưởng khi du lịch Quảng Trị. Khách sạn 4 sao tại trung tâm Đông Hà, điểm xuất phát tham quan Địa đạo Vịnh Mốc và Thành cổ. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 4 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'http://surl.li/mebyuu', 1),
(44, 'Hotel', N'Thien An Hotel Soc Trang', 3, N'593 Trần Hưng Đạo, Phường 3, TP. Sóc Trăng', '02993621666', NULL, 35.00, 85.00, N'Khách sạn tiện nghi tại trung tâm Sóc Trăng gần Chùa Dơi và Chùa Som Rong.', N'Thien An Hotel Soc Trang tọa lạc tại 593 Trần Hưng Đạo, Phường 3, TP. Sóc Trăng, là điểm dừng chân lý tưởng khi du lịch Sóc Trăng. Khách sạn tiện nghi tại trung tâm Sóc Trăng gần Chùa Dơi và Chùa Som Rong. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 3 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'http://surl.li/sgckjk', 1),
(45, 'Resort', N'Moc Chau Island - The Bullet Hotel', 5, N'Xã Mường Sang, Thị xã Mộc Châu, Sơn La', '02123566888', NULL, 110.00, 260.00, N'Tổ hợp nghỉ dưỡng độc đáo bên Cầu Kính Bạch Long tại cao nguyên Mộc Châu.', N'Moc Chau Island - The Bullet Hotel tọa lạc tại Xã Mường Sang, Thị xã Mộc Châu, Sơn La, là điểm dừng chân lý tưởng khi du lịch Sơn La. Tổ hợp nghỉ dưỡng độc đáo bên Cầu Kính Bạch Long tại cao nguyên Mộc Châu. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'http://surl.li/dzxuss', 1),
(46, 'Hotel', N'The Reverie Saigon', 5, N'22-36 Nguyễn Huệ, Bến Nghé, Quận 1, TP. Hồ Chí Minh', '02838236688', NULL, 290.00, 780.00, N'Khách sạn 5 sao siêu sang ngay phố đi bộ Nguyễn Huệ trung tâm Quận 1.', N'The Reverie Saigon tọa lạc tại 22-36 Nguyễn Huệ, Bến Nghé, Quận 1, TP. Hồ Chí Minh, là điểm dừng chân lý tưởng khi du lịch TP. Hồ Chí Minh. Khách sạn 5 sao siêu sang ngay phố đi bộ Nguyễn Huệ trung tâm Quận 1. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'http://surl.li/xyzzzd', 1),
(46, 'Hotel', N'Rex Hotel Saigon', 5, N'141 Nguyễn Huệ, Bến Nghé, Quận 1, TP. Hồ Chí Minh', '02838292185', NULL, 145.00, 360.00, N'Khách sạn biểu tượng lịch sử ngay trung tâm Quận 1 gần Chợ Bến Thành và Dinh Độc Lập.', N'Rex Hotel Saigon tọa lạc tại 141 Nguyễn Huệ, Bến Nghé, Quận 1, TP. Hồ Chí Minh, là điểm dừng chân lý tưởng khi du lịch TP. Hồ Chí Minh. Khách sạn biểu tượng lịch sử ngay trung tâm Quận 1 gần Chợ Bến Thành và Dinh Độc Lập. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'http://surl.li/xyzzzd', 1),
(46, 'Restaurant', N'Cuc Gach Quan Restaurant', 4, N'10 Đặng Tất, Tân Định, Quận 1, TP. Hồ Chí Minh', '02838480144', NULL, 18.00, 55.00, N'Nhà hàng ẩm thực Việt truyền thống nổi tiếng trong không gian kiến trúc Đông Dương.', N'Cuc Gach Quan Restaurant tọa lạc tại 10 Đặng Tất, Tân Định, Quận 1, TP. Hồ Chí Minh, là điểm dừng chân lý tưởng khi du lịch TP. Hồ Chí Minh. Nhà hàng ẩm thực Việt truyền thống nổi tiếng trong không gian kiến trúc Đông Dương. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 4 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Điều hòa, Phòng VIP, Thực đơn đặc sản địa phương, Bãi đỗ xe rộng, Wifi miễn phí', N'Giờ mở cửa: 09:00 - 22:00 hàng ngày. Hỗ trợ đặt bàn đoàn trước.', 'http://surl.li/xyzzzd', 1),
(47, 'Resort', N'FLC Luxury Resort Samson', 5, N'Đường Hồ Xuân Hương, Quảng Cư, TP. Sầm Sơn, Thanh Hóa', '02378788888', NULL, 115.00, 310.00, N'Quần thể nghỉ dưỡng biển 5 sao quy mô lớn nhất Thanh Hóa.', N'FLC Luxury Resort Samson tọa lạc tại Đường Hồ Xuân Hương, Quảng Cư, TP. Sầm Sơn, Thanh Hóa, là điểm dừng chân lý tưởng khi du lịch Thanh Hóa. Quần thể nghỉ dưỡng biển 5 sao quy mô lớn nhất Thanh Hóa. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'http://surl.li/fpkeqm', 1),
(47, 'Resort', N'Pu Luong Retreat', 4, N'Bản Đôn, Thành Lâm, Bá Thước, Thanh Hóa', '02438239988', NULL, 85.00, 195.00, N'Khu nghỉ dưỡng sinh thái ngắm trọn thung lũng ruộng bậc thang Pù Luông.', N'Pu Luong Retreat tọa lạc tại Bản Đôn, Thành Lâm, Bá Thước, Thanh Hóa, là điểm dừng chân lý tưởng khi du lịch Thanh Hóa. Khu nghỉ dưỡng sinh thái ngắm trọn thung lũng ruộng bậc thang Pù Luông. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 4 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'http://surl.li/fpkeqm', 1),
(48, 'Hotel', N'Petro Thai Binh Hotel', 4, N'458 Lý Bôn, Đề Thám, TP. Thái Bình', '02273642666', NULL, 45.00, 110.00, N'Khách sạn 4 sao tiêu chuẩn quốc tế tại trung tâm TP. Thái Bình.', N'Petro Thai Binh Hotel tọa lạc tại 458 Lý Bôn, Đề Thám, TP. Thái Bình, là điểm dừng chân lý tưởng khi du lịch Thái Bình. Khách sạn 4 sao tiêu chuẩn quốc tế tại trung tâm TP. Thái Bình. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 4 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'http://surl.li/ivqjww', 1),
(49, 'Hotel', N'May Plaza Hotel Thai Nguyen', 4, N'668 Phan Đình Phùng, Đồng Quang, TP. Thái Nguyên', '02083843888', NULL, 48.00, 120.00, N'Khách sạn 4 sao hiện đại thuận tiện khám phá Hồ Núi Cốc và Đồi chè Tân Cương.', N'May Plaza Hotel Thai Nguyen tọa lạc tại 668 Phan Đình Phùng, Đồng Quang, TP. Thái Nguyên, là điểm dừng chân lý tưởng khi du lịch Thái Nguyên. Khách sạn 4 sao hiện đại thuận tiện khám phá Hồ Núi Cốc và Đồi chè Tân Cương. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 4 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'http://surl.li/uizspq', 1),
(50, 'Resort', N'Banyan Tree Lang Co', 5, N'Cù Dù, Lộc Vĩnh, Phú Lộc, Thừa Thiên Huế', '02343695888', NULL, 420.00, 1100.00, N'Khu nghỉ dưỡng biệt thự hồ bơi riêng 5 sao bên vịnh Lăng Cô.', N'Banyan Tree Lang Co tọa lạc tại Cù Dù, Lộc Vĩnh, Phú Lộc, Thừa Thiên Huế, là điểm dừng chân lý tưởng khi du lịch Thừa Thiên Huế. Khu nghỉ dưỡng biệt thự hồ bơi riêng 5 sao bên vịnh Lăng Cô. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'http://surl.li/hwchra', 1),
(50, 'Hotel', N'Azerai La Residence Hue', 5, N'Số 5 Lê Lợi, Vĩnh Ninh, TP. Huế, Thừa Thiên Huế', '02343837475', NULL, 195.00, 460.00, N'Khách sạn di sản Art Deco bên bờ sông Hương đối diện Đại Nội Huế.', N'Azerai La Residence Hue tọa lạc tại Số 5 Lê Lợi, Vĩnh Ninh, TP. Huế, Thừa Thiên Huế, là điểm dừng chân lý tưởng khi du lịch Thừa Thiên Huế. Khách sạn di sản Art Deco bên bờ sông Hương đối diện Đại Nội Huế. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'http://surl.li/hwchra', 1),
(51, 'Resort', N'Mekong Riverside Boutique Resort & Spa', 4, N'Hòa Hưng, Cái Bè, Tiền Giang', '02733924466', NULL, 75.00, 175.00, N'Khu nghỉ dưỡng sinh thái miệt vườn ven sông Tiền tại Cái Bè.', N'Mekong Riverside Boutique Resort & Spa tọa lạc tại Hòa Hưng, Cái Bè, Tiền Giang, là điểm dừng chân lý tưởng khi du lịch Tiền Giang. Khu nghỉ dưỡng sinh thái miệt vườn ven sông Tiền tại Cái Bè. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 4 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'http://surl.li/rvmwpj', 1),
(52, 'Hotel', N'Cuu Long Hotel Tra Vinh', 3, N'999 Nguyễn Thị Minh Khai, Phường 7, TP. Trà Vinh', '02943862615', NULL, 35.00, 80.00, N'Khách sạn trung tâm TP. Trà Vinh thuận tiện tham quan Ao Bà Om và Chùa Hang.', N'Cuu Long Hotel Tra Vinh tọa lạc tại 999 Nguyễn Thị Minh Khai, Phường 7, TP. Trà Vinh, là điểm dừng chân lý tưởng khi du lịch Trà Vinh. Khách sạn trung tâm TP. Trà Vinh thuận tiện tham quan Ao Bà Om và Chùa Hang. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 3 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRDwAYvrczPEgIMA3BxZk7FuuDVdr_85Y0Sbg&s', 1),
(53, 'Resort', N'Flamingo Heritage Tan Trao City', 4, N'Xã Tân Trào, Sơn Dương, Tuyên Quang', '02073888666', NULL, 75.00, 180.00, N'Khu nghỉ dưỡng văn hóa - khoáng nóng kết nối Khu di tích Tân Trào và Hồ Na Hang.', N'Flamingo Heritage Tan Trao City tọa lạc tại Xã Tân Trào, Sơn Dương, Tuyên Quang, là điểm dừng chân lý tưởng khi du lịch Tuyên Quang. Khu nghỉ dưỡng văn hóa - khoáng nóng kết nối Khu di tích Tân Trào và Hồ Na Hang. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 4 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://mia.vn/media/uploads/blog-du-lich/thac-ban-ba-04-1699834746.jpeg', 1),
(54, 'Hotel', N'Melia Vinpearl Tay Ninh', 5, N'90 Lê Duẩn, Phường 3, TP. Tây Ninh', '02763728888', NULL, 75.00, 185.00, N'Khách sạn 5 sao cao nhất Tây Ninh với tầm nhìn hướng thẳng ra Núi Bà Đen.', N'Melia Vinpearl Tay Ninh tọa lạc tại 90 Lê Duẩn, Phường 3, TP. Tây Ninh, là điểm dừng chân lý tưởng khi du lịch Tây Ninh. Khách sạn 5 sao cao nhất Tây Ninh với tầm nhìn hướng thẳng ra Núi Bà Đen. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'http://surl.li/zaoqyj', 1),
(55, 'Resort', N'Coco Riverside Lodge', 3, N'Trung Nghĩa, Vũng Liêm, Vĩnh Long', '02703970233', NULL, 55.00, 130.00, N'Khu nghỉ dưỡng sinh thái ven sông Mang Thít đậm nét văn hóa miệt vườn Vĩnh Long.', N'Coco Riverside Lodge tọa lạc tại Trung Nghĩa, Vũng Liêm, Vĩnh Long, là điểm dừng chân lý tưởng khi du lịch Vĩnh Long. Khu nghỉ dưỡng sinh thái ven sông Mang Thít đậm nét văn hóa miệt vườn Vĩnh Long. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 3 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSo8bVAfvIhdi7Rohc1LwF3awMwhDQ6U-yUKw&s', 1),
(56, 'Resort', N'Flamingo Dai Lai Resort', 5, N'Ngọc Thanh, TP. Phúc Yên, Vĩnh Phúc', '02113888686', NULL, 120.00, 340.00, N'Khu nghỉ dưỡng sinh thái rừng thông bên Hồ Đại Lải cách Hà Nội 45 phút.', N'Flamingo Dai Lai Resort tọa lạc tại Ngọc Thanh, TP. Phúc Yên, Vĩnh Phúc, là điểm dừng chân lý tưởng khi du lịch Vĩnh Phúc. Khu nghỉ dưỡng sinh thái rừng thông bên Hồ Đại Lải cách Hà Nội 45 phút. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRprv_3BsUfM_Bu9DQrCo3VUSDatb5a73--PQ&s', 1),
(56, 'Resort', N'Venus Hotel Tam Dao', 4, N'Khu 1, Thị trấn Tam Đảo, Vĩnh Phúc', '02113824888', NULL, 75.00, 185.00, N'Khách sạn phong cách châu Âu giữa thị trấn sương mù Tam Đảo.', N'Venus Hotel Tam Dao tọa lạc tại Khu 1, Thị trấn Tam Đảo, Vĩnh Phúc, là điểm dừng chân lý tưởng khi du lịch Vĩnh Phúc. Khách sạn phong cách châu Âu giữa thị trấn sương mù Tam Đảo. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 4 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRprv_3BsUfM_Bu9DQrCo3VUSDatb5a73--PQ&s', 1),
(57, 'Resort', N'Garrya Mu Cang Chai Resort', 5, N'Púng Luông, Mù Cang Chải, Yên Bái', '02163878999', NULL, 165.00, 390.00, N'Khu nghỉ dưỡng 5 sao kiến trúc tre độc đáo giữa ruộng bậc thang Mù Cang Chải.', N'Garrya Mu Cang Chai Resort tọa lạc tại Púng Luông, Mù Cang Chải, Yên Bái, là điểm dừng chân lý tưởng khi du lịch Yên Bái. Khu nghỉ dưỡng 5 sao kiến trúc tre độc đáo giữa ruộng bậc thang Mù Cang Chải. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRK66m6GnUSJ7OdjdD2BIgcEkNxillIq3zJeg&s', 1),
(58, 'Hotel', N'Muong Thanh Grand Dien Bien Phu Hotel', 4, N'514 Võ Nguyên Giáp, Him Lam, TP. Điện Biên Phủ', '02153810043', NULL, 52.00, 130.00, N'Khách sạn 4 sao ngay trung tâm TP. Điện Biên Phủ gần Đồi A1 và Bảo tàng Chiến thắng.', N'Muong Thanh Grand Dien Bien Phu Hotel tọa lạc tại 514 Võ Nguyên Giáp, Him Lam, TP. Điện Biên Phủ, là điểm dừng chân lý tưởng khi du lịch Điện Biên. Khách sạn 4 sao ngay trung tâm TP. Điện Biên Phủ gần Đồi A1 và Bảo tàng Chiến thắng. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 4 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://dienbientv.vn/dataimages/201907/original/images2790806_29.jpg', 1),
(59, 'Resort', N'InterContinental Danang Sun Peninsula Resort', 5, N'Bãi Bắc, Bán đảo Sơn Trà, TP. Đà Nẵng', '02363938888', NULL, 480.00, 1350.00, N'Khu nghỉ dưỡng 5 sao đẳng cấp thế giới ẩn mình trên Bán đảo Sơn Trà.', N'InterContinental Danang Sun Peninsula Resort tọa lạc tại Bãi Bắc, Bán đảo Sơn Trà, TP. Đà Nẵng, là điểm dừng chân lý tưởng khi du lịch Đà Nẵng. Khu nghỉ dưỡng 5 sao đẳng cấp thế giới ẩn mình trên Bán đảo Sơn Trà. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTM6kdP5kHtS7vvCKTyaUeiWlHxo7LRW9HAeg&s', 1),
(59, 'Hotel', N'Novotel Danang Premier Han River', 5, N'36 Bạch Đằng, Hải Châu, TP. Đà Nẵng', '02363929999', NULL, 115.00, 290.00, N'Khách sạn 5 sao bên bờ sông Hàn nhìn thẳng ra Cầu Rồng.', N'Novotel Danang Premier Han River tọa lạc tại 36 Bạch Đằng, Hải Châu, TP. Đà Nẵng, là điểm dừng chân lý tưởng khi du lịch Đà Nẵng. Khách sạn 5 sao bên bờ sông Hàn nhìn thẳng ra Cầu Rồng. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTM6kdP5kHtS7vvCKTyaUeiWlHxo7LRW9HAeg&s', 1),
(59, 'Resort', N'Furama Resort Danang', 5, N'103-105 Võ Nguyên Giáp, Ngũ Hành Sơn, TP. Đà Nẵng', '02363847888', NULL, 165.00, 420.00, N'Khu nghỉ dưỡng ẩm thực di sản bên bãi biển Mỹ Khê Đà Nẵng.', N'Furama Resort Danang tọa lạc tại 103-105 Võ Nguyên Giáp, Ngũ Hành Sơn, TP. Đà Nẵng, là điểm dừng chân lý tưởng khi du lịch Đà Nẵng. Khu nghỉ dưỡng ẩm thực di sản bên bãi biển Mỹ Khê Đà Nẵng. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTM6kdP5kHtS7vvCKTyaUeiWlHxo7LRW9HAeg&s', 1),
(60, 'Resort', N'Lak Tented Camp', 4, N'Yang Tao, Huyện Lắk, Đắk Lắk', '02626255552', NULL, 110.00, 240.00, N'Khu nghỉ dưỡng lều trại cao cấp bên Hồ Lắk thơ mộng tại Buôn Ma Thuột.', N'Lak Tented Camp tọa lạc tại Yang Tao, Huyện Lắk, Đắk Lắk, là điểm dừng chân lý tưởng khi du lịch Đắk Lắk. Khu nghỉ dưỡng lều trại cao cấp bên Hồ Lắk thơ mộng tại Buôn Ma Thuột. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 4 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://cdn.tgdd.vn/Files/2023/09/28/1549550/du-lich-buon-don-dak-lak-7-dia-diem-khong-the-bo-lo-202309282152153920.jpg', 1),
(60, 'Hotel', N'Muong Thanh Luxury Buon Ma Thuot Hotel', 5, N'81 Nguyễn Tất Thành, Tân An, TP. Buôn Ma Thuột, Đắk Lắk', '02623961555', NULL, 60.00, 150.00, N'Khách sạn 5 sao ngay trung tâm thủ phủ cà phê Buôn Ma Thuột.', N'Muong Thanh Luxury Buon Ma Thuot Hotel tọa lạc tại 81 Nguyễn Tất Thành, Tân An, TP. Buôn Ma Thuột, Đắk Lắk, là điểm dừng chân lý tưởng khi du lịch Đắk Lắk. Khách sạn 5 sao ngay trung tâm thủ phủ cà phê Buôn Ma Thuột. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 5 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://cdn.tgdd.vn/Files/2023/09/28/1549550/du-lich-buon-don-dak-lak-7-dia-diem-khong-the-bo-lo-202309282152153920.jpg', 1),
(61, 'Resort', N'Ta Dung Topview Homestay & Resort', 3, N'Đắk Som, Huyện Đắk Glong, Đắk Nông', '02613606888', NULL, 48.00, 115.00, N'Khu lưu trú săn mây ngắm toàn cảnh Hồ Tà Đùng - Vịnh Hạ Long của Tây Nguyên.', N'Ta Dung Topview Homestay & Resort tọa lạc tại Đắk Som, Huyện Đắk Glong, Đắk Nông, là điểm dừng chân lý tưởng khi du lịch Đắk Nông. Khu lưu trú săn mây ngắm toàn cảnh Hồ Tà Đùng - Vịnh Hạ Long của Tây Nguyên. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 3 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://vcdn1-dulich.vnecdn.net/2023/09/18/thac-lieng-nung-ha-the-bao-169-4064-1297-1695029127.jpg?w=1200&h=0&q=100&dpr=1&fit=crop&s=PEGSVxss36taUtg2gGqjxA', 1),
(62, 'Resort', N'Cat Tien Jungle Lodge', 4, N'Ấp 4, Xã Nam Cát Tiên, Tân Phú, Đồng Nai', '02513664888', NULL, 85.00, 195.00, N'Khu nghỉ dưỡng sinh thái nằm ngay bên bìa Vườn quốc gia Cát Tiên.', N'Cat Tien Jungle Lodge tọa lạc tại Ấp 4, Xã Nam Cát Tiên, Tân Phú, Đồng Nai, là điểm dừng chân lý tưởng khi du lịch Đồng Nai. Khu nghỉ dưỡng sinh thái nằm ngay bên bìa Vườn quốc gia Cát Tiên. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 4 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí, Hồ bơi, Nhà hàng, Phòng Gym & Spa', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://cattiennationalpark.com.vn/wp-content/uploads/2023/03/word-image-6772-3-768x512.jpeg', 1),
(63, 'Hotel', N'Sao Mai Hotel Cao Lanh', 3, N'178 Nguyễn Huệ, Phường 2, TP. Cao Lãnh, Đồng Tháp', '02773873666', NULL, 38.00, 90.00, N'Khách sạn trung tâm TP. Cao Lãnh thuận tiện tham quan Làng hoa Sa Đéc và Tràm Chim.', N'Sao Mai Hotel Cao Lanh tọa lạc tại 178 Nguyễn Huệ, Phường 2, TP. Cao Lãnh, Đồng Tháp, là điểm dừng chân lý tưởng khi du lịch Đồng Tháp. Khách sạn trung tâm TP. Cao Lãnh thuận tiện tham quan Làng hoa Sa Đéc và Tràm Chim. Cơ sở cung cấp hệ thống phòng nghỉ/dịch vụ đạt chuẩn 3 sao cùng đội ngũ nhân viên chuyên nghiệp.', N'Wifi tốc độ cao, Buffet sáng, Lễ tân 24/7, Dịch vụ đặt tour & xe đưa đón, Bãi đỗ xe miễn phí', N'Nhận phòng (Check-in) từ 14:00 | Trả phòng (Check-out) trước 12:00. Miễn phí hủy trước 48 giờ.', 'https://tainguyenvamoitruong.vn/images/news/lg-danh-gia-tac-dong-cua-nguoi-dan-den-khu-vuc-vuon-quoc-gia-tram-chim-tai-xa-phu-tho-phu-duc-huyen-tam-nong-tinh-dong-thap_566.jpg', 1);
GO

-- 6. DỮ LIỆU HẠNG PHÒNG KHÁCH SẠN / BÀN NHÀ HÀNG (ServiceItems)
INSERT INTO ServiceItems (provider_id, item_name, description, capacity, base_price, total_quantity, image_url, is_active) VALUES
(1, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 85.00, 18, 'https://s.net.vn/PSFP', 1),
(1, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 142.75, 8, 'https://s.net.vn/PSFP', 1),
(2, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 95.00, 18, 'https://s.net.vn/PSFP', 1),
(2, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 158.25, 8, 'https://s.net.vn/PSFP', 1),
(3, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 145.00, 18, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQK5hQDfkci2z3IWc-qBxtVU6KPcIMwYRc7lQ&s', 1),
(3, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 296.25, 8, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQK5hQDfkci2z3IWc-qBxtVU6KPcIMwYRc7lQ&s', 1),
(4, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 110.00, 18, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQK5hQDfkci2z3IWc-qBxtVU6KPcIMwYRc7lQ&s', 1),
(4, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 209.00, 8, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQK5hQDfkci2z3IWc-qBxtVU6KPcIMwYRc7lQ&s', 1),
(5, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 550.00, 18, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQK5hQDfkci2z3IWc-qBxtVU6KPcIMwYRc7lQ&s', 1),
(5, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 907.50, 8, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQK5hQDfkci2z3IWc-qBxtVU6KPcIMwYRc7lQ&s', 1),
(6, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 55.00, 18, 'https://bizweb.dktcdn.net/100/405/413/articles/ngoi-chua-tay-tang-thu-dau-mot-binh-duong.jpg?v=1695654021547', 1),
(6, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 96.25, 8, 'https://bizweb.dktcdn.net/100/405/413/articles/ngoi-chua-tay-tang-thu-dau-mot-binh-duong.jpg?v=1695654021547', 1),
(7, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 220.00, 18, 'https://bizweb.dktcdn.net/100/405/413/articles/ngoi-chua-tay-tang-thu-dau-mot-binh-duong.jpg?v=1695654021547', 1),
(7, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 363.00, 8, 'https://bizweb.dktcdn.net/100/405/413/articles/ngoi-chua-tay-tang-thu-dau-mot-binh-duong.jpg?v=1695654021547', 1),
(8, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 35.00, 18, 'https://media.baobinhphuoc.com.vn/upload/news/3_2021/b5_12320005032021.jpg', 1),
(8, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 59.75, 8, 'https://media.baobinhphuoc.com.vn/upload/news/3_2021/b5_12320005032021.jpg', 1),
(9, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 160.00, 18, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRxa7SzvqYuT8ZjhCcm7N3DyjfMyTL3BdJUuw&s', 1),
(9, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 319.50, 8, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRxa7SzvqYuT8ZjhCcm7N3DyjfMyTL3BdJUuw&s', 1),
(10, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 115.00, 18, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRxa7SzvqYuT8ZjhCcm7N3DyjfMyTL3BdJUuw&s', 1),
(10, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 227.75, 8, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRxa7SzvqYuT8ZjhCcm7N3DyjfMyTL3BdJUuw&s', 1),
(11, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 135.00, 18, 'https://quynhontourist.com/wp-content/uploads/2019/01/kinh-nghiem-du-lich-quy-nhon-1-ngay-quy-nhon-tourist.jpg', 1),
(11, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 269.75, 8, 'https://quynhontourist.com/wp-content/uploads/2019/01/kinh-nghiem-du-lich-quy-nhon-1-ngay-quy-nhon-tourist.jpg', 1),
(12, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 75.00, 18, 'https://quynhontourist.com/wp-content/uploads/2019/01/kinh-nghiem-du-lich-quy-nhon-1-ngay-quy-nhon-tourist.jpg', 1),
(12, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 141.00, 8, 'https://quynhontourist.com/wp-content/uploads/2019/01/kinh-nghiem-du-lich-quy-nhon-1-ngay-quy-nhon-tourist.jpg', 1),
(13, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 40.00, 18, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR3TOKOlNtvhExvWc2nlN8dZ6yeyH9KKd1kPw&s', 1),
(13, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 70.25, 8, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR3TOKOlNtvhExvWc2nlN8dZ6yeyH9KKd1kPw&s', 1),
(14, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 50.00, 18, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRS1BhO9oORxURb02dkvJIwVfm1Fy4TQFzJdg&s', 1),
(14, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 88.50, 8, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRS1BhO9oORxURb02dkvJIwVfm1Fy4TQFzJdg&s', 1),
(15, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 42.00, 18, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQrQ6YAFJJdX2oBI1bRf6xLlQoBezJNbvWUyw&s', 1),
(15, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 71.15, 8, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQrQ6YAFJJdX2oBI1bRf6xLlQoBezJNbvWUyw&s', 1),
(16, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 65.00, 18, 'https://owa.bestprice.vn/images/destinations/uploads/chua-phat-tich-600fc98393ec1.jpg', 1),
(16, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 117.25, 8, 'https://owa.bestprice.vn/images/destinations/uploads/chua-phat-tich-600fc98393ec1.jpg', 1),
(17, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 65.00, 18, 'https://gaohouse.vn/wp-content/uploads/2023/07/khu_du_lich_con_phung_de3cc60e04844e7da58abea32a4ddecd_grande.jpg', 1),
(17, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 111.75, 8, 'https://gaohouse.vn/wp-content/uploads/2023/07/khu_du_lich_con_phung_de3cc60e04844e7da58abea32a4ddecd_grande.jpg', 1),
(18, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 60.00, 18, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR8q5L6WXqDFFhtORzBnJg_oAuNoZL_HOk12A&s', 1),
(18, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 106.75, 8, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR8q5L6WXqDFFhtORzBnJg_oAuNoZL_HOk12A&s', 1),
(19, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 65.00, 18, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR8q5L6WXqDFFhtORzBnJg_oAuNoZL_HOk12A&s', 1),
(19, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 114.50, 8, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR8q5L6WXqDFFhtORzBnJg_oAuNoZL_HOk12A&s', 1),
(20, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 60.00, 18, 'https://diemdenantoan.sgtiepthi.vn/wp-content/uploads/2023/08/muicamau-9.jpg', 1),
(20, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 109.50, 8, 'https://diemdenantoan.sgtiepthi.vn/wp-content/uploads/2023/08/muicamau-9.jpg', 1),
(21, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 240.00, 18, 'https://vemekong.com/wp-content/uploads/2021/04/can-tho-bridge-vietnam-7a-1024x576.jpg', 1),
(21, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 427.00, 8, 'https://vemekong.com/wp-content/uploads/2021/04/can-tho-bridge-vietnam-7a-1024x576.jpg', 1),
(22, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 95.00, 18, 'https://vemekong.com/wp-content/uploads/2021/04/can-tho-bridge-vietnam-7a-1024x576.jpg', 1),
(22, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 174.75, 8, 'https://vemekong.com/wp-content/uploads/2021/04/can-tho-bridge-vietnam-7a-1024x576.jpg', 1),
(23, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 50.00, 18, 'https://sakos.vn/wp-content/uploads/2024/08/1-18.jpg', 1),
(23, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 91.25, 8, 'https://sakos.vn/wp-content/uploads/2024/08/1-18.jpg', 1),
(24, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 320.00, 18, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSigfgZFV4EvIXqI5SCa9MfMv9bGaePC9_0VQ&s', 1),
(24, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 501.50, 8, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSigfgZFV4EvIXqI5SCa9MfMv9bGaePC9_0VQ&s', 1),
(25, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 85.00, 18, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSigfgZFV4EvIXqI5SCa9MfMv9bGaePC9_0VQ&s', 1),
(25, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 145.50, 8, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSigfgZFV4EvIXqI5SCa9MfMv9bGaePC9_0VQ&s', 1);
GO
INSERT INTO ServiceItems (provider_id, item_name, description, capacity, base_price, total_quantity, image_url, is_active) VALUES
(26, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 75.00, 18, 'https://www.kynghidongduong.vn/images/product/img2/du-lich-chua-tam-chuc-kynghidongduong-004.jpg', 1),
(26, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 132.75, 8, 'https://www.kynghidongduong.vn/images/product/img2/du-lich-chua-tam-chuc-kynghidongduong-004.jpg', 1),
(27, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 280.00, 18, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRMHx0pkR_hUf4DaJq8ywbEqYONg2J014vbnw&s', 1),
(27, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 538.50, 8, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRMHx0pkR_hUf4DaJq8ywbEqYONg2J014vbnw&s', 1),
(28, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 175.00, 18, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRMHx0pkR_hUf4DaJq8ywbEqYONg2J014vbnw&s', 1),
(28, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 309.75, 8, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRMHx0pkR_hUf4DaJq8ywbEqYONg2J014vbnw&s', 1),
(29, N'Bàn Tiêu Chuẩn Đặc Sản Địa Phương (2-4 Khách)', N'Set thực đơn 5 món đặc trưng vùng miền kèm trà thảo mộc', 4, 15.00, 15, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRMHx0pkR_hUf4DaJq8ywbEqYONg2J014vbnw&s', 1),
(29, N'Phòng Tiệc VIP Gia Đình & Đoàn (8-10 Khách)', N'Không gian riêng tư sang trọng với thực đơn hải sản/đặc sản 8 món cao cấp', 10, 45.00, 6, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRMHx0pkR_hUf4DaJq8ywbEqYONg2J014vbnw&s', 1),
(30, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 70.00, 18, 'https://lh5.googleusercontent.com/proxy/sF7ugItIUxhPD4gRthgCfsONGinLrN4hEqo_HzazT8C3WqdNtM-xAkxSX-huljbHsrCQLUpdXEgl5zs6Ne7fTaq__2Y', 1),
(30, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 127.75, 8, 'https://lh5.googleusercontent.com/proxy/sF7ugItIUxhPD4gRthgCfsONGinLrN4hEqo_HzazT8C3WqdNtM-xAkxSX-huljbHsrCQLUpdXEgl5zs6Ne7fTaq__2Y', 1),
(31, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 110.00, 18, 'https://lh5.googleusercontent.com/proxy/sF7ugItIUxhPD4gRthgCfsONGinLrN4hEqo_HzazT8C3WqdNtM-xAkxSX-huljbHsrCQLUpdXEgl5zs6Ne7fTaq__2Y', 1),
(31, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 209.00, 8, 'https://lh5.googleusercontent.com/proxy/sF7ugItIUxhPD4gRthgCfsONGinLrN4hEqo_HzazT8C3WqdNtM-xAkxSX-huljbHsrCQLUpdXEgl5zs6Ne7fTaq__2Y', 1),
(32, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 95.00, 18, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQYz1fmShZLDoqjX0N9o-8uDiP5fvlaUGP4Ow&s', 1),
(32, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 163.75, 8, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQYz1fmShZLDoqjX0N9o-8uDiP5fvlaUGP4Ow&s', 1),
(33, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 105.00, 18, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQYz1fmShZLDoqjX0N9o-8uDiP5fvlaUGP4Ow&s', 1),
(33, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 184.75, 8, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQYz1fmShZLDoqjX0N9o-8uDiP5fvlaUGP4Ow&s', 1),
(34, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 38.00, 18, 'https://media.thanhtra.com.vn/public/data/images/0/2022/02/19/travan/pho%CC%82%CC%81-hie%CC%82%CC%81n-1.jpeg', 1),
(34, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 63.85, 8, 'https://media.thanhtra.com.vn/public/data/images/0/2022/02/19/travan/pho%CC%82%CC%81-hie%CC%82%CC%81n-1.jpeg', 1),
(35, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 55.00, 18, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRpzhFtGutS_W02Fr-0hiSq89Y7JzA_vKdnSA&s', 1),
(35, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 99.00, 8, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRpzhFtGutS_W02Fr-0hiSq89Y7JzA_vKdnSA&s', 1),
(36, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 125.00, 18, 'https://vietrapro.com/wp-content/uploads/2017/05/bai-bien-do-son-hai-phong.jpg', 1),
(36, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 243.25, 8, 'https://vietrapro.com/wp-content/uploads/2017/05/bai-bien-do-son-hai-phong.jpg', 1),
(37, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 85.00, 18, 'https://vietrapro.com/wp-content/uploads/2017/05/bai-bien-do-son-hai-phong.jpg', 1),
(37, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 153.75, 8, 'https://vietrapro.com/wp-content/uploads/2017/05/bai-bien-do-son-hai-phong.jpg', 1),
(38, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 38.00, 18, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRCuDRxQuW4UyoIJKAcItE_ahWHE3_moYpOXg&s', 1),
(38, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 66.60, 8, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRCuDRxQuW4UyoIJKAcItE_ahWHE3_moYpOXg&s', 1),
(39, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 150.00, 18, 'https://www.uncovervietnam.com/wp-content/uploads/2021/06/bai-dai-beach-cam-ranh-vietnam.jpg', 1),
(39, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 298.50, 8, 'https://www.uncovervietnam.com/wp-content/uploads/2021/06/bai-dai-beach-cam-ranh-vietnam.jpg', 1),
(40, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 165.00, 18, 'https://www.uncovervietnam.com/wp-content/uploads/2021/06/bai-dai-beach-cam-ranh-vietnam.jpg', 1),
(40, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 321.75, 8, 'https://www.uncovervietnam.com/wp-content/uploads/2021/06/bai-dai-beach-cam-ranh-vietnam.jpg', 1),
(41, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 135.00, 18, 'https://www.uncovervietnam.com/wp-content/uploads/2021/06/bai-dai-beach-cam-ranh-vietnam.jpg', 1),
(41, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 253.25, 8, 'https://www.uncovervietnam.com/wp-content/uploads/2021/06/bai-dai-beach-cam-ranh-vietnam.jpg', 1),
(42, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 320.00, 18, 'https://vietnam.travel/sites/default/files/inline-images/du-lich-phu-quoc-thang-10-.jpeg', 1),
(42, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 611.50, 8, 'https://vietnam.travel/sites/default/files/inline-images/du-lich-phu-quoc-thang-10-.jpeg', 1),
(43, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 140.00, 18, 'https://vietnam.travel/sites/default/files/inline-images/du-lich-phu-quoc-thang-10-.jpeg', 1),
(43, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 272.00, 8, 'https://vietnam.travel/sites/default/files/inline-images/du-lich-phu-quoc-thang-10-.jpeg', 1),
(44, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 55.00, 18, 'https://vietnam.travel/sites/default/files/inline-images/du-lich-phu-quoc-thang-10-.jpeg', 1),
(44, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 96.25, 8, 'https://vietnam.travel/sites/default/files/inline-images/du-lich-phu-quoc-thang-10-.jpeg', 1),
(45, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 38.00, 18, 'https://tse1.mm.bing.net/th?id=OIP.RzH7A5ksQ9692U5WrfW10gHaFu&pid=Api&P=0&h=220', 1),
(45, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 66.60, 8, 'https://tse1.mm.bing.net/th?id=OIP.RzH7A5ksQ9692U5WrfW10gHaFu&pid=Api&P=0&h=220', 1),
(46, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 55.00, 18, 'https://www.kynghidongduong.vn/userfiles/images/Vietnam/Sapa/deo-o-quy-ho-sapa-kynghidongduong.vn%20(02).jpg', 1),
(46, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 99.00, 8, 'https://www.kynghidongduong.vn/userfiles/images/Vietnam/Sapa/deo-o-quy-ho-sapa-kynghidongduong.vn%20(02).jpg', 1),
(47, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 45.00, 18, 'https://disantrangan.vn/wp-content/uploads/2021/05/lang_noi_tan_lap_18-1600x1066.jpg', 1),
(47, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 80.75, 8, 'https://disantrangan.vn/wp-content/uploads/2021/05/lang_noi_tan_lap_18-1600x1066.jpg', 1),
(48, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 185.00, 18, 'https://limtravel.vn/wp-content/uploads/2020/10/tour-leo-nui-fansipan-3-1.jpg', 1),
(48, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 347.25, 8, 'https://limtravel.vn/wp-content/uploads/2020/10/tour-leo-nui-fansipan-3-1.jpg', 1),
(49, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 240.00, 18, 'https://limtravel.vn/wp-content/uploads/2020/10/tour-leo-nui-fansipan-3-1.jpg', 1),
(49, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 394.00, 8, 'https://limtravel.vn/wp-content/uploads/2020/10/tour-leo-nui-fansipan-3-1.jpg', 1),
(50, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 175.00, 18, 'https://tse3.mm.bing.net/th?id=OIP.chmIO_bl-TWTEivpGFWdCAHaFj&pid=Api&P=0&h=220', 1),
(50, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 326.25, 8, 'https://tse3.mm.bing.net/th?id=OIP.chmIO_bl-TWTEivpGFWdCAHaFj&pid=Api&P=0&h=220', 1);
GO
INSERT INTO ServiceItems (provider_id, item_name, description, capacity, base_price, total_quantity, image_url, is_active) VALUES
(51, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 155.00, 18, 'https://tse3.mm.bing.net/th?id=OIP.chmIO_bl-TWTEivpGFWdCAHaFj&pid=Api&P=0&h=220', 1),
(51, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 284.25, 8, 'https://tse3.mm.bing.net/th?id=OIP.chmIO_bl-TWTEivpGFWdCAHaFj&pid=Api&P=0&h=220', 1),
(52, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 60.00, 18, 'https://cdn.vntrip.vn/cam-nang/wp-content/uploads/2017/03/Tam-Thanh.jpg', 1),
(52, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 106.75, 8, 'https://cdn.vntrip.vn/cam-nang/wp-content/uploads/2017/03/Tam-Thanh.jpg', 1),
(53, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 50.00, 18, 'https://photo-cms-vovworld.zadn.vn/w500/Uploaded/vovworld/yzfsm/2020_01_10/kpvn014_AXJU.jpg', 1),
(53, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 91.25, 8, 'https://photo-cms-vovworld.zadn.vn/w500/Uploaded/vovworld/yzfsm/2020_01_10/kpvn014_AXJU.jpg', 1),
(54, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 105.00, 18, 'https://tse3.mm.bing.net/th?id=OIP.3gHvKfVcK1kovpdqLo2OtwAAAA&pid=Api&P=0&h=220', 1),
(54, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 195.75, 8, 'https://tse3.mm.bing.net/th?id=OIP.3gHvKfVcK1kovpdqLo2OtwAAAA&pid=Api&P=0&h=220', 1),
(55, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 65.00, 18, 'https://tse3.mm.bing.net/th?id=OIP.3gHvKfVcK1kovpdqLo2OtwAAAA&pid=Api&P=0&h=220', 1),
(55, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 117.25, 8, 'https://tse3.mm.bing.net/th?id=OIP.3gHvKfVcK1kovpdqLo2OtwAAAA&pid=Api&P=0&h=220', 1),
(56, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 115.00, 18, 'https://dulichninhbinh.com.vn/mypicture/images/2020/10/Trang-An-2.jpg', 1),
(56, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 205.75, 8, 'https://dulichninhbinh.com.vn/mypicture/images/2020/10/Trang-An-2.jpg', 1),
(57, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 145.00, 18, 'https://dulichninhbinh.com.vn/mypicture/images/2020/10/Trang-An-2.jpg', 1),
(57, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 241.25, 8, 'https://dulichninhbinh.com.vn/mypicture/images/2020/10/Trang-An-2.jpg', 1),
(58, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 750.00, 18, 'https://tse1.mm.bing.net/th?id=OIP.1gJ08quIQVapIDmYLV1GRgHaE7&pid=Api&P=0&h=220', 1),
(58, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 1327.50, 8, 'https://tse1.mm.bing.net/th?id=OIP.1gJ08quIQVapIDmYLV1GRgHaE7&pid=Api&P=0&h=220', 1),
(59, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 65.00, 18, 'https://tse1.mm.bing.net/th?id=OIP.1gJ08quIQVapIDmYLV1GRgHaE7&pid=Api&P=0&h=220', 1),
(59, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 117.25, 8, 'https://tse1.mm.bing.net/th?id=OIP.1gJ08quIQVapIDmYLV1GRgHaE7&pid=Api&P=0&h=220', 1),
(60, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 95.00, 18, 'https://tse4.mm.bing.net/th?id=OIP.14_huh2INyBfjWTu11d8hAHaDX&pid=Api&P=0&h=220', 1),
(60, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 174.75, 8, 'https://tse4.mm.bing.net/th?id=OIP.14_huh2INyBfjWTu11d8hAHaDX&pid=Api&P=0&h=220', 1),
(61, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 60.00, 18, 'https://tse4.mm.bing.net/th?id=OIP.14_huh2INyBfjWTu11d8hAHaDX&pid=Api&P=0&h=220', 1),
(61, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 106.75, 8, 'https://tse4.mm.bing.net/th?id=OIP.14_huh2INyBfjWTu11d8hAHaDX&pid=Api&P=0&h=220', 1),
(62, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 380.00, 18, 'https://tse4.mm.bing.net/th?id=OIP.wBFmyTIu6USelBkHI5SOBQHaE7&pid=Api&P=0&h=220', 1),
(62, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 693.50, 8, 'https://tse4.mm.bing.net/th?id=OIP.wBFmyTIu6USelBkHI5SOBQHaE7&pid=Api&P=0&h=220', 1),
(63, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 60.00, 18, 'https://tse4.mm.bing.net/th?id=OIP.wBFmyTIu6USelBkHI5SOBQHaE7&pid=Api&P=0&h=220', 1),
(63, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 109.50, 8, 'https://tse4.mm.bing.net/th?id=OIP.wBFmyTIu6USelBkHI5SOBQHaE7&pid=Api&P=0&h=220', 1),
(64, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 95.00, 18, 'https://tse4.mm.bing.net/th?id=OIP.JdKfzuou2kznDok9wau7EQHaD8&pid=Api&P=0&h=220', 1),
(64, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 180.25, 8, 'https://tse4.mm.bing.net/th?id=OIP.JdKfzuou2kznDok9wau7EQHaD8&pid=Api&P=0&h=220', 1),
(65, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 75.00, 18, 'https://tse4.mm.bing.net/th?id=OIP.JdKfzuou2kznDok9wau7EQHaD8&pid=Api&P=0&h=220', 1),
(65, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 132.75, 8, 'https://tse4.mm.bing.net/th?id=OIP.JdKfzuou2kznDok9wau7EQHaD8&pid=Api&P=0&h=220', 1),
(66, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 650.00, 18, 'http://surl.li/tocerf', 1),
(66, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 1172.50, 8, 'http://surl.li/tocerf', 1),
(67, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 180.00, 18, 'http://surl.li/tocerf', 1),
(67, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 312.00, 8, 'http://surl.li/tocerf', 1),
(68, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 48.00, 18, 'http://surl.li/xvbmjs', 1),
(68, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 84.85, 8, 'http://surl.li/xvbmjs', 1),
(69, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 135.00, 18, 'http://surl.li/oadeki', 1),
(69, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 258.75, 8, 'http://surl.li/oadeki', 1),
(70, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 75.00, 18, 'http://surl.li/oadeki', 1),
(70, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 141.00, 8, 'http://surl.li/oadeki', 1),
(71, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 48.00, 18, 'http://surl.li/mebyuu', 1),
(71, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 84.85, 8, 'http://surl.li/mebyuu', 1),
(72, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 35.00, 18, 'http://surl.li/sgckjk', 1),
(72, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 62.50, 8, 'http://surl.li/sgckjk', 1),
(73, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 110.00, 18, 'http://surl.li/dzxuss', 1),
(73, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 192.50, 8, 'http://surl.li/dzxuss', 1),
(74, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 290.00, 18, 'http://surl.li/xyzzzd', 1),
(74, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 559.50, 8, 'http://surl.li/xyzzzd', 1),
(75, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 145.00, 18, 'http://surl.li/xyzzzd', 1),
(75, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 263.25, 8, 'http://surl.li/xyzzzd', 1);
GO
INSERT INTO ServiceItems (provider_id, item_name, description, capacity, base_price, total_quantity, image_url, is_active) VALUES
(76, N'Bàn Tiêu Chuẩn Đặc Sản Địa Phương (2-4 Khách)', N'Set thực đơn 5 món đặc trưng vùng miền kèm trà thảo mộc', 4, 18.00, 15, 'http://surl.li/xyzzzd', 1),
(76, N'Phòng Tiệc VIP Gia Đình & Đoàn (8-10 Khách)', N'Không gian riêng tư sang trọng với thực đơn hải sản/đặc sản 8 món cao cấp', 10, 55.00, 6, 'http://surl.li/xyzzzd', 1),
(77, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 115.00, 18, 'http://surl.li/fpkeqm', 1),
(77, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 222.25, 8, 'http://surl.li/fpkeqm', 1),
(78, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 85.00, 18, 'http://surl.li/fpkeqm', 1),
(78, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 145.50, 8, 'http://surl.li/fpkeqm', 1),
(79, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 45.00, 18, 'http://surl.li/ivqjww', 1),
(79, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 80.75, 8, 'http://surl.li/ivqjww', 1),
(80, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 48.00, 18, 'http://surl.li/uizspq', 1),
(80, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 87.60, 8, 'http://surl.li/uizspq', 1),
(81, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 420.00, 18, 'http://surl.li/hwchra', 1),
(81, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 794.00, 8, 'http://surl.li/hwchra', 1),
(82, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 195.00, 18, 'http://surl.li/hwchra', 1),
(82, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 340.75, 8, 'http://surl.li/hwchra', 1),
(83, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 75.00, 18, 'http://surl.li/rvmwpj', 1),
(83, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 130.00, 8, 'http://surl.li/rvmwpj', 1),
(84, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 35.00, 18, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRDwAYvrczPEgIMA3BxZk7FuuDVdr_85Y0Sbg&s', 1),
(84, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 59.75, 8, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRDwAYvrczPEgIMA3BxZk7FuuDVdr_85Y0Sbg&s', 1),
(85, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 75.00, 18, 'https://mia.vn/media/uploads/blog-du-lich/thac-ban-ba-04-1699834746.jpeg', 1),
(85, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 132.75, 8, 'https://mia.vn/media/uploads/blog-du-lich/thac-ban-ba-04-1699834746.jpeg', 1),
(86, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 75.00, 18, 'http://surl.li/zaoqyj', 1),
(86, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 135.50, 8, 'http://surl.li/zaoqyj', 1),
(87, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 55.00, 18, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSo8bVAfvIhdi7Rohc1LwF3awMwhDQ6U-yUKw&s', 1),
(87, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 96.25, 8, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSo8bVAfvIhdi7Rohc1LwF3awMwhDQ6U-yUKw&s', 1),
(88, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 120.00, 18, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRprv_3BsUfM_Bu9DQrCo3VUSDatb5a73--PQ&s', 1),
(88, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 241.00, 8, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRprv_3BsUfM_Bu9DQrCo3VUSDatb5a73--PQ&s', 1),
(89, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 75.00, 18, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRprv_3BsUfM_Bu9DQrCo3VUSDatb5a73--PQ&s', 1),
(89, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 135.50, 8, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRprv_3BsUfM_Bu9DQrCo3VUSDatb5a73--PQ&s', 1),
(90, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 165.00, 18, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRK66m6GnUSJ7OdjdD2BIgcEkNxillIq3zJeg&s', 1),
(90, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 288.75, 8, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRK66m6GnUSJ7OdjdD2BIgcEkNxillIq3zJeg&s', 1),
(91, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 52.00, 18, 'https://dienbientv.vn/dataimages/201907/original/images2790806_29.jpg', 1),
(91, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 94.90, 8, 'https://dienbientv.vn/dataimages/201907/original/images2790806_29.jpg', 1),
(92, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 480.00, 18, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTM6kdP5kHtS7vvCKTyaUeiWlHxo7LRW9HAeg&s', 1),
(92, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 958.50, 8, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTM6kdP5kHtS7vvCKTyaUeiWlHxo7LRW9HAeg&s', 1),
(93, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 115.00, 18, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTM6kdP5kHtS7vvCKTyaUeiWlHxo7LRW9HAeg&s', 1),
(93, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 211.25, 8, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTM6kdP5kHtS7vvCKTyaUeiWlHxo7LRW9HAeg&s', 1),
(94, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 165.00, 18, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTM6kdP5kHtS7vvCKTyaUeiWlHxo7LRW9HAeg&s', 1),
(94, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 305.25, 8, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTM6kdP5kHtS7vvCKTyaUeiWlHxo7LRW9HAeg&s', 1),
(95, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 110.00, 18, 'https://cdn.tgdd.vn/Files/2023/09/28/1549550/du-lich-buon-don-dak-lak-7-dia-diem-khong-the-bo-lo-202309282152153920.jpg', 1),
(95, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 181.50, 8, 'https://cdn.tgdd.vn/Files/2023/09/28/1549550/du-lich-buon-don-dak-lak-7-dia-diem-khong-the-bo-lo-202309282152153920.jpg', 1),
(96, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 60.00, 18, 'https://cdn.tgdd.vn/Files/2023/09/28/1549550/du-lich-buon-don-dak-lak-7-dia-diem-khong-the-bo-lo-202309282152153920.jpg', 1),
(96, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 109.50, 8, 'https://cdn.tgdd.vn/Files/2023/09/28/1549550/du-lich-buon-don-dak-lak-7-dia-diem-khong-the-bo-lo-202309282152153920.jpg', 1),
(97, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 48.00, 18, 'https://vcdn1-dulich.vnecdn.net/2023/09/18/thac-lieng-nung-ha-the-bao-169-4064-1297-1695029127.jpg?w=1200&h=0&q=100&dpr=1&fit=crop&s=PEGSVxss36taUtg2gGqjxA', 1),
(97, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 84.85, 8, 'https://vcdn1-dulich.vnecdn.net/2023/09/18/thac-lieng-nung-ha-the-bao-169-4064-1297-1695029127.jpg?w=1200&h=0&q=100&dpr=1&fit=crop&s=PEGSVxss36taUtg2gGqjxA', 1),
(98, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 85.00, 18, 'https://cattiennationalpark.com.vn/wp-content/uploads/2023/03/word-image-6772-3-768x512.jpeg', 1),
(98, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 145.50, 8, 'https://cattiennationalpark.com.vn/wp-content/uploads/2023/03/word-image-6772-3-768x512.jpeg', 1),
(99, N'Deluxe Double / Twin Room', N'Diện tích 32m2, 1 giường đôi lớn hoặc 2 giường đơn, cửa sổ thoáng mát, bao gồm ăn sáng', 2, 38.00, 18, 'https://tainguyenvamoitruong.vn/images/news/lg-danh-gia-tac-dong-cua-nguoi-dan-den-khu-vuc-vuon-quoc-gia-tram-chim-tai-xa-phu-tho-phu-duc-huyen-tam-nong-tinh-dong-thap_566.jpg', 1),
(99, N'Executive Suite Family', N'Diện tích 58m2, ban công view đẹp, khu vực tiếp khách riêng, bao gồm buffet sáng cho 4 khách', 4, 66.60, 8, 'https://tainguyenvamoitruong.vn/images/news/lg-danh-gia-tac-dong-cua-nguoi-dan-den-khu-vuc-vuon-quoc-gia-tram-chim-tai-xa-phu-tho-phu-duc-huyen-tam-nong-tinh-dong-thap_566.jpg', 1);
GO

-- 7. DỮ LIỆU ĐỘI XE VẬN CHUYỂN (Vehicles)
INSERT INTO Vehicles (vehicle_name, vehicle_type, license_plate, total_seats, amenities, description, thumbnail_url, is_active) VALUES
(N'DCar Limousine VIP 9 Chỗ', 'Limousine', '29B-888.01', 9, N'Ghế massage Boeing, Wifi 5G, Cổng sạc USB, Nước suối & Khăn lạnh', N'Dòng xe Limousine hạng thương gia chuyên tuyến ngắn và trung bình, đưa đón tận nơi.', NULL, 1),
(N'Solati Limousine 11 Chỗ', 'Limousine', '51B-777.02', 11, N'Khoang hành khách rộng rãi, Ghế da cao cấp ngả 135 độ, Tivi LED, Wifi miễn phí', N'Phù hợp cho nhóm gia đình và khách du lịch tuyến liên tỉnh thoải mái.', NULL, 1),
(N'Xe Giường Nằm Cabin Đôi 22 Phòng', 'SleeperBus', '29B-999.03', 22, N'Cabin riêng có rèm che, Màn hình giải trí riêng, Đèn đọc sách, Chăn gối cao cấp', N'Chuyên phục vụ các tuyến đường dài liên tỉnh ban đêm như Hà Nội - Sa Pa, Hà Giang, Đà Nẵng.', NULL, 1),
(N'Xe Giường Nằm Cao Cấp 34 Giường', 'SleeperBus', '51B-666.04', 34, N'Giường bọc da êm ái, Điều hòa 2 chiều, Nước uống & Khăn lạnh miễn phí', N'Tuyến xe khách giường nằm chất lượng cao kết nối TP.HCM đi miền Tây và Tây Nguyên.', NULL, 1),
(N'Hyundai Universe 29 Chỗ', 'TouristCar', '43B-555.05', 29, N'Hệ thống giảm xóc bầu hơi êm ái, Micro hướng dẫn viên, Khoang hành lý lớn', N'Xe du lịch chuyên dụng phục vụ các đoàn tour trọn gói 2N1Đ, 3N2Đ.', NULL, 1),
(N'Thaco Bluesky 45 Chỗ', 'TouristCar', '30F-444.06', 45, N'Không gian rộng rãi, Điều hòa công suất lớn, Ghế ngả bọc nỉ cao cấp', N'Xe du lịch cỡ lớn phục vụ các đoàn khách số lượng đông tham quan liên tuyến.', NULL, 1);
GO

-- 8. DỮ LIỆU 62 TUYẾN VẬN CHUYỂN LIÊN TỈNH PHỦ KHẮP 63 TỈNH THÀNH (TransportRoutes)
INSERT INTO TransportRoutes (departure_location_id, destination_location_id, distance_km, estimated_duration, route_description) VALUES
(18, 23, 120.00, N'1 giờ 45 phút', N'Cao tốc Hà Nội - Hải Phòng (QL5B)'),
(18, 42, 165.00, N'2 giờ 15 phút', N'Cao tốc Hà Nội - Hải Phòng - Hạ Long - Vân Đồn'),
(18, 30, 315.00, N'5 giờ 00 phút', N'Cao tốc Nội Bài - Lào Cai (CT05) lên Sa Pa'),
(18, 35, 95.00, N'1 giờ 30 phút', N'Cao tốc Pháp Vân - Cầu Giẽ - Ninh Bình'),
(18, 16, 300.00, N'6 giờ 30 phút', N'Cao tốc Nội Bài - Lào Cai - Quốc lộ 2 đi Hà Giang'),
(18, 45, 190.00, N'4 giờ 30 phút', N'Đại lộ Thăng Long - Quốc lộ 6 đi Mộc Châu, Sơn La'),
(18, 12, 280.00, N'6 giờ 00 phút', N'Cao tốc Hà Nội - Thái Nguyên - Bắc Kạn - Cao Bằng'),
(18, 9, 165.00, N'3 giờ 30 phút', N'Cao tốc Hà Nội - Thái Nguyên - Chợ Mới - Hồ Ba Bể'),
(18, 58, 450.00, N'9 giờ 30 phút', N'Quốc lộ 6 qua Hòa Bình - Sơn La - Đèo Pha Đin'),
(18, 28, 420.00, N'8 giờ 30 phút', N'Cao tốc Nội Bài - Lào Cai - Đèo Ô Quy Hồ - Lai Châu'),
(18, 57, 260.00, N'5 giờ 30 phút', N'Cao tốc Nội Bài - Lào Cai - Quốc lộ 32 đi Mù Cang Chải'),
(18, 20, 135.00, N'3 giờ 00 phút', N'Đại lộ Thăng Long - Quốc lộ 6 đi Mai Châu'),
(18, 56, 75.00, N'1 giờ 30 phút', N'Cao tốc Nội Bài - Lào Cai - Quốc lộ 2B lên Tam Đảo'),
(18, 32, 155.00, N'2 giờ 30 phút', N'Cao tốc Hà Nội - Bắc Giang - Lạng Sơn'),
(18, 8, 55.00, N'1 giờ 00 phút', N'Cao tốc Hà Nội - Bắc Giang (CT01)'),
(18, 10, 35.00, N'45 phút', N'Quốc lộ 1A mới Hà Nội - Bắc Ninh'),
(18, 49, 80.00, N'1 giờ 20 phút', N'Cao tốc Hà Nội - Thái Nguyên (CT07)'),
(18, 53, 145.00, N'2 giờ 30 phút', N'Cao tốc Nội Bài - Lào Cai - Tuyên Quang'),
(18, 37, 90.00, N'1 giờ 30 phút', N'Cao tốc Nội Bài - Lào Cai đi Việt Trì / Thanh Thủy'),
(18, 22, 60.00, N'1 giờ 00 phút', N'Cao tốc Hà Nội - Hải Phòng'),
(18, 21, 45.00, N'55 phút', N'Đường liên tỉnh Hà Nội - Hưng Yên'),
(18, 17, 60.00, N'1 giờ 00 phút', N'Cao tốc Pháp Vân - Cầu Giẽ'),
(18, 33, 90.00, N'1 giờ 30 phút', N'Cao tốc Pháp Vân - Cầu Giẽ - Cao Bồ'),
(18, 48, 110.00, N'1 giờ 50 phút', N'Cao tốc Pháp Vân - Quốc lộ 10 đi Thái Bình'),
(18, 47, 160.00, N'2 giờ 30 phút', N'Cao tốc Pháp Vân - Mai Sơn - Quốc lộ 45'),
(18, 34, 300.00, N'4 giờ 45 phút', N'Cao tốc Bắc Nam phía Đông (Nghi Sơn - Diễn Châu)'),
(18, 19, 350.00, N'5 giờ 30 phút', N'Cao tốc Bắc Nam (Diễn Châu - Bãi Vọt)'),
(18, 39, 490.00, N'8 giờ 30 phút', N'Quốc lộ 1A / Cao tốc Bắc Nam đi Đồng Hới - Phong Nha'),
(59, 50, 95.00, N'2 giờ 00 phút', N'Hầm đường bộ Hải Vân - Cao tốc La Sơn - Túy Loan'),
(59, 40, 30.00, N'45 phút', N'Đường ven biển Trường Sa - Lạc Long Quân đi Hội An'),
(59, 43, 175.00, N'3 giờ 15 phút', N'Cao tốc Cam Lộ - La Sơn đi Đông Hà'),
(59, 41, 135.00, N'2 giờ 00 phút', N'Cao tốc Đà Nẵng - Quảng Ngãi (CT01)'),
(59, 6, 320.00, N'5 giờ 30 phút', N'Quốc lộ 1A ven biển miền Trung đi Quy Nhơn'),
(59, 38, 420.00, N'7 giờ 30 phút', N'Quốc lộ 1A qua đèo Cù Mông đi Tuy Hòa'),
(59, 25, 530.00, N'9 giờ 00 phút', N'Quốc lộ 1A qua đèo Cả đi Nha Trang'),
(59, 27, 290.00, N'6 giờ 00 phút', N'Đường Hồ Chí Minh (QL14) qua đèo Lò Xo'),
(59, 15, 340.00, N'6 giờ 45 phút', N'Đường Hồ Chí Minh đi Pleiku, Gia Lai'),
(59, 60, 520.00, N'9 giờ 30 phút', N'Đường Hồ Chí Minh đi Buôn Ma Thuột'),
(46, 2, 105.00, N'2 giờ 00 phút', N'Cao tốc TP.HCM - Long Thành - Dầu Giây - QL51'),
(46, 31, 305.00, N'6 giờ 00 phút', N'Cao tốc Dầu Giây - Liên Khương đi Đà Lạt'),
(46, 5, 185.00, N'2 giờ 45 phút', N'Cao tốc Dầu Giây - Phan Thiết đi Mũi Né'),
(46, 36, 330.00, N'5 giờ 15 phút', N'Cao tốc Phan Thiết - Vĩnh Hảo đi Phan Rang'),
(46, 25, 430.00, N'7 giờ 00 phút', N'Cao tốc Vĩnh Hảo - Cam Lâm - Nha Trang'),
(46, 60, 350.00, N'7 giờ 30 phút', N'Quốc lộ 14 qua Bình Phước - Đắk Nông đi Buôn Ma Thuột'),
(46, 61, 250.00, N'5 giờ 30 phút', N'Quốc lộ 14 đi Gia Nghĩa - Hồ Tà Đùng'),
(46, 4, 120.00, N'2 giờ 30 phút', N'Quốc lộ 13 - Quốc lộ 14 đi Đồng Xoài'),
(46, 3, 35.00, N'50 phút', N'Quốc lộ 13 / Đại lộ Bình Dương'),
(46, 62, 45.00, N'1 giờ 00 phút', N'Cao tốc TP.HCM - Long Thành - Quốc lộ 20 đi Cát Tiên'),
(46, 54, 95.00, N'2 giờ 00 phút', N'Quốc lộ 22 đi Núi Bà Đen - Tòa Thánh Tây Ninh'),
(46, 29, 50.00, N'1 giờ 10 phút', N'Cao tốc TP.HCM - Trung Lương đi Tân An / Tân Lập');
GO
INSERT INTO TransportRoutes (departure_location_id, destination_location_id, distance_km, estimated_duration, route_description) VALUES
(46, 51, 70.00, N'1 giờ 30 phút', N'Cao tốc TP.HCM - Trung Lương đi Mỹ Tho / Cái Bè'),
(46, 11, 85.00, N'1 giờ 45 phút', N'Cao tốc Trung Lương - Cầu Rạch Miễu đi Bến Tre'),
(46, 55, 135.00, N'2 giờ 30 phút', N'Cao tốc Trung Lương - Mỹ Thuận đi Vĩnh Long'),
(46, 14, 170.00, N'3 giờ 00 phút', N'Cao tốc Trung Lương - Mỹ Thuận - Cần Thơ'),
(46, 63, 145.00, N'2 giờ 45 phút', N'Cao tốc Trung Lương - Quốc lộ 30 đi Sa Đéc / Cao Lãnh'),
(46, 1, 235.00, N'4 giờ 45 phút', N'Cao tốc Lộ Tẻ - Rạch Sỏi đi Long Xuyên - Châu Đốc'),
(46, 26, 370.00, N'7 giờ 15 phút', N'Cao tốc Lộ Tẻ - Rạch Sỏi - Hà Tiên kết nối Phú Quốc'),
(46, 24, 195.00, N'3 giờ 30 phút', N'Cao tốc Cần Thơ - Vị Thanh, Hậu Giang'),
(46, 44, 230.00, N'4 giờ 15 phút', N'Quốc lộ 1A qua Cần Thơ đi Sóc Trăng'),
(46, 52, 130.00, N'2 giờ 45 phút', N'Quốc lộ 60 qua Bến Tre - Cầu Cổ Chiên đi Trà Vinh'),
(46, 7, 280.00, N'5 giờ 15 phút', N'Quốc lộ 1A đi TP. Bạc Liêu'),
(46, 13, 340.00, N'6 giờ 30 phút', N'Quốc lộ 1A / Quản Lộ - Phụng Hiệp đi Cà Mau');
GO

-- 9. DỮ LIỆU 124 CHUYẾN XE MỞ BÁN THEO NGÀY (Schedules)
INSERT INTO Schedules (route_id, vehicle_id, departure_date, departure_time, arrival_time, pickup_point, dropoff_point, ticket_price, available_seats, status) VALUES
(1, 1, DATEADD(DAY, 2, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Bến xe Nước Ngầm / Mỹ Đình, Hà Nội', N'Bến xe Thượng Lý / Trung tâm Hải Phòng', 14.00, 9, N'Mở bán'),
(1, 2, DATEADD(DAY, 2, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Bến xe Nước Ngầm / Mỹ Đình, Hà Nội', N'Bến xe Thượng Lý / Trung tâm Hải Phòng', 16.00, 11, N'Mở bán'),
(2, 1, DATEADD(DAY, 3, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Văn phòng 16 Hàng Chĩnh / Mỹ Đình, Hà Nội', N'Bến xe Bãi Cháy / Sun World Hạ Long', 18.00, 9, N'Mở bán'),
(2, 2, DATEADD(DAY, 3, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Văn phòng 16 Hàng Chĩnh / Mỹ Đình, Hà Nội', N'Bến xe Bãi Cháy / Sun World Hạ Long', 20.00, 11, N'Mở bán'),
(3, 3, DATEADD(DAY, 4, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Bến xe Mỹ Đình / Sân bay Nội Bài', N'Trung tâm Thị xã Sa Pa, Lào Cai', 22.00, 22, N'Mở bán'),
(3, 3, DATEADD(DAY, 4, CAST(GETDATE() AS DATE)), '21:00:00', NULL, N'Bến xe Mỹ Đình / Sân bay Nội Bài', N'Trung tâm Thị xã Sa Pa, Lào Cai', 24.00, 22, N'Mở bán'),
(4, 1, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Rạp Xiếc Trung Ương / Giáp Bát, Hà Nội', N'Bến thuyền Tràng An / Tam Cốc, Ninh Bình', 12.00, 9, N'Mở bán'),
(4, 2, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Rạp Xiếc Trung Ương / Giáp Bát, Hà Nội', N'Bến thuyền Tràng An / Tam Cốc, Ninh Bình', 14.00, 11, N'Mở bán'),
(5, 3, DATEADD(DAY, 6, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Bến xe Mỹ Đình, Hà Nội', N'Bến xe Trung tâm TP. Hà Giang', 20.00, 22, N'Mở bán'),
(5, 3, DATEADD(DAY, 6, CAST(GETDATE() AS DATE)), '21:00:00', NULL, N'Bến xe Mỹ Đình, Hà Nội', N'Bến xe Trung tâm TP. Hà Giang', 22.00, 22, N'Mở bán'),
(6, 1, DATEADD(DAY, 7, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Trung tâm Hội nghị Quốc gia, Hà Nội', N'Thị trấn Nông Trường Mộc Châu, Sơn La', 16.00, 9, N'Mở bán'),
(6, 2, DATEADD(DAY, 7, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Trung tâm Hội nghị Quốc gia, Hà Nội', N'Thị trấn Nông Trường Mộc Châu, Sơn La', 18.00, 11, N'Mở bán'),
(7, 3, DATEADD(DAY, 8, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Bến xe Mỹ Đình, Hà Nội', N'Trung tâm TP. Cao Bằng / Thác Bản Giốc', 21.00, 22, N'Mở bán'),
(7, 3, DATEADD(DAY, 8, CAST(GETDATE() AS DATE)), '21:00:00', NULL, N'Bến xe Mỹ Đình, Hà Nội', N'Trung tâm TP. Cao Bằng / Thác Bản Giốc', 23.00, 22, N'Mở bán'),
(8, 1, DATEADD(DAY, 2, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Bến xe Mỹ Đình, Hà Nội', N'Khu du lịch Hồ Ba Bể, Bắc Kạn', 15.00, 9, N'Mở bán'),
(8, 2, DATEADD(DAY, 2, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Bến xe Mỹ Đình, Hà Nội', N'Khu du lịch Hồ Ba Bể, Bắc Kạn', 17.00, 11, N'Mở bán'),
(9, 3, DATEADD(DAY, 3, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Bến xe Mỹ Đình, Hà Nội', N'Bến xe TP. Điện Biên Phủ', 28.00, 22, N'Mở bán'),
(9, 3, DATEADD(DAY, 3, CAST(GETDATE() AS DATE)), '21:00:00', NULL, N'Bến xe Mỹ Đình, Hà Nội', N'Bến xe TP. Điện Biên Phủ', 30.00, 22, N'Mở bán'),
(10, 3, DATEADD(DAY, 4, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Bến xe Mỹ Đình, Hà Nội', N'Bến xe Khách TP. Lai Châu', 26.00, 22, N'Mở bán'),
(10, 3, DATEADD(DAY, 4, CAST(GETDATE() AS DATE)), '21:00:00', NULL, N'Bến xe Mỹ Đình, Hà Nội', N'Bến xe Khách TP. Lai Châu', 28.00, 22, N'Mở bán'),
(11, 2, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Bến xe Mỹ Đình, Hà Nội', N'Trung tâm Mù Cang Chải, Yên Bái', 19.00, 11, N'Mở bán'),
(11, 3, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), '21:00:00', NULL, N'Bến xe Mỹ Đình, Hà Nội', N'Trung tâm Mù Cang Chải, Yên Bái', 21.00, 22, N'Mở bán'),
(12, 1, DATEADD(DAY, 6, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Nhà hát Lớn Hà Nội', N'Bản Lác, Mai Châu, Hòa Bình', 14.00, 9, N'Mở bán'),
(12, 2, DATEADD(DAY, 6, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Nhà hát Lớn Hà Nội', N'Bản Lác, Mai Châu, Hòa Bình', 16.00, 11, N'Mở bán'),
(13, 1, DATEADD(DAY, 7, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Số 1 Hoàng Quốc Việt, Hà Nội', N'Quảng trường Thị trấn Tam Đảo, Vĩnh Phúc', 11.00, 9, N'Mở bán'),
(13, 2, DATEADD(DAY, 7, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Số 1 Hoàng Quốc Việt, Hà Nội', N'Quảng trường Thị trấn Tam Đảo, Vĩnh Phúc', 13.00, 11, N'Mở bán'),
(14, 1, DATEADD(DAY, 8, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Bến xe Gia Lâm, Hà Nội', N'Trung tâm TP. Lạng Sơn / Cửa khẩu Hữu Nghị', 14.00, 9, N'Mở bán'),
(14, 2, DATEADD(DAY, 8, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Bến xe Gia Lâm, Hà Nội', N'Trung tâm TP. Lạng Sơn / Cửa khẩu Hữu Nghị', 16.00, 11, N'Mở bán'),
(15, 1, DATEADD(DAY, 2, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Bến xe Gia Lâm, Hà Nội', N'Quảng trường 3/2 TP. Bắc Giang', 9.00, 9, N'Mở bán'),
(15, 2, DATEADD(DAY, 2, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Bến xe Gia Lâm, Hà Nội', N'Quảng trường 3/2 TP. Bắc Giang', 11.00, 11, N'Mở bán'),
(16, 1, DATEADD(DAY, 3, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Bến xe Gia Lâm, Hà Nội', N'Ngã 6 TP. Bắc Ninh', 8.00, 9, N'Mở bán'),
(16, 2, DATEADD(DAY, 3, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Bến xe Gia Lâm, Hà Nội', N'Ngã 6 TP. Bắc Ninh', 10.00, 11, N'Mở bán'),
(17, 1, DATEADD(DAY, 4, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Bến xe Mỹ Đình, Hà Nội', N'Bến xe Trung tâm TP. Thái Nguyên', 10.00, 9, N'Mở bán'),
(17, 2, DATEADD(DAY, 4, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Bến xe Mỹ Đình, Hà Nội', N'Bến xe Trung tâm TP. Thái Nguyên', 12.00, 11, N'Mở bán'),
(18, 1, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Bến xe Mỹ Đình, Hà Nội', N'Trung tâm TP. Tuyên Quang', 13.00, 9, N'Mở bán'),
(18, 2, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Bến xe Mỹ Đình, Hà Nội', N'Trung tâm TP. Tuyên Quang', 15.00, 11, N'Mở bán'),
(19, 1, DATEADD(DAY, 6, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Bến xe Mỹ Đình, Hà Nội', N'Khu di tích Đền Hùng / Thanh Thủy, Phú Thọ', 11.00, 9, N'Mở bán'),
(19, 2, DATEADD(DAY, 6, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Bến xe Mỹ Đình, Hà Nội', N'Khu di tích Đền Hùng / Thanh Thủy, Phú Thọ', 13.00, 11, N'Mở bán'),
(20, 1, DATEADD(DAY, 7, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Bến xe Giáp Bát, Hà Nội', N'Trung tâm TP. Hải Dương', 9.00, 9, N'Mở bán'),
(20, 2, DATEADD(DAY, 7, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Bến xe Giáp Bát, Hà Nội', N'Trung tâm TP. Hải Dương', 11.00, 11, N'Mở bán'),
(21, 1, DATEADD(DAY, 8, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Bến xe Giáp Bát, Hà Nội', N'Khu di tích Phố Hiến, TP. Hưng Yên', 8.00, 9, N'Mở bán'),
(21, 2, DATEADD(DAY, 8, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Bến xe Giáp Bát, Hà Nội', N'Khu di tích Phố Hiến, TP. Hưng Yên', 10.00, 11, N'Mở bán'),
(22, 1, DATEADD(DAY, 2, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Bến xe Giáp Bát, Hà Nội', N'Chùa Tam Chúc / TP. Phủ Lý, Hà Nam', 9.00, 9, N'Mở bán'),
(22, 2, DATEADD(DAY, 2, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Bến xe Giáp Bát, Hà Nội', N'Chùa Tam Chúc / TP. Phủ Lý, Hà Nam', 11.00, 11, N'Mở bán'),
(23, 1, DATEADD(DAY, 3, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Bến xe Giáp Bát, Hà Nội', N'Trung tâm TP. Nam Định', 10.00, 9, N'Mở bán'),
(23, 2, DATEADD(DAY, 3, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Bến xe Giáp Bát, Hà Nội', N'Trung tâm TP. Nam Định', 12.00, 11, N'Mở bán'),
(24, 1, DATEADD(DAY, 4, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Bến xe Giáp Bát, Hà Nội', N'Bến xe TP. Thái Bình', 11.00, 9, N'Mở bán'),
(24, 2, DATEADD(DAY, 4, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Bến xe Giáp Bát, Hà Nội', N'Bến xe TP. Thái Bình', 13.00, 11, N'Mở bán'),
(25, 1, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Bến xe Nước Ngầm, Hà Nội', N'TP. Thanh Hóa / Biển Sầm Sơn', 14.00, 9, N'Mở bán'),
(25, 2, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Bến xe Nước Ngầm, Hà Nội', N'TP. Thanh Hóa / Biển Sầm Sơn', 16.00, 11, N'Mở bán');
GO
INSERT INTO Schedules (route_id, vehicle_id, departure_date, departure_time, arrival_time, pickup_point, dropoff_point, ticket_price, available_seats, status) VALUES
(26, 3, DATEADD(DAY, 6, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Bến xe Nước Ngầm, Hà Nội', N'TP. Vinh / Biển Cửa Lò, Nghệ An', 20.00, 22, N'Mở bán'),
(26, 3, DATEADD(DAY, 6, CAST(GETDATE() AS DATE)), '21:00:00', NULL, N'Bến xe Nước Ngầm, Hà Nội', N'TP. Vinh / Biển Cửa Lò, Nghệ An', 22.00, 22, N'Mở bán'),
(27, 3, DATEADD(DAY, 7, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Bến xe Nước Ngầm, Hà Nội', N'Trung tâm TP. Hà Tĩnh', 22.00, 22, N'Mở bán'),
(27, 3, DATEADD(DAY, 7, CAST(GETDATE() AS DATE)), '21:00:00', NULL, N'Bến xe Nước Ngầm, Hà Nội', N'Trung tâm TP. Hà Tĩnh', 24.00, 22, N'Mở bán'),
(28, 3, DATEADD(DAY, 8, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Bến xe Nước Ngầm, Hà Nội', N'TP. Đồng Hới / Phong Nha, Quảng Bình', 28.00, 22, N'Mở bán'),
(28, 3, DATEADD(DAY, 8, CAST(GETDATE() AS DATE)), '21:00:00', NULL, N'Bến xe Nước Ngầm, Hà Nội', N'TP. Đồng Hới / Phong Nha, Quảng Bình', 30.00, 22, N'Mở bán'),
(29, 1, DATEADD(DAY, 2, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Sân bay Quốc tế Đà Nẵng', N'Trung tâm TP. Huế (Bến thuyền Tòa Khâm)', 12.00, 9, N'Mở bán'),
(29, 2, DATEADD(DAY, 2, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Sân bay Quốc tế Đà Nẵng', N'Trung tâm TP. Huế (Bến thuyền Tòa Khâm)', 14.00, 11, N'Mở bán'),
(30, 1, DATEADD(DAY, 3, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Sân bay Quốc tế Đà Nẵng', N'Phố cổ Hội An, Quảng Nam', 10.00, 9, N'Mở bán'),
(30, 2, DATEADD(DAY, 3, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Sân bay Quốc tế Đà Nẵng', N'Phố cổ Hội An, Quảng Nam', 12.00, 11, N'Mở bán'),
(31, 2, DATEADD(DAY, 4, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Bến xe Trung tâm Đà Nẵng', N'TP. Đông Hà, Quảng Trị', 15.00, 11, N'Mở bán'),
(31, 2, DATEADD(DAY, 4, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Bến xe Trung tâm Đà Nẵng', N'TP. Đông Hà, Quảng Trị', 17.00, 11, N'Mở bán'),
(32, 1, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Bến xe Trung tâm Đà Nẵng', N'Trung tâm TP. Quảng Ngãi / Cảng Sa Kỳ', 13.00, 9, N'Mở bán'),
(32, 2, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Bến xe Trung tâm Đà Nẵng', N'Trung tâm TP. Quảng Ngãi / Cảng Sa Kỳ', 15.00, 11, N'Mở bán'),
(33, 3, DATEADD(DAY, 6, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Bến xe Trung tâm Đà Nẵng', N'Trung tâm TP. Quy Nhơn, Bình Định', 21.00, 22, N'Mở bán'),
(33, 3, DATEADD(DAY, 6, CAST(GETDATE() AS DATE)), '21:00:00', NULL, N'Bến xe Trung tâm Đà Nẵng', N'Trung tâm TP. Quy Nhơn, Bình Định', 23.00, 22, N'Mở bán'),
(34, 3, DATEADD(DAY, 7, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Bến xe Trung tâm Đà Nẵng', N'Trung tâm TP. Tuy Hòa, Phú Yên', 25.00, 22, N'Mở bán'),
(34, 3, DATEADD(DAY, 7, CAST(GETDATE() AS DATE)), '21:00:00', NULL, N'Bến xe Trung tâm Đà Nẵng', N'Trung tâm TP. Tuy Hòa, Phú Yên', 27.00, 22, N'Mở bán'),
(35, 3, DATEADD(DAY, 8, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Bến xe Trung tâm Đà Nẵng', N'Trung tâm TP. Nha Trang, Khánh Hòa', 30.00, 22, N'Mở bán'),
(35, 3, DATEADD(DAY, 8, CAST(GETDATE() AS DATE)), '21:00:00', NULL, N'Bến xe Trung tâm Đà Nẵng', N'Trung tâm TP. Nha Trang, Khánh Hòa', 32.00, 22, N'Mở bán'),
(36, 3, DATEADD(DAY, 2, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Bến xe Trung tâm Đà Nẵng', N'Trung tâm TP. Kon Tum', 20.00, 22, N'Mở bán'),
(36, 3, DATEADD(DAY, 2, CAST(GETDATE() AS DATE)), '21:00:00', NULL, N'Bến xe Trung tâm Đà Nẵng', N'Trung tâm TP. Kon Tum', 22.00, 22, N'Mở bán'),
(37, 3, DATEADD(DAY, 3, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Bến xe Trung tâm Đà Nẵng', N'Trung tâm TP. Pleiku, Gia Lai', 22.00, 22, N'Mở bán'),
(37, 3, DATEADD(DAY, 3, CAST(GETDATE() AS DATE)), '21:00:00', NULL, N'Bến xe Trung tâm Đà Nẵng', N'Trung tâm TP. Pleiku, Gia Lai', 24.00, 22, N'Mở bán'),
(38, 3, DATEADD(DAY, 4, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Bến xe Trung tâm Đà Nẵng', N'Trung tâm TP. Buôn Ma Thuột, Đắk Lắk', 29.00, 22, N'Mở bán'),
(38, 3, DATEADD(DAY, 4, CAST(GETDATE() AS DATE)), '21:00:00', NULL, N'Bến xe Trung tâm Đà Nẵng', N'Trung tâm TP. Buôn Ma Thuột, Đắk Lắk', 31.00, 22, N'Mở bán'),
(39, 1, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Sân bay Tân Sơn Nhất / Quận 1, TP.HCM', N'Bãi Sau Vũng Tàu / Hồ Tràm', 14.00, 9, N'Mở bán'),
(39, 2, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Sân bay Tân Sơn Nhất / Quận 1, TP.HCM', N'Bãi Sau Vũng Tàu / Hồ Tràm', 16.00, 11, N'Mở bán'),
(40, 3, DATEADD(DAY, 6, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Văn phòng Quận 1 / Bến xe Miền Đông Mới', N'Trung tâm TP. Đà Lạt, Lâm Đồng', 22.00, 22, N'Mở bán'),
(40, 3, DATEADD(DAY, 6, CAST(GETDATE() AS DATE)), '21:00:00', NULL, N'Văn phòng Quận 1 / Bến xe Miền Đông Mới', N'Trung tâm TP. Đà Lạt, Lâm Đồng', 24.00, 22, N'Mở bán'),
(41, 1, DATEADD(DAY, 7, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Quận 1, TP. Hồ Chí Minh', N'Mũi Né, TP. Phan Thiết, Bình Thuận', 16.00, 9, N'Mở bán'),
(41, 2, DATEADD(DAY, 7, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Quận 1, TP. Hồ Chí Minh', N'Mũi Né, TP. Phan Thiết, Bình Thuận', 18.00, 11, N'Mở bán'),
(42, 3, DATEADD(DAY, 8, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Bến xe Miền Đông Mới, TP.HCM', N'TP. Phan Rang - Tháp Chàm / Vĩnh Hy', 22.00, 22, N'Mở bán'),
(42, 3, DATEADD(DAY, 8, CAST(GETDATE() AS DATE)), '21:00:00', NULL, N'Bến xe Miền Đông Mới, TP.HCM', N'TP. Phan Rang - Tháp Chàm / Vĩnh Hy', 24.00, 22, N'Mở bán'),
(43, 3, DATEADD(DAY, 2, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Bến xe Miền Đông Mới, TP.HCM', N'Trung tâm TP. Nha Trang, Khánh Hòa', 26.00, 22, N'Mở bán'),
(43, 3, DATEADD(DAY, 2, CAST(GETDATE() AS DATE)), '21:00:00', NULL, N'Bến xe Miền Đông Mới, TP.HCM', N'Trung tâm TP. Nha Trang, Khánh Hòa', 28.00, 22, N'Mở bán'),
(44, 3, DATEADD(DAY, 3, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Bến xe Miền Đông, TP.HCM', N'Trung tâm TP. Buôn Ma Thuột, Đắk Lắk', 23.00, 22, N'Mở bán'),
(44, 3, DATEADD(DAY, 3, CAST(GETDATE() AS DATE)), '21:00:00', NULL, N'Bến xe Miền Đông, TP.HCM', N'Trung tâm TP. Buôn Ma Thuột, Đắk Lắk', 25.00, 22, N'Mở bán'),
(45, 2, DATEADD(DAY, 4, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Bến xe Miền Đông, TP.HCM', N'TP. Gia Nghĩa, Đắk Nông', 19.00, 11, N'Mở bán'),
(45, 3, DATEADD(DAY, 4, CAST(GETDATE() AS DATE)), '21:00:00', NULL, N'Bến xe Miền Đông, TP.HCM', N'TP. Gia Nghĩa, Đắk Nông', 21.00, 22, N'Mở bán'),
(46, 2, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Bến xe Miền Đông, TP.HCM', N'TP. Đồng Xoài, Bình Phước', 12.00, 11, N'Mở bán'),
(46, 2, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Bến xe Miền Đông, TP.HCM', N'TP. Đồng Xoài, Bình Phước', 14.00, 11, N'Mở bán'),
(47, 1, DATEADD(DAY, 6, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Quận 1, TP. Hồ Chí Minh', N'TP. Thủ Dầu Một / KDL Đại Nam, Bình Dương', 8.00, 9, N'Mở bán'),
(47, 2, DATEADD(DAY, 6, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Quận 1, TP. Hồ Chí Minh', N'TP. Thủ Dầu Một / KDL Đại Nam, Bình Dương', 10.00, 11, N'Mở bán'),
(48, 1, DATEADD(DAY, 7, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Quận 1, TP. Hồ Chí Minh', N'TP. Biên Hòa / VQG Cát Tiên, Đồng Nai', 10.00, 9, N'Mở bán'),
(48, 2, DATEADD(DAY, 7, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Quận 1, TP. Hồ Chí Minh', N'TP. Biên Hòa / VQG Cát Tiên, Đồng Nai', 12.00, 11, N'Mở bán'),
(49, 1, DATEADD(DAY, 8, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Công viên 23/9 Quận 1, TP.HCM', N'KDL Núi Bà Đen, TP. Tây Ninh', 12.00, 9, N'Mở bán'),
(49, 2, DATEADD(DAY, 8, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Công viên 23/9 Quận 1, TP.HCM', N'KDL Núi Bà Đen, TP. Tây Ninh', 14.00, 11, N'Mở bán'),
(50, 2, DATEADD(DAY, 2, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Bến xe Miền Tây, TP.HCM', N'TP. Tân An / Làng nổi Tân Lập, Long An', 9.00, 11, N'Mở bán'),
(50, 2, DATEADD(DAY, 2, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Bến xe Miền Tây, TP.HCM', N'TP. Tân An / Làng nổi Tân Lập, Long An', 11.00, 11, N'Mở bán');
GO
INSERT INTO Schedules (route_id, vehicle_id, departure_date, departure_time, arrival_time, pickup_point, dropoff_point, ticket_price, available_seats, status) VALUES
(51, 1, DATEADD(DAY, 3, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Bến xe Miền Tây, TP.HCM', N'TP. Mỹ Tho / Cái Bè, Tiền Giang', 11.00, 9, N'Mở bán'),
(51, 2, DATEADD(DAY, 3, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Bến xe Miền Tây, TP.HCM', N'TP. Mỹ Tho / Cái Bè, Tiền Giang', 13.00, 11, N'Mở bán'),
(52, 1, DATEADD(DAY, 4, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Bến xe Miền Tây, TP.HCM', N'Trung tâm TP. Bến Tre / Cồn Phụng', 12.00, 9, N'Mở bán'),
(52, 2, DATEADD(DAY, 4, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Bến xe Miền Tây, TP.HCM', N'Trung tâm TP. Bến Tre / Cồn Phụng', 14.00, 11, N'Mở bán'),
(53, 2, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Bến xe Miền Tây, TP.HCM', N'TP. Vĩnh Long / Cù Lao An Bình', 14.00, 11, N'Mở bán'),
(53, 2, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Bến xe Miền Tây, TP.HCM', N'TP. Vĩnh Long / Cù Lao An Bình', 16.00, 11, N'Mở bán'),
(54, 1, DATEADD(DAY, 6, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Bến xe Miền Tây, TP.HCM', N'Bến Ninh Kiều / Bến xe Trung tâm Cần Thơ', 16.00, 9, N'Mở bán'),
(54, 2, DATEADD(DAY, 6, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Bến xe Miền Tây, TP.HCM', N'Bến Ninh Kiều / Bến xe Trung tâm Cần Thơ', 18.00, 11, N'Mở bán'),
(55, 2, DATEADD(DAY, 7, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Bến xe Miền Tây, TP.HCM', N'Làng hoa Sa Đéc / TP. Cao Lãnh, Đồng Tháp', 14.00, 11, N'Mở bán'),
(55, 2, DATEADD(DAY, 7, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Bến xe Miền Tây, TP.HCM', N'Làng hoa Sa Đéc / TP. Cao Lãnh, Đồng Tháp', 16.00, 11, N'Mở bán'),
(56, 3, DATEADD(DAY, 8, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Bến xe Miền Tây, TP.HCM', N'TP. Châu Đốc / Núi Cấm, An Giang', 18.00, 22, N'Mở bán'),
(56, 2, DATEADD(DAY, 8, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Bến xe Miền Tây, TP.HCM', N'TP. Châu Đốc / Núi Cấm, An Giang', 20.00, 11, N'Mở bán'),
(57, 3, DATEADD(DAY, 2, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Bến xe Miền Tây, TP.HCM', N'Bến tàu Rạch Giá / Hà Tiên - Phú Quốc', 26.00, 22, N'Mở bán'),
(57, 3, DATEADD(DAY, 2, CAST(GETDATE() AS DATE)), '21:00:00', NULL, N'Bến xe Miền Tây, TP.HCM', N'Bến tàu Rạch Giá / Hà Tiên - Phú Quốc', 28.00, 22, N'Mở bán'),
(58, 2, DATEADD(DAY, 3, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Bến xe Miền Tây, TP.HCM', N'TP. Vị Thanh, Hậu Giang', 16.00, 11, N'Mở bán'),
(58, 2, DATEADD(DAY, 3, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Bến xe Miền Tây, TP.HCM', N'TP. Vị Thanh, Hậu Giang', 18.00, 11, N'Mở bán'),
(59, 2, DATEADD(DAY, 4, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Bến xe Miền Tây, TP.HCM', N'Trung tâm TP. Sóc Trăng', 17.00, 11, N'Mở bán'),
(59, 2, DATEADD(DAY, 4, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Bến xe Miền Tây, TP.HCM', N'Trung tâm TP. Sóc Trăng', 19.00, 11, N'Mở bán'),
(60, 2, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Bến xe Miền Tây, TP.HCM', N'Trung tâm TP. Trà Vinh', 14.00, 11, N'Mở bán'),
(60, 2, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Bến xe Miền Tây, TP.HCM', N'Trung tâm TP. Trà Vinh', 16.00, 11, N'Mở bán'),
(61, 3, DATEADD(DAY, 6, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Bến xe Miền Tây, TP.HCM', N'Trung tâm TP. Bạc Liêu', 19.00, 22, N'Mở bán'),
(61, 3, DATEADD(DAY, 6, CAST(GETDATE() AS DATE)), '21:00:00', NULL, N'Bến xe Miền Tây, TP.HCM', N'Trung tâm TP. Bạc Liêu', 21.00, 22, N'Mở bán'),
(62, 3, DATEADD(DAY, 7, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Bến xe Miền Tây, TP.HCM', N'Bến xe TP. Cà Mau / Đất Mũi', 22.00, 22, N'Mở bán'),
(62, 3, DATEADD(DAY, 7, CAST(GETDATE() AS DATE)), '21:00:00', NULL, N'Bến xe Miền Tây, TP.HCM', N'Bến xe TP. Cà Mau / Đất Mũi', 24.00, 22, N'Mở bán');
GO

-- 10. DỮ LIỆU 10 GÓI TOUR TRỌN GÓI (TourPackages)
INSERT INTO TourPackages (tour_code, tour_name, departure_location_id, destination_location_id, duration_days, duration_nights, duration_label, short_intro, overview_description, included_services, excluded_services, tour_policy, standard_price, thumbnail_url, is_featured, is_active) VALUES
('TOUR-QN-2N1D', N'Tour Vịnh Hạ Long - Bãi Cháy - Động Thiên Cung 2N1Đ (Khởi hành từ Hà Nội)', 18, 42, 2, 1, N'2N1Đ', N'Hành trình khám phá kỳ quan thiên nhiên thế giới Vịnh Hạ Long, tham quan Động Thiên Cung, Làng chài Cửa Vạn và vui chơi tại Công viên Hạ Long.', N'Gói tour 2 ngày 1 đêm trọn gói xuất phát từ trung tâm Hà Nội qua cao tốc Hải Phòng - Hạ Long. Du khách được trải nghiệm du thuyền tham quan vịnh, nghỉ dưỡng tại khách sạn 5 sao Bãi Cháy và thưởng thức hải sản tươi ngon.', N'- Xe Limousine VIP đưa đón khứ hồi Hà Nội - Hạ Long
- 01 đêm nghỉ tại Mường Thanh Luxury Quảng Ninh 5*
- Vé tham quan Vịnh Hạ Long, Động Thiên Cung & thuyền nan Làng chài Cửa Vạn
- 01 bữa sáng buffet + 03 bữa chính hải sản Hạ Long
- Hướng dẫn viên suốt tuyến & Bảo hiểm du lịch', N'- Vé vui chơi Sun World Hạ Long Park ngoài chương trình
- Đồ uống cá nhân trong bữa ăn và chi phí phòng đơn', N'- Trẻ em dưới 5 tuổi: Miễn phí
- Trẻ em 5-9 tuổi: 75% giá tour
- Hủy trước 5 ngày khởi hành: Hoàn 100%.', 159.00, 'http://surl.li/oadeki', 1, 1),
('TOUR-LC-3N2D', N'Tour Sa Pa - Đỉnh Fansipan - Cổng Trời Ô Quy Hồ 3N2Đ (Khởi hành từ Hà Nội)', 18, 30, 3, 2, N'3N2Đ', N'Chinh phục Nóc nhà Đông Dương Fansipan 3.147m, săn mây Cổng Trời Ô Quy Hồ và khám phá Thác Tình Yêu giữa đại ngàn Hoàng Liên Sơn.', N'Tour 3 ngày 2 đêm thiết kế dành cho du khách xuất phát từ Hà Nội bằng xe giường nằm Cabin đôi cao cấp, lưu trú khách sạn 5 sao trung tâm thị xã Sa Pa.', N'- Xe Giường Nằm Cabin Đôi khứ hồi Hà Nội - Sa Pa
- 02 đêm nghỉ tại Hotel de la Coupole - MGallery Sapa 5*
- Xe đưa đón tham quan Ô Quy Hồ, Thác Tình Yêu
- 02 bữa sáng buffet + 05 bữa chính đặc sản Tây Bắc', N'- Vé cáp treo Fansipan khứ hồi ($35/khách)
- Chi phí cá nhân ngoài chương trình', N'- Miễn phí đổi ngày khởi hành trước 7 ngày.', 215.00, 'https://limtravel.vn/wp-content/uploads/2020/10/tour-leo-nui-fansipan-3-1.jpg', 1, 1),
('TOUR-NB-2N1D', N'Tour Ninh Bình - Tràng An - Tam Cốc - Cố Đô Hoa Lư 2N1Đ (Khởi hành từ Hà Nội)', 18, 35, 2, 1, N'2N1Đ', N'Khám phá Quần thể Danh thắng Tràng An, du ngoạn thuyền Tam Cốc và viếng Cố đô Hoa Lư nghìn năm lịch sử.', N'Hành trình 2 ngày 1 đêm thư thái rời xa phố thị, nghỉ dưỡng tại Emeralda Resort Ninh Bình chuẩn 5 sao giữa không gian đồng quê Bắc Bộ.', N'- Xe Limousine VIP đưa đón khứ hồi Hà Nội - Ninh Bình
- 01 đêm nghỉ tại Emeralda Resort Ninh Bình 5*
- Vé đò tham quan Tràng An, Tam Cốc & vé vào Cố đô Hoa Lư
- 01 bữa sáng buffet + 03 bữa chính đặc sản dê núi cơm cháy', N'- Đồ uống cá nhân và chi phí xe đạp tự túc', N'- Hoàn 100% nếu hủy trước 4 ngày khởi hành.', 139.00, 'https://dulichninhbinh.com.vn/mypicture/images/2020/10/Trang-An-2.jpg', 1, 1),
('TOUR-DN-3N2D', N'Tour Đà Nẵng - Bà Nà Hills - Ngũ Hành Sơn - Biển Mỹ Khê 3N2Đ (Khởi hành từ Hà Nội)', 18, 59, 3, 2, N'3N2Đ', N'Trọn vẹn sắc màu Đà Nẵng: check-in Cầu Vàng Bà Nà Hills, khám phá Ngũ Hành Sơn, tắm biển Mỹ Khê và ngắm Cầu Rồng phun lửa.', N'Tour du lịch miền Trung bán chạy nhất với 02 đêm nghỉ dưỡng tại Furama Resort Danang 5 sao sát biển Mỹ Khê cùng xe du lịch 29 chỗ đưa đón trọn gói.', N'- 02 đêm nghỉ tại Furama Resort Danang 5* sát biển Mỹ Khê
- Xe du lịch Hyundai Universe 29 chỗ đời mới đưa đón suốt tuyến
- Vé cáp treo Bà Nà Hills khứ hồi & Vé tham quan Ngũ Hành Sơn
- 02 bữa sáng buffet + 04 bữa chính đặc sản miền Trung', N'- Vé máy bay khứ hồi Hà Nội - Đà Nẵng
- Chi phí cá nhân ngoài chương trình', N'- Trẻ em dưới 5 tuổi miễn phí; từ 5-9 tuổi tính 75%.', 249.00, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTM6kdP5kHtS7vvCKTyaUeiWlHxo7LRW9HAeg&s', 1, 1),
('TOUR-HUE-3N2D', N'Tour Cố Đô Huế - Đại Nội - Chùa Thiên Mụ - Lăng Khải Định 3N2Đ (Khởi hành từ Đà Nẵng)', 59, 50, 3, 2, N'3N2Đ', N'Hành trình về miền di sản Cố đô Huế: tham quan Hoàng cung Đại Nội, viếng Chùa Thiên Mụ bên sông Hương và chiêm ngưỡng Lăng Khải Định, Lăng Minh Mạng.', N'Khởi hành thuận tiện từ Đà Nẵng qua đèo Hải Vân, lưu trú tại khách sạn di sản Azerai La Residence Hue 5 sao bên bờ sông Hương.', N'- Xe Limousine đưa đón khứ hồi Đà Nẵng - Huế
- 02 đêm nghỉ tại Azerai La Residence Hue 5*
- Vé tham quan Đại Nội Huế, Lăng Khải Định, Lăng Minh Mạng
- Thuyền rồng nghe Ca Huế trên sông Hương', N'- Chi phí cá nhân và đồ uống ngoài thực đơn', N'- Hoàn hủy miễn phí trước 5 ngày khởi hành.', 199.00, 'http://surl.li/hwchra', 1, 1),
('TOUR-KH-3N2D', N'Tour Nha Trang - VinWonders Hòn Tre - Bãi Dài Cam Ranh 3N2Đ (Khởi hành từ TP.HCM)', 46, 25, 3, 2, N'3N2Đ', N'Tận hưởng thiên đường biển Nha Trang: vui chơi trọn ngày tại VinWonders Hòn Tre, tắm biển Bãi Dài Cam Ranh và tham quan Tháp Bà Ponagar.', N'Gói tour biển đảo 3 ngày 2 đêm cao cấp xuất phát từ TP.HCM, nghỉ dưỡng tại InterContinental Nha Trang 5 sao ngay mặt tiền đường Trần Phú.', N'- Xe Giường nằm cao cấp khứ hồi TP.HCM - Nha Trang
- 02 đêm nghỉ tại InterContinental Nha Trang 5*
- Vé vui chơi trọn gói VinWonders Nha Trang & cáp treo vượt biển
- Vé tham quan Tháp Bà Ponagar & Suối Ba Hồ', N'- Chi phí lặn biển bình khí tự túc', N'- Hỗ trợ dời lịch miễn phí trước 5 ngày.', 235.00, 'https://www.uncovervietnam.com/wp-content/uploads/2021/06/bai-dai-beach-cam-ranh-vietnam.jpg', 1, 1),
('TOUR-LD-3N2D', N'Tour Đà Lạt Ngàn Hoa - Hồ Xuân Hương - Thiền Viện Trúc Lâm 3N2Đ (Khởi hành từ TP.HCM)', 46, 31, 3, 2, N'3N2Đ', N'Tận hưởng khí hậu se lạnh phố núi Đà Lạt: dạo Hồ Xuân Hương, viếng Thiền Viện Trúc Lâm, khám phá Dinh Bảo Đại, Thác Voi và Chợ Đêm Đà Lạt.', N'Hành trình nghỉ dưỡng lãng mạn 3 ngày 2 đêm khởi hành từ TP.HCM, lưu trú tại quần thể biệt thự Pháp cổ Ana Mandara Villas Dalat 5 sao.', N'- Xe Giường nằm cao cấp khứ hồi TP.HCM - Đà Lạt
- 02 đêm nghỉ tại Ana Mandara Villas Dalat Resort & Spa 5*
- Xe du lịch 29 chỗ đưa đón tham quan các điểm trong lịch trình
- 02 bữa sáng buffet + 04 bữa chính đặc sản rau củ & lẩu gà lá é', N'- Chi phí cà phê săn mây tự túc', N'- Hoàn 100% nếu hủy trước 5 ngày.', 185.00, 'https://tse3.mm.bing.net/th?id=OIP.chmIO_bl-TWTEivpGFWdCAHaFj&pid=Api&P=0&h=220', 1, 1),
('TOUR-KG-3N2D', N'Tour Đảo Ngọc Phú Quốc - Biển Mũi Nai - Rừng U Minh Thượng 3N2Đ (Khởi hành từ TP.HCM)', 46, 26, 3, 2, N'3N2Đ', N'Khám phá trọn vẹn Kiên Giang từ Đảo Ngọc Phú Quốc sang trọng đến vẻ đẹp hoang sơ của Biển Mũi Nai và Vườn quốc gia U Minh Thượng.', N'Tour 3 ngày 2 đêm đẳng cấp nghỉ dưỡng tại Vinpearl Resort & Spa Phu Quoc 5 sao, bao gồm tàu cao tốc và xe đưa đón trọn gói.', N'- Xe giường nằm cao cấp + Vé tàu cao tốc khứ hồi ra Đảo Phú Quốc
- 02 đêm nghỉ tại Vinpearl Resort & Spa Phu Quoc 5*
- Tour tham quan Đảo Phú Quốc, Biển Mũi Nai & VQG U Minh Thượng
- 02 bữa sáng buffet + 05 bữa chính hải sản tươi sống', N'- Vé cáp treo Hòn Thơm & VinWonders ngoài chương trình', N'- Hoàn hủy miễn phí trước 7 ngày khởi hành.', 269.00, 'https://vietnam.travel/sites/default/files/inline-images/du-lich-phu-quoc-thang-10-.jpeg', 1, 1),
('TOUR-VT-2N1D', N'Tour Nghỉ Dưỡng Hồ Tràm - Bãi Sau Vũng Tàu - Núi Dinh 2N1Đ (Khởi hành từ TP.HCM)', 46, 2, 2, 1, N'2N1Đ', N'Kỳ nghỉ cuối tuần sang trọng chỉ cách TP.HCM 2 giờ di chuyển: tắm biển Hồ Tràm, chinh phục Núi Dinh và dạo biển Bãi Sau Vũng Tàu.', N'Gói tour ngắn ngày 2N1Đ lý tưởng cho gia đình, nghỉ dưỡng tại The Grand Ho Tram Strip Resort 5 sao cùng xe Limousine đưa đón tận nơi.', N'- Xe Limousine VIP 9 chỗ đưa đón khứ hồi TP.HCM - Hồ Tràm
- 01 đêm nghỉ tại The Grand Ho Tram Strip Resort 5*
- Tham quan Núi Dinh & Bãi Sau Vũng Tàu
- 01 bữa sáng buffet + 03 bữa chính hải sản', N'- Chi phí spa và sân golf tại resort', N'- Hoàn hủy trước 3 ngày khởi hành.', 149.00, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQK5hQDfkci2z3IWc-qBxtVU6KPcIMwYRc7lQ&s', 0, 1),
('TOUR-CT-2N1D', N'Tour Miền Tây Sông Nước - Chợ Nổi Cái Răng - Cồn Sơn 2N1Đ (Khởi hành từ TP.HCM)', 46, 14, 2, 1, N'2N1Đ', N'Trải nghiệm văn hóa miệt vườn Tây Đô: đi thuyền Chợ Nổi Cái Răng buổi sớm, khám phá Cồn Sơn, Làng sinh thái Ông Đề và Cầu Cần Thơ.', N'Hành trình 2 ngày 1 đêm đậm chất miền Tây Nam Bộ, lưu trú tại Sheraton Can Tho 5 sao ngay trung tâm Bến Ninh Kiều.', N'- Xe Limousine 11 chỗ đưa đón khứ hồi TP.HCM - Cần Thơ
- 01 đêm nghỉ tại Sheraton Can Tho Hotel 5*
- Thuyền tham quan Chợ Nổi Cái Răng, Cồn Sơn & Làng du lịch Ông Đề
- 01 bữa sáng buffet + 03 bữa chính đặc sản miền Tây', N'- Chi phí mua trái cây tại vườn tự túc', N'- Hoàn hủy trước 3 ngày khởi hành.', 129.00, 'https://vemekong.com/wp-content/uploads/2021/04/can-tho-bridge-vietnam-7a-1024x576.jpg', 0, 1);
GO

-- 11. DỮ LIỆU LỊCH TRÌNH CHI TIẾT TỪNG NGÀY CỦA TOUR (TourItineraries)
INSERT INTO TourItineraries (tour_id, day_number, title, description, meals_included) VALUES
(1, 1, N'Ngày 1: Hà Nội - Vịnh Hạ Long - Động Thiên Cung - Làng chài Cửa Vạn', N'Sáng: Xe Limousine đón quý khách tại Hà Nội khởi hành đi Hạ Long.
Trưa: Lên du thuyền ăn trưa, tham quan Động Thiên Cung và chèo thuyền nan tại Làng chài Cửa Vạn.
Tối: Nhận phòng khách sạn 5 sao, ăn tối và tự do dạo biển Bãi Cháy.', N'Trưa, Tối'),
(1, 2, N'Ngày 2: Công viên Hạ Long - Chợ hải sản - Trở về Hà Nội', N'Sáng: Buffet sáng tại khách sạn, tự do tắm biển Bãi Cháy hoặc vui chơi tại Công viên Hạ Long.
Trưa: Trả phòng, dùng bữa trưa đặc sản chả mực Hạ Long và lên xe về lại Hà Nội.', N'Sáng, Trưa'),
(2, 1, N'Ngày 1: Hà Nội - Thị xã Sa Pa - Nhà thờ Đá', N'Sáng: Xe Cabin đón đoàn tại Hà Nội đi cao tốc Nội Bài - Lào Cai.
Chiều: Đến Sa Pa nhận phòng, tự do dạo chơi trung tâm thị trấn.
Tối: Thưởng thức lẩu cá hồi Sa Pa.', N'Trưa, Tối'),
(2, 2, N'Ngày 2: Chinh phục Đỉnh Fansipan - Cổng Trời Ô Quy Hồ', N'Sáng: Khởi hành đi ga cáp treo chinh phục Đỉnh Núi Fansipan cao 3.147m.
Chiều: Tham quan Cổng Trời Ô Quy Hồ và Thác Tình Yêu.', N'Sáng, Trưa, Tối'),
(2, 3, N'Ngày 3: Chợ phiên vùng cao - Mua sắm đặc sản - Về Hà Nội', N'Sáng: Buffet sáng, tham quan mua sắm thổ cẩm và nông sản vùng cao.
Trưa: Trả phòng, ăn trưa và lên xe về Hà Nội.', N'Sáng, Trưa'),
(3, 1, N'Ngày 1: Hà Nội - Cố đô Hoa Lư - Danh thắng Tràng An', N'Sáng: Xe đón tại Hà Nội khởi hành đi Ninh Bình, tham quan đền vua Đinh - vua Lê tại Cố đô Hoa Lư.
Chiều: Ngồi thuyền khám phá hệ thống hang động xuyên thủy Tràng An.', N'Trưa, Tối'),
(3, 2, N'Ngày 2: Tam Cốc - Vườn quốc gia Cúc Phương - Hà Nội', N'Sáng: Du ngoạn sông Ngô Đồng ngắm cảnh Tam Cốc.
Chiều: Tham quan rừng nguyên sinh Cúc Phương trước khi xe đưa đoàn về Hà Nội.', N'Sáng, Trưa'),
(4, 1, N'Ngày 1: Đón Đà Nẵng - Ngũ Hành Sơn - Biển Mỹ Khê - Cầu Rồng', N'Sáng: Xe đón đoàn tại Đà Nẵng, nhận phòng resort nghỉ ngơi.
Chiều: Tham quan danh thắng Ngũ Hành Sơn và tắm biển Mỹ Khê.
Tối: Ăn tối hải sản, dạo Cầu Tình Yêu và xem Cầu Rồng.', N'Trưa, Tối'),
(4, 2, N'Ngày 2: Trọn ngày khám phá Bà Nà Hills - Cầu Vàng', N'Sáng: Buffet sáng, khởi hành đi Bà Nà Hills, check-in Cầu Vàng và Làng Pháp.
Trưa: Buffet trưa trên đỉnh Bà Nà.
Chiều: Vui chơi tại Fantasy Park.', N'Sáng, Trưa, Tối'),
(4, 3, N'Ngày 3: Mua sắm đặc sản Đà Nẵng - Tiễn đoàn', N'Sáng: Tắm biển tự do, mua sắm đặc sản miền Trung.
Trưa: Trả phòng, ăn trưa và tiễn đoàn ra sân bay/ga Đà Nẵng.', N'Sáng, Trưa'),
(5, 1, N'Ngày 1: Đà Nẵng - Vịnh Lăng Cô - Chùa Thiên Mụ - Cầu Tràng Tiền', N'Sáng: Xe đón tại Đà Nẵng khởi hành đi Huế.
Chiều: Viếng Chùa Thiên Mụ, dạo Cầu Tràng Tiền và nghe Ca Huế trên sông Hương.', N'Trưa, Tối'),
(5, 2, N'Ngày 2: Đại Nội Huế - Lăng Khải Định - Lăng Minh Mạng', N'Sáng: Tham quan Đại Nội Kinh Thành Huế.
Chiều: Khám phá kiến trúc tinh xảo tại Lăng Khải Định và Lăng Minh Mạng.', N'Sáng, Trưa, Tối'),
(5, 3, N'Ngày 3: Chợ Đông Ba - Trở về Đà Nẵng', N'Sáng: Buffet sáng, mua sắm đặc sản mè xửng, tôm chua Huế.
Trưa: Trả phòng và xe đưa đoàn về lại Đà Nẵng.', N'Sáng, Trưa'),
(6, 1, N'Ngày 1: TP.HCM - Bãi Dài Cam Ranh - Tháp Bà Ponagar', N'Sáng: Đến Nha Trang, tắm biển Bãi Dài Cam Ranh.
Chiều: Nhận phòng khách sạn 5 sao, tham quan Tháp Bà Ponagar.', N'Trưa, Tối'),
(6, 2, N'Ngày 2: Thiên đường giải trí VinWonders Nha Trang', N'Cả ngày vui chơi tại công viên giải trí VinWonders trên đảo Hòn Tre, xem nhạc nước Tata Show.', N'Sáng, Trưa, Tối'),
(6, 3, N'Ngày 3: Suối Ba Hồ - Mua sắm yến sào - Về TP.HCM', N'Sáng: Khám phá Suối Ba Hồ.
Trưa: Trả phòng, ăn trưa và lên xe về lại TP.HCM.', N'Sáng, Trưa'),
(7, 1, N'Ngày 1: TP.HCM - Hồ Xuân Hương - Chợ Đêm Đà Lạt', N'Sáng: Xe khởi hành từ TP.HCM đi Đà Lạt.
Chiều: Nhận phòng resort, dạo quanh Hồ Xuân Hương.
Tối: Khám phá ẩm thực Chợ Đêm Đà Lạt.', N'Trưa, Tối'),
(7, 2, N'Ngày 2: Thiền Viện Trúc Lâm - Dinh Bảo Đại - Thác Voi', N'Sáng: Viếng Thiền Viện Trúc Lâm thanh tịnh và tham quan Dinh Bảo Đại.
Chiều: Chinh phục Thác Voi hùng vĩ tại Nam Ban.', N'Sáng, Trưa, Tối'),
(7, 3, N'Ngày 3: Vườn hoa thành phố - Trở về TP.HCM', N'Sáng: Dùng điểm tâm sáng, mua sắm mứt dâu đặc sản.
Trưa: Trả phòng và khởi hành về TP.HCM.', N'Sáng, Trưa'),
(8, 1, N'Ngày 1: TP.HCM - Đảo Phú Quốc - Ngắm hoàng hôn', N'Sáng: Di chuyển ra Đảo Ngọc Phú Quốc, nhận phòng resort 5 sao.
Chiều: Tắm biển Bãi Dài và ngắm hoàng hôn trên đảo.', N'Trưa, Tối'),
(8, 2, N'Ngày 2: Khám phá Nam Đảo Phú Quốc - Làng chài Hàm Ninh', N'Sáng: Tham quan cơ sở nuôi cấy ngọc trai, bãi Sao.
Chiều: Thưởng thức ghẹ Hàm Ninh và vui chơi tự do.', N'Sáng, Trưa, Tối'),
(8, 3, N'Ngày 3: Biển Mũi Nai - Vườn quốc gia U Minh Thượng - Về TP.HCM', N'Sáng: Trả phòng, đi tàu về đất liền tham quan Biển Mũi Nai và đi thuyền khám phá VQG U Minh Thượng.
Chiều: Lên xe về lại TP.HCM.', N'Sáng, Trưa'),
(9, 1, N'Ngày 1: TP.HCM - Núi Dinh - Khu nghỉ dưỡng Hồ Tràm', N'Sáng: Xe Limousine đón tại Quận 1 đi Bà Rịa, trekking nhẹ Núi Dinh.
Chiều: Nhận phòng The Grand Ho Tram Strip Resort 5*, tắm biển Hồ Tràm.', N'Trưa, Tối'),
(9, 2, N'Ngày 2: Bãi Sau Vũng Tàu - Trở về TP.HCM', N'Sáng: Buffet sáng, tự do sử dụng hồ bơi resort.
Trưa: Trả phòng, ghé Bãi Sau Vũng Tàu ăn trưa hải sản và về TP.HCM.', N'Sáng, Trưa'),
(10, 1, N'Ngày 1: TP.HCM - Làng Du Lịch Sinh Thái Ông Đề - Cầu Cần Thơ', N'Sáng: Xe đón tại TP.HCM khởi hành đi Cần Thơ.
Chiều: Vui chơi tại Làng sinh thái Ông Đề, check-in Cầu Cần Thơ và dạo Bến Ninh Kiều.', N'Trưa, Tối'),
(10, 2, N'Ngày 2: Chợ Nổi Cái Răng - Cồn Sơn - Trở về TP.HCM', N'Sáng: 05:30 lên thuyền tham quan Chợ Nổi Cái Răng, ăn sáng hủ tiếu trên sông.
Trưa: Tham quan làng cá bè Cồn Sơn, làm bánh dân gian và về lại TP.HCM.', N'Sáng, Trưa');
GO

-- 12. DỮ LIỆU DANH SÁCH ĐIỂM DU LỊCH TRONG TỪNG TOUR (TourSpots)
INSERT INTO TourSpots (tour_id, spot_id, visit_day, note) VALUES
(1, 86, 1, N'Tham quan Vịnh Hạ Long theo lịch trình ngày 1'),
(1, 87, 1, N'Tham quan Biển Bãi Cháy theo lịch trình ngày 1'),
(1, 88, 2, N'Tham quan Công viên Hạ Long theo lịch trình ngày 2'),
(1, 89, 2, N'Tham quan Làng chài Cửa Vạn theo lịch trình ngày 2'),
(2, 31, 1, N'Tham quan Đỉnh Núi Fansipan theo lịch trình ngày 1'),
(2, 32, 1, N'Tham quan Cổng Trời Ô Quy Hồ theo lịch trình ngày 1'),
(2, 33, 2, N'Tham quan Chợ phiên Bắc Hà theo lịch trình ngày 2'),
(2, 34, 2, N'Tham quan Thác Tình Yêu theo lịch trình ngày 2'),
(3, 51, 1, N'Tham quan Tràng An theo lịch trình ngày 1'),
(3, 52, 1, N'Tham quan Tam Cốc theo lịch trình ngày 1'),
(3, 53, 2, N'Tham quan Cố đô Hoa Lư theo lịch trình ngày 2'),
(3, 54, 2, N'Tham quan Vườn quốc gia Cúc Phương theo lịch trình ngày 2'),
(4, 211, 1, N'Tham quan Bà Nà Hills theo lịch trình ngày 1'),
(4, 212, 1, N'Tham quan Cầu Rồng theo lịch trình ngày 1'),
(4, 213, 2, N'Tham quan Ngũ Hành Sơn theo lịch trình ngày 2'),
(4, 214, 2, N'Tham quan Bãi Biển Mỹ Khê theo lịch trình ngày 2'),
(5, 126, 1, N'Tham quan Đại Nội Huế theo lịch trình ngày 1'),
(5, 127, 1, N'Tham quan Chùa Thiên Mụ theo lịch trình ngày 1'),
(5, 128, 2, N'Tham quan Lăng Khải Định theo lịch trình ngày 2'),
(5, 129, 2, N'Tham quan Lăng Minh Mạng theo lịch trình ngày 2'),
(6, 1, 1, N'Tham quan Bãi Dài Cam Ranh theo lịch trình ngày 1'),
(6, 2, 1, N'Tham quan Tháp Bà Ponagar theo lịch trình ngày 1'),
(6, 3, 2, N'Tham quan Thành cổ Diên Khánh theo lịch trình ngày 2'),
(6, 4, 2, N'Tham quan VinWonders Nha Trang theo lịch trình ngày 2'),
(7, 21, 1, N'Tham quan Hồ Xuân Hương theo lịch trình ngày 1'),
(7, 22, 1, N'Tham quan Thiền Viện Trúc Lâm theo lịch trình ngày 1'),
(7, 23, 2, N'Tham quan Chợ Đêm Đà Lạt theo lịch trình ngày 2'),
(7, 24, 2, N'Tham quan Dinh Bảo Đại theo lịch trình ngày 2'),
(8, 6, 1, N'Tham quan Đảo Phú Quốc  theo lịch trình ngày 1'),
(8, 7, 1, N'Tham quan Biển Mũi Nai theo lịch trình ngày 1'),
(8, 8, 2, N'Tham quan Chùa Láng Cát theo lịch trình ngày 2'),
(8, 9, 2, N'Tham quan Vườn quốc gia U Minh Thượng theo lịch trình ngày 2'),
(9, 146, 1, N'Tham quan Núi Dinh Vũng Tàu theo lịch trình ngày 1'),
(9, 147, 1, N'Tham quan Bãi Sau  theo lịch trình ngày 1'),
(9, 148, 2, N'Tham quan Hồ Tràm  theo lịch trình ngày 2'),
(9, 149, 2, N'Tham quan Suối Ồ  theo lịch trình ngày 2'),
(10, 201, 1, N'Tham quan Chợ Nổi Cái Răng theo lịch trình ngày 1'),
(10, 202, 1, N'Tham quan Cầu Cần Thơ theo lịch trình ngày 1'),
(10, 203, 2, N'Tham quan Làng Du Lịch Sinh Thái Ông Đề theo lịch trình ngày 2'),
(10, 204, 2, N'Tham quan Chùa Ông theo lịch trình ngày 2');
GO

-- 13. DỮ LIỆU KHÁCH SẠN & XE ĐÃ BAO GỒM TRONG TOUR (TourIncludedServices)
INSERT INTO TourIncludedServices (tour_id, service_role, provider_id, vehicle_id, note) VALUES
(1, 'ACCOMMODATION', 69, NULL, N'Bao gồm 01 đêm lưu trú tiêu chuẩn tại Vinpearl Resort & Spa Ha Long'),
(1, 'TRANSPORT', NULL, 1, N'Bao gồm xe DCar Limousine VIP 9 Chỗ đưa đón suốt tuyến'),
(2, 'ACCOMMODATION', 48, NULL, N'Bao gồm 02 đêm lưu trú tiêu chuẩn tại Hotel de la Coupole - MGallery Sapa'),
(2, 'TRANSPORT', NULL, 3, N'Bao gồm xe Xe Giường Nằm Cabin Đôi 22 Phòng đưa đón suốt tuyến'),
(3, 'ACCOMMODATION', 56, NULL, N'Bao gồm 01 đêm lưu trú tiêu chuẩn tại Emeralda Resort Ninh Binh'),
(3, 'TRANSPORT', NULL, 1, N'Bao gồm xe DCar Limousine VIP 9 Chỗ đưa đón suốt tuyến'),
(4, 'ACCOMMODATION', 92, NULL, N'Bao gồm 02 đêm lưu trú tiêu chuẩn tại InterContinental Danang Sun Peninsula Resort'),
(4, 'TRANSPORT', NULL, 5, N'Bao gồm xe Hyundai Universe 29 Chỗ đưa đón suốt tuyến'),
(5, 'ACCOMMODATION', 81, NULL, N'Bao gồm 02 đêm lưu trú tiêu chuẩn tại Banyan Tree Lang Co'),
(5, 'TRANSPORT', NULL, 1, N'Bao gồm xe DCar Limousine VIP 9 Chỗ đưa đón suốt tuyến'),
(6, 'ACCOMMODATION', 39, NULL, N'Bao gồm 02 đêm lưu trú tiêu chuẩn tại Vinpearl Resort Nha Trang'),
(6, 'TRANSPORT', NULL, 4, N'Bao gồm xe Xe Giường Nằm Cao Cấp 34 Giường đưa đón suốt tuyến'),
(7, 'ACCOMMODATION', 50, NULL, N'Bao gồm 02 đêm lưu trú tiêu chuẩn tại Dalat Palace Heritage Hotel'),
(7, 'TRANSPORT', NULL, 5, N'Bao gồm xe Hyundai Universe 29 Chỗ đưa đón suốt tuyến'),
(8, 'ACCOMMODATION', 42, NULL, N'Bao gồm 02 đêm lưu trú tiêu chuẩn tại JW Marriott Phu Quoc Emerald Bay Resort'),
(8, 'TRANSPORT', NULL, 4, N'Bao gồm xe Xe Giường Nằm Cao Cấp 34 Giường đưa đón suốt tuyến'),
(9, 'ACCOMMODATION', 3, NULL, N'Bao gồm 01 đêm lưu trú tiêu chuẩn tại The Grand Ho Tram Strip Resort'),
(9, 'TRANSPORT', NULL, 1, N'Bao gồm xe DCar Limousine VIP 9 Chỗ đưa đón suốt tuyến'),
(10, 'ACCOMMODATION', 21, NULL, N'Bao gồm 01 đêm lưu trú tiêu chuẩn tại Azerai Can Tho Resort'),
(10, 'TRANSPORT', NULL, 2, N'Bao gồm xe Solati Limousine 11 Chỗ đưa đón suốt tuyến');
GO

-- 14. DỮ LIỆU ĐỢT KHỞI HÀNH & SỐ SUẤT CÒN NHẬN CỦA TOUR (TourDepartures)
INSERT INTO TourDepartures (tour_id, departure_date, return_date, max_slots, booked_slots, price_override, status) VALUES
(1, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), DATEADD(DAY, 6, CAST(GETDATE() AS DATE)), 12, 3, NULL, N'Còn chỗ'),
(1, DATEADD(DAY, 12, CAST(GETDATE() AS DATE)), DATEADD(DAY, 13, CAST(GETDATE() AS DATE)), 12, 0, NULL, N'Còn chỗ'),
(2, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), DATEADD(DAY, 7, CAST(GETDATE() AS DATE)), 25, 3, NULL, N'Còn chỗ'),
(2, DATEADD(DAY, 12, CAST(GETDATE() AS DATE)), DATEADD(DAY, 14, CAST(GETDATE() AS DATE)), 25, 0, NULL, N'Còn chỗ'),
(3, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), DATEADD(DAY, 6, CAST(GETDATE() AS DATE)), 12, 3, NULL, N'Còn chỗ'),
(3, DATEADD(DAY, 12, CAST(GETDATE() AS DATE)), DATEADD(DAY, 13, CAST(GETDATE() AS DATE)), 12, 0, NULL, N'Còn chỗ'),
(4, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), DATEADD(DAY, 7, CAST(GETDATE() AS DATE)), 25, 3, NULL, N'Còn chỗ'),
(4, DATEADD(DAY, 12, CAST(GETDATE() AS DATE)), DATEADD(DAY, 14, CAST(GETDATE() AS DATE)), 25, 0, NULL, N'Còn chỗ'),
(5, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), DATEADD(DAY, 7, CAST(GETDATE() AS DATE)), 12, 3, NULL, N'Còn chỗ'),
(5, DATEADD(DAY, 12, CAST(GETDATE() AS DATE)), DATEADD(DAY, 14, CAST(GETDATE() AS DATE)), 12, 0, NULL, N'Còn chỗ'),
(6, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), DATEADD(DAY, 7, CAST(GETDATE() AS DATE)), 25, 3, NULL, N'Còn chỗ'),
(6, DATEADD(DAY, 12, CAST(GETDATE() AS DATE)), DATEADD(DAY, 14, CAST(GETDATE() AS DATE)), 25, 0, NULL, N'Còn chỗ'),
(7, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), DATEADD(DAY, 7, CAST(GETDATE() AS DATE)), 25, 3, NULL, N'Còn chỗ'),
(7, DATEADD(DAY, 12, CAST(GETDATE() AS DATE)), DATEADD(DAY, 14, CAST(GETDATE() AS DATE)), 25, 0, NULL, N'Còn chỗ'),
(8, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), DATEADD(DAY, 7, CAST(GETDATE() AS DATE)), 25, 3, NULL, N'Còn chỗ'),
(8, DATEADD(DAY, 12, CAST(GETDATE() AS DATE)), DATEADD(DAY, 14, CAST(GETDATE() AS DATE)), 25, 0, NULL, N'Còn chỗ'),
(9, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), DATEADD(DAY, 6, CAST(GETDATE() AS DATE)), 12, 3, NULL, N'Còn chỗ'),
(9, DATEADD(DAY, 12, CAST(GETDATE() AS DATE)), DATEADD(DAY, 13, CAST(GETDATE() AS DATE)), 12, 0, NULL, N'Còn chỗ'),
(10, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), DATEADD(DAY, 6, CAST(GETDATE() AS DATE)), 12, 3, NULL, N'Còn chỗ'),
(10, DATEADD(DAY, 12, CAST(GETDATE() AS DATE)), DATEADD(DAY, 13, CAST(GETDATE() AS DATE)), 12, 0, NULL, N'Còn chỗ');
GO

-- 15. DỮ LIỆU KHUYẾN MÃI GIỚI HẠN SUẤT & THỜI GIAN (Promotions & PromotionTargets)
INSERT INTO Promotions (promo_code, title, description, discount_type, discount_value, start_date, end_date, max_usage_slots, used_slots, is_active) VALUES
('HALONG20', N'Flash Sale Vịnh Hạ Long 2N1Đ - Giảm 20% cho 5 suất đầu tiên', N'Áp dụng cho 5 khách đầu tiên đặt Tour Vịnh Hạ Long 2N1Đ. Hết 5 suất hoặc hết hạn giá tự động quay về $159.00.', 'PERCENT', 20.00, DATEADD(DAY, -1, GETDATE()), DATEADD(DAY, 7, GETDATE()), 5, 1, 1),
('DANANG30', N'Ưu Đãi Vàng Đà Nẵng 3N2Đ - Giảm trực tiếp $30.00 (Giới hạn 8 suất)', N'Giảm ngay $30.00/khách cho 8 suất đặt sớm Tour Đà Nẵng 3N2Đ.', 'FIXED_AMOUNT', 30.00, DATEADD(DAY, -1, GETDATE()), DATEADD(DAY, 10, GETDATE()), 8, 2, 1),
('PHUQUOC15', N'Chào Hè Đảo Ngọc Phú Quốc 3N2Đ - Giảm 15% (Giới hạn 6 suất)', N'Ưu đãi giới hạn 6 suất đầu tiên đặt Tour Phú Quốc 3N2Đ.', 'PERCENT', 15.00, DATEADD(DAY, -1, GETDATE()), DATEADD(DAY, 14, GETDATE()), 6, 0, 1);
GO

INSERT INTO PromotionTargets (promotion_id, target_type, target_entity_id) VALUES
(1, 'TOUR', 1),
(2, 'TOUR', 4),
(3, 'TOUR', 8);
GO

-- 16. DỮ LIỆU THƯ VIỆN ẢNH CHI TIẾT (MediaGalleries)
INSERT INTO MediaGalleries (entity_type, entity_id, image_url, caption, sort_order) VALUES
('TOUR', 1, 'http://surl.li/oadeki', N'Vịnh Hạ Long', 1),
('TOUR', 1, 'http://surl.li/saniob', N'Biển Bãi Cháy', 2),
('TOUR', 1, 'http://surl.li/kdadyl', N'Công viên Hạ Long', 3),
('TOUR', 2, 'https://limtravel.vn/wp-content/uploads/2020/10/tour-leo-nui-fansipan-3-1.jpg', N'Đỉnh Núi Fansipan', 1),
('TOUR', 2, 'https://media.techcity.cloud/vietnam.vn/2023/09/cong-troi-o-quy-ho-sapa_26-09-2022_175234433.jpg', N'Cổng Trời Ô Quy Hồ', 2),
('TOUR', 2, 'https://tse1.mm.bing.net/th?id=OIP.4K8zaZgInJkSkftXRLz_-wHaFA&pid=Api&P=0&h=220', N'Chợ phiên Bắc Hà', 3),
('TOUR', 3, 'https://dulichninhbinh.com.vn/mypicture/images/2020/10/Trang-An-2.jpg', N'Tràng An', 1),
('TOUR', 3, 'https://tse2.mm.bing.net/th?id=OIP.e1wQWQ7OBNItnMauRi6uwgHaEo&pid=Api&P=0&h=220', N'Tam Cốc', 2),
('TOUR', 3, 'https://tse3.mm.bing.net/th?id=OIP.HKYPnw54Dsgh0XZTqKPKyQHaE7&pid=Api&P=0&h=220', N'Cố đô Hoa Lư', 3),
('TOUR', 4, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTM6kdP5kHtS7vvCKTyaUeiWlHxo7LRW9HAeg&s', N'Bà Nà Hills', 1),
('TOUR', 4, 'https://furamavietnam.com/wp-content/uploads/2024/11/Furama-Resort-Danang-Sightseeing-Dragon-Brigde-2-1024x576.jpg', N'Cầu Rồng', 2),
('TOUR', 4, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQdTi2qoTGuFODJZyhn7dgJ6Oh5zpv8qNKciQ&s', N'Ngũ Hành Sơn', 3),
('TOUR', 5, 'http://surl.li/hwchra', N'Đại Nội Huế', 1),
('TOUR', 5, 'http://surl.li/erxdid', N'Chùa Thiên Mụ', 2),
('TOUR', 5, 'http://surl.li/wavyrq', N'Lăng Khải Định', 3),
('TOUR', 6, 'https://www.uncovervietnam.com/wp-content/uploads/2021/06/bai-dai-beach-cam-ranh-vietnam.jpg', N'Bãi Dài Cam Ranh', 1),
('TOUR', 6, 'https://tse4.mm.bing.net/th?id=OIP.OHY4mpZ7m_uKpGiC1e9D8wHaF7&pid=Api&P=0&h=220', N'Tháp Bà Ponagar', 2),
('TOUR', 6, 'https://tse2.mm.bing.net/th?id=OIP.BzA87w8zdYgM0o41HtKQCQHaFj&pid=Api&P=0&h=220', N'Thành cổ Diên Khánh', 3),
('TOUR', 7, 'https://tse3.mm.bing.net/th?id=OIP.chmIO_bl-TWTEivpGFWdCAHaFj&pid=Api&P=0&h=220', N'Hồ Xuân Hương', 1),
('TOUR', 7, 'https://tse1.mm.bing.net/th?id=OIP.0pUp5Fpj3xerMHL6wzKj_QHaFj&pid=Api&P=0&h=220', N'Thiền Viện Trúc Lâm', 2),
('TOUR', 7, 'https://tse3.mm.bing.net/th?id=OIP.nBiR1UiYs6NlbrXhm_FL5wHaE6&pid=Api&P=0&h=220', N'Chợ Đêm Đà Lạt', 3),
('TOUR', 8, 'https://vietnam.travel/sites/default/files/inline-images/du-lich-phu-quoc-thang-10-.jpeg', N'Đảo Phú Quốc', 1),
('TOUR', 8, 'https://tse1.mm.bing.net/th?id=OIP.Ya_axd_TszOeEk3QppjKMwHaFj&pid=Api&P=0&h=220', N'Biển Mũi Nai', 2),
('TOUR', 8, 'https://tse4.mm.bing.net/th?id=OIP.8FZLE40kihfcd4nTAkjEZQHaFj&pid=Api&P=0&h=220', N'Chùa Láng Cát', 3),
('TOUR', 9, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQK5hQDfkci2z3IWc-qBxtVU6KPcIMwYRc7lQ&s', N'Núi Dinh Vũng Tàu', 1),
('TOUR', 9, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ7KnCQZ8kVAgofoujsywHu0xyF-NBMyfHidA&s', N'Bãi Sau', 2),
('TOUR', 9, 'https://vcdn1-dulich.vnecdn.net/2024/09/19/cau-Ho-Tram-5872-1726743933.jpg?w=460&h=0&q=100&dpr=2&fit=crop&s=ga2oqi-VuSpZfMneC_YG6Q', N'Hồ Tràm', 3),
('TOUR', 10, 'https://vemekong.com/wp-content/uploads/2021/04/can-tho-bridge-vietnam-7a-1024x576.jpg', N'Chợ Nổi Cái Răng', 1),
('TOUR', 10, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSxyvBpY5_eaRCVeve7UNtEdal3b-tXmfIj6g&s', N'Cầu Cần Thơ', 2),
('TOUR', 10, 'https://thamhiemmekong.com/wp-content/uploads/2019/05/Ch%C3%B9a_%C3%94ng_C%E1%BA%A7n_Th%C6%A1.jpg', N'Làng Du Lịch Sinh Thái Ông Đề', 3);
GO

-- 17. DỮ LIỆU ĐÁNH GIÁ & LIÊN HỆ MẪU (Feedbacks & Contacts)
INSERT INTO Feedbacks (user_id, target_type, target_id, full_name, email, rating, title, content, is_approved) VALUES
(2, 'TOUR', 4, N'Nguyễn Gia Hân', 'gohanadesu12345@gmail.com', 5, N'Chuyến đi Đà Nẵng 3N2Đ tuyệt vời', N'Lịch trình hợp lý, resort sát biển rất đẹp, hướng dẫn viên nhiệt tình chu đáo.', 1),
(3, 'TOUR', 1, N'Nguyễn Minh Anh', 'minhanh.nguyen@gmail.com', 5, N'Dịch vụ xe Limousine và du thuyền Hạ Long rất chuyên nghiệp', N'Đón đúng giờ tại Hà Nội, ăn uống hải sản tươi ngon, rất đáng tiền.', 1),
(4, 'SPOT', 31, N'Trần Hoàng Nam', 'hoangnam.tran@gmail.com', 5, N'Đỉnh Fansipan săn mây cực đẹp', N'Cảnh quan hùng vĩ, đi cáp treo rất thuận tiện cho cả gia đình.', 1);
GO

INSERT INTO Contacts (full_name, email, phone, subject, message, is_responded) VALUES
(N'Vũ Thanh Thảo', 'thanhthao.vu@gmail.com', '0913111005', N'Tư vấn tour đoàn 15 người đi Phú Quốc', N'Gia đình và công ty mình dự định đi Phú Quốc 3N2Đ vào tháng tới, nhờ Karnel báo giá ưu đãi đoàn giúp mình nhé.', 0);
GO