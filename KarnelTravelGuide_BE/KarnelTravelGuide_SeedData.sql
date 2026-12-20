-- ============================================================================
-- SEED DATA - KARNEL TRAVEL GUIDE
-- Includes:
-- 63 Provinces/Cities (Locations) & 5 Tourism Categories (CategoryTypes)
-- 99 Hotels / Resorts / Restaurants (ServiceProviders) across all 63 provinces
-- 198 Room Types / Dining Tables (ServiceItems) with capacities & USD pricing
-- 6 Tourist Vehicle Fleets (Vehicles) + 62 Intercity Routes (TransportRoutes) + 124 Scheduled Trips (Schedules)
-- 10 All-Inclusive Tour Packages (2D1N, 3D2N) with Daily Itineraries,
-- Tourist Attractions, Included Hotels + Transport, Departure Schedules & Limited-Slot Promotions.
-- ============================================================================

USE KarnelTravelGuideDB;
GO

SET NOCOUNT ON;
GO
-- 1. USER DATA

-- 2. 63 PROVINCES / CITIES DATA (Locations)
INSERT INTO Locations (location_name, region, thumbnail_url, description) VALUES
(N'An Giang', N'South', 'https://s.net.vn/PSFP', N'An Giang - A province/city in Southern Vietnam, vibrant with modern urban centers, tropical islands, and the Mekong Delta waterways.'),
(N'Ba Ria - Vung Tau', N'South', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQK5hQDfkci2z3IWc-qBxtVU6KPcIMwYRc7lQ&s', N'Ba Ria - Vung Tau - A province/city in Southern Vietnam, vibrant with modern urban centers, tropical islands, and the Mekong Delta waterways.'),
(N'Binh Duong', N'South', 'https://bizweb.dktcdn.net/100/405/413/articles/ngoi-chua-tay-tang-thu-dau-mot-binh-duong.jpg?v=1695654021547', N'Binh Duong - A province/city in Southern Vietnam, vibrant with modern urban centers, tropical islands, and the Mekong Delta waterways.'),
(N'Binh Phuoc', N'South', 'https://media.baobinhphuoc.com.vn/upload/news/3_2021/b5_12320005032021.jpg', N'Binh Phuoc - A province/city in Southern Vietnam, vibrant with modern urban centers, tropical islands, and the Mekong Delta waterways.'),
(N'Binh Thuan', N'Central', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRxa7SzvqYuT8ZjhCcm7N3DyjfMyTL3BdJUuw&s', N'Binh Thuan - A province/city along the Central - Central Highlands region, bringing together captivating coastlines, world heritage sites, and vast highlands.'),
(N'Binh Dinh', N'Central', 'https://quynhontourist.com/wp-content/uploads/2019/01/kinh-nghiem-du-lich-quy-nhon-1-ngay-quy-nhon-tourist.jpg', N'Binh Dinh - A province/city along the Central - Central Highlands region, bringing together captivating coastlines, world heritage sites, and vast highlands.'),
(N'Bac Lieu', N'South', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR3TOKOlNtvhExvWc2nlN8dZ6yeyH9KKd1kPw&s', N'Bac Lieu - A province/city in Southern Vietnam, vibrant with modern urban centers, tropical islands, and the Mekong Delta waterways.'),
(N'Bac Giang', N'North', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRS1BhO9oORxURb02dkvJIwVfm1Fy4TQFzJdg&s', N'Bac Giang - A province/city in Northern Vietnam, renowned for its mountainous landscapes, ancient cultural heritage, and distinctive cuisine.'),
(N'Bac Kan', N'North', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQrQ6YAFJJdX2oBI1bRf6xLlQoBezJNbvWUyw&s', N'Bac Kan - A province/city in Northern Vietnam, renowned for its mountainous landscapes, ancient cultural heritage, and distinctive cuisine.'),
(N'Bac Ninh', N'North', 'https://owa.bestprice.vn/images/destinations/uploads/chua-phat-tich-600fc98393ec1.jpg', N'Bac Ninh - A province/city in Northern Vietnam, renowned for its mountainous landscapes, ancient cultural heritage, and distinctive cuisine.'),
(N'Ben Tre', N'South', 'https://gaohouse.vn/wp-content/uploads/2023/07/khu_du_lich_con_phung_de3cc60e04844e7da58abea32a4ddecd_grande.jpg', N'Ben Tre - A province/city in Southern Vietnam, vibrant with modern urban centers, tropical islands, and the Mekong Delta waterways.'),
(N'Cao Bang', N'North', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR8q5L6WXqDFFhtORzBnJg_oAuNoZL_HOk12A&s', N'Cao Bang - A province/city in Northern Vietnam, renowned for its mountainous landscapes, ancient cultural heritage, and distinctive cuisine.'),
(N'Ca Mau', N'South', 'https://diemdenantoan.sgtiepthi.vn/wp-content/uploads/2023/08/muicamau-9.jpg', N'Ca Mau - A province/city in Southern Vietnam, vibrant with modern urban centers, tropical islands, and the Mekong Delta waterways.'),
(N'Can Tho', N'South', 'https://vemekong.com/wp-content/uploads/2021/04/can-tho-bridge-vietnam-7a-1024x576.jpg', N'Can Tho - A province/city in Southern Vietnam, vibrant with modern urban centers, tropical islands, and the Mekong Delta waterways.'),
(N'Gia Lai', N'Central', 'https://sakos.vn/wp-content/uploads/2024/08/1-18.jpg', N'Gia Lai - A province/city along the Central - Central Highlands region, bringing together captivating coastlines, world heritage sites, and vast highlands.'),
(N'Ha Giang', N'North', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSigfgZFV4EvIXqI5SCa9MfMv9bGaePC9_0VQ&s', N'Ha Giang - A province/city in Northern Vietnam, renowned for its mountainous landscapes, ancient cultural heritage, and distinctive cuisine.'),
(N'Ha Nam', N'North', 'https://www.kynghidongduong.vn/images/product/img2/du-lich-chua-tam-chuc-kynghidongduong-004.jpg', N'Ha Nam - A province/city in Northern Vietnam, renowned for its mountainous landscapes, ancient cultural heritage, and distinctive cuisine.'),
(N'Hanoi', N'North', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRMHx0pkR_hUf4DaJq8ywbEqYONg2J014vbnw&s', N'Hanoi - A province/city in Northern Vietnam, renowned for its mountainous landscapes, ancient cultural heritage, and distinctive cuisine.'),
(N'Ha Tinh', N'Central', 'https://lh5.googleusercontent.com/proxy/sF7ugItIUxhPD4gRthgCfsONGinLrN4hEqo_HzazT8C3WqdNtM-xAkxSX-huljbHsrCQLUpdXEgl5zs6Ne7fTaq__2Y', N'Ha Tinh - A province/city along the Central - Central Highlands region, bringing together captivating coastlines, world heritage sites, and vast highlands.'),
(N'Hoa Binh', N'North', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQYz1fmShZLDoqjX0N9o-8uDiP5fvlaUGP4Ow&s', N'Hoa Binh - A province/city in Northern Vietnam, renowned for its mountainous landscapes, ancient cultural heritage, and distinctive cuisine.'),
(N'Hung Yen', N'North', 'https://media.thanhtra.com.vn/public/data/images/0/2022/02/19/travan/pho%CC%82%CC%81-hie%CC%82%CC%81n-1.jpeg', N'Hung Yen - A province/city in Northern Vietnam, renowned for its mountainous landscapes, ancient cultural heritage, and distinctive cuisine.'),
(N'Hai Duong', N'North', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRpzhFtGutS_W02Fr-0hiSq89Y7JzA_vKdnSA&s', N'Hai Duong - A province/city in Northern Vietnam, renowned for its mountainous landscapes, ancient cultural heritage, and distinctive cuisine.'),
(N'Hai Phong', N'North', 'https://vietrapro.com/wp-content/uploads/2017/05/bai-bien-do-son-hai-phong.jpg', N'Hai Phong - A province/city in Northern Vietnam, renowned for its mountainous landscapes, ancient cultural heritage, and distinctive cuisine.'),
(N'Hau Giang', N'South', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRCuDRxQuW4UyoIJKAcItE_ahWHE3_moYpOXg&s', N'Hau Giang - A province/city in Southern Vietnam, vibrant with modern urban centers, tropical islands, and the Mekong Delta waterways.'),
(N'Khanh Hoa', N'Central', 'https://www.uncovervietnam.com/wp-content/uploads/2021/06/bai-dai-beach-cam-ranh-vietnam.jpg', N'Khanh Hoa - A province/city along the Central - Central Highlands region, bringing together captivating coastlines, world heritage sites, and vast highlands.'),
(N'Kien Giang', N'South', 'https://vietnam.travel/sites/default/files/inline-images/du-lich-phu-quoc-thang-10-.jpeg', N'Kien Giang - A province/city in Southern Vietnam, vibrant with modern urban centers, tropical islands, and the Mekong Delta waterways.'),
(N'Kon Tum', N'Central', 'https://tse1.mm.bing.net/th?id=OIP.RzH7A5ksQ9692U5WrfW10gHaFu&pid=Api&P=0&h=220', N'Kon Tum - A province/city along the Central - Central Highlands region, bringing together captivating coastlines, world heritage sites, and vast highlands.'),
(N'Lai Chau', N'North', 'https://www.kynghidongduong.vn/userfiles/images/Vietnam/Sapa/deo-o-quy-ho-sapa-kynghidongduong.vn%20(02).jpg', N'Lai Chau - A province/city in Northern Vietnam, renowned for its mountainous landscapes, ancient cultural heritage, and distinctive cuisine.'),
(N'Long An', N'South', 'https://disantrangan.vn/wp-content/uploads/2021/05/lang_noi_tan_lap_18-1600x1066.jpg', N'Long An - A province/city in Southern Vietnam, vibrant with modern urban centers, tropical islands, and the Mekong Delta waterways.'),
(N'Lao Cai', N'North', 'https://limtravel.vn/wp-content/uploads/2020/10/tour-leo-nui-fansipan-3-1.jpg', N'Lao Cai - A province/city in Northern Vietnam, renowned for its mountainous landscapes, ancient cultural heritage, and distinctive cuisine.'),
(N'Lam Dong', N'Central', 'https://tse3.mm.bing.net/th?id=OIP.chmIO_bl-TWTEivpGFWdCAHaFj&pid=Api&P=0&h=220', N'Lam Dong - A province/city along the Central - Central Highlands region, bringing together captivating coastlines, world heritage sites, and vast highlands.'),
(N'Lang Son', N'North', 'https://cdn.vntrip.vn/cam-nang/wp-content/uploads/2017/03/Tam-Thanh.jpg', N'Lang Son - A province/city in Northern Vietnam, renowned for its mountainous landscapes, ancient cultural heritage, and distinctive cuisine.'),
(N'Nam Dinh', N'North', 'https://photo-cms-vovworld.zadn.vn/w500/Uploaded/vovworld/yzfsm/2020_01_10/kpvn014_AXJU.jpg', N'Nam Dinh - A province/city in Northern Vietnam, renowned for its mountainous landscapes, ancient cultural heritage, and distinctive cuisine.'),
(N'Nghe An', N'Central', 'https://tse3.mm.bing.net/th?id=OIP.3gHvKfVcK1kovpdqLo2OtwAAAA&pid=Api&P=0&h=220', N'Nghe An - A province/city along the Central - Central Highlands region, bringing together captivating coastlines, world heritage sites, and vast highlands.'),
(N'Ninh Binh', N'North', 'https://dulichninhbinh.com.vn/mypicture/images/2020/10/Trang-An-2.jpg', N'Ninh Binh - A province/city in Northern Vietnam, renowned for its mountainous landscapes, ancient cultural heritage, and distinctive cuisine.'),
(N'Ninh Thuan', N'Central', 'https://tse1.mm.bing.net/th?id=OIP.1gJ08quIQVapIDmYLV1GRgHaE7&pid=Api&P=0&h=220', N'Ninh Thuan - A province/city along the Central - Central Highlands region, bringing together captivating coastlines, world heritage sites, and vast highlands.'),
(N'Phu Tho', N'North', 'https://tse4.mm.bing.net/th?id=OIP.14_huh2INyBfjWTu11d8hAHaDX&pid=Api&P=0&h=220', N'Phu Tho - A province/city in Northern Vietnam, renowned for its mountainous landscapes, ancient cultural heritage, and distinctive cuisine.'),
(N'Phu Yen', N'Central', 'https://tse4.mm.bing.net/th?id=OIP.wBFmyTIu6USelBkHI5SOBQHaE7&pid=Api&P=0&h=220', N'Phu Yen - A province/city along the Central - Central Highlands region, bringing together captivating coastlines, world heritage sites, and vast highlands.'),
(N'Quang Binh', N'Central', 'https://tse4.mm.bing.net/th?id=OIP.JdKfzuou2kznDok9wau7EQHaD8&pid=Api&P=0&h=220', N'Quang Binh - A province/city along the Central - Central Highlands region, bringing together captivating coastlines, world heritage sites, and vast highlands.'),
(N'Quang Nam', N'Central', 'http://surl.li/tocerf', N'Quang Nam - A province/city along the Central - Central Highlands region, bringing together captivating coastlines, world heritage sites, and vast highlands.'),
(N'Quang Ngai', N'Central', 'http://surl.li/xvbmjs', N'Quang Ngai - A province/city along the Central - Central Highlands region, bringing together captivating coastlines, world heritage sites, and vast highlands.'),
(N'Quang Ninh', N'North', 'http://surl.li/oadeki', N'Quang Ninh - A province/city in Northern Vietnam, renowned for its mountainous landscapes, ancient cultural heritage, and distinctive cuisine.'),
(N'Quang Tri', N'Central', 'http://surl.li/mebyuu', N'Quang Tri - A province/city along the Central - Central Highlands region, bringing together captivating coastlines, world heritage sites, and vast highlands.'),
(N'Soc Trang', N'South', 'http://surl.li/sgckjk', N'Soc Trang - A province/city in Southern Vietnam, vibrant with modern urban centers, tropical islands, and the Mekong Delta waterways.'),
(N'Son La', N'North', 'http://surl.li/dzxuss', N'Son La - A province/city in Northern Vietnam, renowned for its mountainous landscapes, ancient cultural heritage, and distinctive cuisine.'),
(N'Ho Chi Minh City', N'South', 'http://surl.li/xyzzzd', N'Ho Chi Minh City - A province/city in Southern Vietnam, vibrant with modern urban centers, tropical islands, and the Mekong Delta waterways.'),
(N'Thanh Hoa', N'Central', 'http://surl.li/fpkeqm', N'Thanh Hoa - A province/city along the Central - Central Highlands region, bringing together captivating coastlines, world heritage sites, and vast highlands.'),
(N'Thai Binh', N'North', 'http://surl.li/ivqjww', N'Thai Binh - A province/city in Northern Vietnam, renowned for its mountainous landscapes, ancient cultural heritage, and distinctive cuisine.'),
(N'Thai Nguyen', N'North', 'http://surl.li/uizspq', N'Thai Nguyen - A province/city in Northern Vietnam, renowned for its mountainous landscapes, ancient cultural heritage, and distinctive cuisine.'),
(N'Thua Thien Hue', N'Central', 'http://surl.li/hwchra', N'Thua Thien Hue - A province/city along the Central - Central Highlands region, bringing together captivating coastlines, world heritage sites, and vast highlands.'),
(N'Tien Giang', N'South', 'http://surl.li/rvmwpj', N'Tien Giang - A province/city in Southern Vietnam, vibrant with modern urban centers, tropical islands, and the Mekong Delta waterways.'),
(N'Tra Vinh', N'South', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRDwAYvrczPEgIMA3BxZk7FuuDVdr_85Y0Sbg&s', N'Tra Vinh - A province/city in Southern Vietnam, vibrant with modern urban centers, tropical islands, and the Mekong Delta waterways.'),
(N'Tuyen Quang', N'North', 'https://mia.vn/media/uploads/blog-du-lich/thac-ban-ba-04-1699834746.jpeg', N'Tuyen Quang - A province/city in Northern Vietnam, renowned for its mountainous landscapes, ancient cultural heritage, and distinctive cuisine.'),
(N'Tay Ninh', N'South', 'http://surl.li/zaoqyj', N'Tay Ninh - A province/city in Southern Vietnam, vibrant with modern urban centers, tropical islands, and the Mekong Delta waterways.'),
(N'Vinh Long', N'South', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSo8bVAfvIhdi7Rohc1LwF3awMwhDQ6U-yUKw&s', N'Vinh Long - A province/city in Southern Vietnam, vibrant with modern urban centers, tropical islands, and the Mekong Delta waterways.'),
(N'Vinh Phuc', N'North', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRprv_3BsUfM_Bu9DQrCo3VUSDatb5a73--PQ&s', N'Vinh Phuc - A province/city in Northern Vietnam, renowned for its mountainous landscapes, ancient cultural heritage, and distinctive cuisine.'),
(N'Yen Bai', N'North', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRK66m6GnUSJ7OdjdD2BIgcEkNxillIq3zJeg&s', N'Yen Bai - A province/city in Northern Vietnam, renowned for its mountainous landscapes, ancient cultural heritage, and distinctive cuisine.'),
(N'Dien Bien', N'North', 'https://dienbientv.vn/dataimages/201907/original/images2790806_29.jpg', N'Dien Bien - A province/city in Northern Vietnam, renowned for its mountainous landscapes, ancient cultural heritage, and distinctive cuisine.'),
(N'Da Nang', N'Central', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTM6kdP5kHtS7vvCKTyaUeiWlHxo7LRW9HAeg&s', N'Da Nang - A province/city along the Central - Central Highlands region, bringing together captivating coastlines, world heritage sites, and vast highlands.'),
(N'Dak Lak', N'Central', 'https://cdn.tgdd.vn/Files/2023/09/28/1549550/du-lich-buon-don-dak-lak-7-dia-diem-khong-the-bo-lo-202309282152153920.jpg', N'Dak Lak - A province/city along the Central - Central Highlands region, bringing together captivating coastlines, world heritage sites, and vast highlands.'),
(N'Dak Nong', N'Central', 'https://vcdn1-dulich.vnecdn.net/2023/09/18/thac-lieng-nung-ha-the-bao-169-4064-1297-1695029127.jpg?w=1200&h=0&q=100&dpr=1&fit=crop&s=PEGSVxss36taUtg2gGqjxA', N'Dak Nong - A province/city along the Central - Central Highlands region, bringing together captivating coastlines, world heritage sites, and vast highlands.'),
(N'Dong Nai', N'South', 'https://cattiennationalpark.com.vn/wp-content/uploads/2023/03/word-image-6772-3-768x512.jpeg', N'Dong Nai - A province/city in Southern Vietnam, vibrant with modern urban centers, tropical islands, and the Mekong Delta waterways.'),
(N'Dong Thap', N'South', 'https://tainguyenvamoitruong.vn/images/news/lg-danh-gia-tac-dong-cua-nguoi-dan-den-khu-vuc-vuon-quoc-gia-tram-chim-tai-xa-phu-tho-phu-duc-huyen-tam-nong-tinh-dong-thap_566.jpg', N'Dong Thap - A province/city in Southern Vietnam, vibrant with modern urban centers, tropical islands, and the Mekong Delta waterways.');
GO

-- 3. TOURISM CATEGORIES DATA (CategoryTypes)
INSERT INTO CategoryTypes (category_name, description) VALUES
(N'Beaches, Islands & Resorts', N'Beautiful beaches, bays, islands, hot mineral springs, and luxury resorts'),
(N'Culture & Historical Sites', N'Ancient towns, temples, pagodas, churches, museums, royal tombs, and revolutionary relics'),
(N'Eco-Tourism & Nature Discovery', N'National parks, caves, waterfalls, mountain passes, and riverine orchards'),
(N'Cuisine & Traditional Markets', N'Night markets, highland fairs, Mekong floating markets, and traditional craft villages'),
(N'Amusement Parks & Entertainment', N'Theme parks, modern tourism complexes, and prominent check-in landmarks');
GO

-- 4. ALL 315 TOURIST SPOTS DATA FROM DATASET.XLSX (TouristSpots)
INSERT INTO TouristSpots (location_id, category_id, spot_name, thumbnail_url, short_summary, detailed_article, opening_hours, ticket_price_info, address_detail, is_featured) VALUES
(25, 1, N'Bai Dai Beach Cam Ranh', 'https://www.uncovervietnam.com/wp-content/uploads/2021/06/bai-dai-beach-cam-ranh-vietnam.jpg', N'An unspoiled beach with natural beauty, ideal for relaxing and swimming.', N'An unspoiled beach with natural beauty, ideal for relaxing and swimming.

- Visitor rating: 4.8/5.0 stars.
- Location: Khanh Hoa (Central Vietnam).
- Key highlights: sea, recreation, photography, resort leisure.', N'Open 24/7 (Free access)', N'Free admission', N'Khanh Hoa Province/City, Vietnam', 1),
(25, 2, N'Po Nagar Cham Towers', 'https://tse4.mm.bing.net/th?id=OIP.OHY4mpZ7m_uKpGiC1e9D8wHaF7&pid=Api&P=0&h=220', N'An ancient Cham architectural complex where visitors can explore Cham history and culture.', N'An ancient Cham architectural complex where visitors can explore Cham history and culture.

- Visitor rating: 4.5/5.0 stars.
- Location: Khanh Hoa (Central Vietnam).
- Key highlights: sightseeing, tower, photography, historical relic, culture.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Khanh Hoa Province/City, Vietnam', 0),
(25, 2, N'Dien Khanh Ancient Citadel', 'https://tse2.mm.bing.net/th?id=OIP.BzA87w8zdYgM0o41HtKQCQHaFj&pid=Api&P=0&h=220', N'A historical relic featuring unique ancient citadel architecture built during the Nguyen Dynasty.', N'A historical relic featuring unique ancient citadel architecture built during the Nguyen Dynasty.

- Visitor rating: 4.5/5.0 stars.
- Location: Khanh Hoa (Central Vietnam).
- Key highlights: sightseeing, historical relic, history, photography, culture.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Khanh Hoa Province/City, Vietnam', 0),
(25, 5, N'VinWonders Nha Trang', 'https://tse1.mm.bing.net/th?id=OIP.5z6-9r5crvDbj01RkeQO2gHaDv&pid=Api&P=0&h=220', N'An amusement park on Hon Tre Island featuring a wide variety of thrilling rides and attractions.', N'An amusement park on Hon Tre Island featuring a wide variety of thrilling rides and attractions.

- Visitor rating: 4.6/5.0 stars.
- Location: Khanh Hoa (Central Vietnam).
- Key highlights: park, recreation, entertainment, photography.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Khanh Hoa Province/City, Vietnam', 0),
(25, 3, N'Ba Ho Waterfalls', 'https://cdn1.nhatrangtoday.vn/images/photos/kdl-ba-ho-nha-trang-2.jpg', N'Comprising three crystal-clear mountain pools, ideal for trekking and stream swimming.', N'Comprising three crystal-clear mountain pools, ideal for trekking and stream swimming.

- Visitor rating: 4.3/5.0 stars.
- Location: Khanh Hoa (Central Vietnam).
- Key highlights: stream, photography, recreation.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Khanh Hoa Province/City, Vietnam', 0),
(26, 1, N'Phu Quoc Island', 'https://vietnam.travel/sites/default/files/inline-images/du-lich-phu-quoc-thang-10-.jpeg', N'Kien Giang''s most famous tourist destination, dubbed the ''Pearl Island'' with stunning beaches and luxury resorts.', N'Kien Giang''s most famous tourist destination, dubbed the ''Pearl Island'' with stunning beaches and luxury resorts.

- Visitor rating: 4.8/5.0 stars.
- Location: Kien Giang (Southern Vietnam).
- Key highlights: island, sea, photography, resort leisure, recreation, dining.', N'Open 24/7 (Free access)', N'Free admission', N'Kien Giang Province/City, Vietnam', 1),
(26, 1, N'Mui Nai Beach', 'https://tse1.mm.bing.net/th?id=OIP.Ya_axd_TszOeEk3QppjKMwHaFj&pid=Api&P=0&h=220', N'A gentle, tranquil beach ideal for relaxation and watching the sunset.', N'A gentle, tranquil beach ideal for relaxation and watching the sunset.

- Visitor rating: 4.7/5.0 stars.
- Location: Kien Giang (Southern Vietnam).
- Key highlights: sea, recreation, photography, resort leisure.', N'Open 24/7 (Free access)', N'Free admission', N'Kien Giang Province/City, Vietnam', 0),
(26, 2, N'Lang Cat Pagoda', 'https://tse4.mm.bing.net/th?id=OIP.8FZLE40kihfcd4nTAkjEZQHaFj&pid=Api&P=0&h=220', N'An ancient pagoda steeped in traditional Buddhist heritage.', N'An ancient pagoda steeped in traditional Buddhist heritage.

- Visitor rating: 4.4/5.0 stars.
- Location: Kien Giang (Southern Vietnam).
- Key highlights: pagoda, sightseeing, culture.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Kien Giang Province/City, Vietnam', 0),
(26, 3, N'U Minh Thuong National Park', 'https://nucuoimekong.com/wp-content/uploads/vuon-quoc-gia-u-minh-thuong-toan-canh.jpg', N'A lush mangrove forest with a rich ecosystem, ideal for wildlife discovery and boat tours.', N'A lush mangrove forest with a rich ecosystem, ideal for wildlife discovery and boat tours.

- Visitor rating: 4.6/5.0 stars.
- Location: Kien Giang (Southern Vietnam).
- Key highlights: forest, sightseeing, photography.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Kien Giang Province/City, Vietnam', 0),
(26, 2, N'Tomb of Chi Su', 'https://tse2.mm.bing.net/th?id=OIP.TzRGCJsnEfeGXnPqQQFTLgHaFj&pid=Api&P=0&h=220', N'A renowned historical site associated with the resistance war against French colonialism.', N'A renowned historical site associated with the resistance war against French colonialism.

- Visitor rating: 4.4/5.0 stars.
- Location: Kien Giang (Southern Vietnam).
- Key highlights: historical relic, history.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Kien Giang Province/City, Vietnam', 0),
(27, 2, N'Kon Tum Wooden Church', 'https://tse1.mm.bing.net/th?id=OIP.RzH7A5ksQ9692U5WrfW10gHaFu&pid=Api&P=0&h=220', N'An iconic landmark of Kon Tum featuring a unique blend of Romanesque architecture and Central Highlands culture.', N'An iconic landmark of Kon Tum featuring a unique blend of Romanesque architecture and Central Highlands culture.

- Visitor rating: 4.4/5.0 stars.
- Location: Kon Tum (Central Vietnam).
- Key highlights: religion, sightseeing, photography, culture.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Kon Tum Province/City, Vietnam', 0),
(27, 3, N'Kon Klor Suspension Bridge', 'https://kontumtrip.com/wp-content/uploads/2021/03/cau-treo-kon-klor-%E2%80%98dai-lua-mau-cam-ben-dong-dak-bla-1615296514-600x600.jpg', N'The largest and most scenic suspension bridge in Kon Tum, spanning the Dak Bla River amidst rice fields and lush hills.', N'The largest and most scenic suspension bridge in Kon Tum, spanning the Dak Bla River amidst rice fields and lush hills.

- Visitor rating: 4.6/5.0 stars.
- Location: Kon Tum (Central Vietnam).
- Key highlights: suspension bridge, photography, sightseeing.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Kon Tum Province/City, Vietnam', 0),
(27, 3, N'Chu Mom Ray National Park', 'https://tse3.mm.bing.net/th?id=OIP.QOcHIfacwNqsrxuaNNlZ4gHaEr&pid=Api&P=0&h=220', N'One of Vietnam''s largest nature reserves, renowned for its rich biodiversity, primary forests, and rare wildlife.', N'One of Vietnam''s largest nature reserves, renowned for its rich biodiversity, primary forests, and rare wildlife.

- Visitor rating: 4.5/5.0 stars.
- Location: Kon Tum (Central Vietnam).
- Key highlights: forest, sightseeing, photography.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Kon Tum Province/City, Vietnam', 0),
(27, 3, N'Ngoc Linh Peak', 'https://tse4.mm.bing.net/th?id=OIP.yYzLVlMeUpU6vk_7d0gLjAHaE8&pid=Api&P=0&h=220', N'The highest mountain peak in the Central Highlands along the Truong Son Range, home to many rare flora and fauna species.', N'The highest mountain peak in the Central Highlands along the Truong Son Range, home to many rare flora and fauna species.

- Visitor rating: 4.4/5.0 stars.
- Location: Kon Tum (Central Vietnam).
- Key highlights: mountain, expedition, photography.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Kon Tum Province/City, Vietnam', 0),
(27, 3, N'Dak To Waterfall', 'https://cdn.tgdd.vn/Files/2023/09/11/1546829/du-lich-dak-to-kon-tum-di-dau-5-dia-diem-duoc-yeu-thich-202309112252096063.jpg', N'Located near Dak To town, this pristine and peaceful waterfall is ideal for unwinding in nature.', N'Located near Dak To town, this pristine and peaceful waterfall is ideal for unwinding in nature.

- Visitor rating: 4.3/5.0 stars.
- Location: Kon Tum (Central Vietnam).
- Key highlights: waterfall, stream, sightseeing, photography.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Kon Tum Province/City, Vietnam', 0),
(28, 2, N'O Quy Ho Pass', 'https://www.kynghidongduong.vn/userfiles/images/Vietnam/Sapa/deo-o-quy-ho-sapa-kynghidongduong.vn%20(02).jpg', N'One of the ''Four Great Mountain Passes'' of Northwest Vietnam, connecting Lao Cai and Lai Chau with majestic scenery.', N'One of the ''Four Great Mountain Passes'' of Northwest Vietnam, connecting Lao Cai and Lai Chau with majestic scenery.

- Visitor rating: 4.5/5.0 stars.
- Location: Lai Chau (Northern Vietnam).
- Key highlights: mountain pass, sightseeing, photography.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Lai Chau Province/City, Vietnam', 0),
(28, 3, N'Pu Ta Leng Peak', 'https://tse4.mm.bing.net/th?id=OIP.BiJgl7PpikStQvCnsbFBnQHaEc&pid=Api&P=0&h=220', N'Vietnam''s second-highest peak (3,049m) in the Hoang Lien Son Range, known as the ''Second Roof of Indochina''.', N'Vietnam''s second-highest peak (3,049m) in the Hoang Lien Son Range, known as the ''Second Roof of Indochina''.

- Visitor rating: 4.6/5.0 stars.
- Location: Lai Chau (Northern Vietnam).
- Key highlights: mountain, expedition, photography, discovery.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Lai Chau Province/City, Vietnam', 0),
(28, 2, N'Muong Than Rice Fields', 'https://tse2.mm.bing.net/th?id=OIP.9LboGnBOwneYQW4KMBKl9gHaEK&pid=Api&P=0&h=220', N'During the harvest season, Muong Than fields glow in golden hues, creating a poetic natural landscape.', N'During the harvest season, Muong Than fields glow in golden hues, creating a poetic natural landscape.

- Visitor rating: 4.7/5.0 stars.
- Location: Lai Chau (Northern Vietnam).
- Key highlights: fields, photography, sightseeing.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Lai Chau Province/City, Vietnam', 0),
(28, 2, N'Lai Chau Hydropower Lake', 'https://tse2.mm.bing.net/th?id=OIP.l_QHXHqnrJUG2mNIawZdzAHaFj&pid=Api&P=0&h=220', N'A vast man-made reservoir formed by the Lai Chau Hydropower Plant amidst scenic mountain landscapes.', N'A vast man-made reservoir formed by the Lai Chau Hydropower Plant amidst scenic mountain landscapes.

- Visitor rating: 4.5/5.0 stars.
- Location: Lai Chau (Northern Vietnam).
- Key highlights: hydropower lake, sightseeing, photography.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Lai Chau Province/City, Vietnam', 0),
(28, 4, N'Sin Ho Highland Market', 'https://tse3.mm.bing.net/th?id=OIP.DttHClSeqyAUJH2yDY5JVAHaE7&pid=Api&P=0&h=220', N'A bustling trading hub where Thai, H''Mong, Dao, and Lu ethnic communities gather.', N'A bustling trading hub where Thai, H''Mong, Dao, and Lu ethnic communities gather.

- Visitor rating: 4.3/5.0 stars.
- Location: Lai Chau (Northern Vietnam).
- Key highlights: market, dining, sightseeing, culture.', N'Open 24/7 (Free access)', N'Free admission', N'Lai Chau Province/City, Vietnam', 0),
(31, 3, N'Xuan Huong Lake', 'https://tse3.mm.bing.net/th?id=OIP.chmIO_bl-TWTEivpGFWdCAHaFj&pid=Api&P=0&h=220', N'The iconic symbol of Da Lat located right in the city center, surrounded by pine forests and flower gardens.', N'The iconic symbol of Da Lat located right in the city center, surrounded by pine forests and flower gardens.

- Visitor rating: 4.7/5.0 stars.
- Location: Lam Dong (Central Vietnam).
- Key highlights: lake, photography, sightseeing, recreation.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Lam Dong Province/City, Vietnam', 1),
(31, 2, N'Truc Lam Zen Monastery', 'https://tse1.mm.bing.net/th?id=OIP.0pUp5Fpj3xerMHL6wzKj_QHaFj&pid=Api&P=0&h=220', N'A famous Zen monastery near Tuyen Lam Lake offering serene architecture and a peaceful atmosphere.', N'A famous Zen monastery near Tuyen Lam Lake offering serene architecture and a peaceful atmosphere.

- Visitor rating: 4.6/5.0 stars.
- Location: Lam Dong (Central Vietnam).
- Key highlights: pagoda, sightseeing, culture.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Lam Dong Province/City, Vietnam', 0),
(31, 4, N'Da Lat Night Market', 'https://tse3.mm.bing.net/th?id=OIP.nBiR1UiYs6NlbrXhm_FL5wHaE6&pid=Api&P=0&h=220', N'A lively night market where you can savor local specialties like grilled rice paper, hot soy milk, and shop for souvenirs.', N'A lively night market where you can savor local specialties like grilled rice paper, hot soy milk, and shop for souvenirs.

- Visitor rating: 4.8/5.0 stars.
- Location: Lam Dong (Central Vietnam).
- Key highlights: market, dining, sightseeing, culture.', N'Open 24/7 (Free access)', N'Free admission', N'Lam Dong Province/City, Vietnam', 0),
(31, 2, N'Bao Dai Summer Palace', 'https://tse3.mm.bing.net/th?id=OIP.FGJV3cBpn9MxjuFGoEEKZAHaE8&pid=Api&P=0&h=220', N'One of Emperor Bao Dai''s three mansions in Da Lat, showcasing refined French colonial architecture.', N'One of Emperor Bao Dai''s three mansions in Da Lat, showcasing refined French colonial architecture.

- Visitor rating: 4.5/5.0 stars.
- Location: Lam Dong (Central Vietnam).
- Key highlights: historical relic, history, culture, sightseeing, photography.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Lam Dong Province/City, Vietnam', 0),
(31, 3, N'Elephant Waterfall', 'https://agotourist.com/wp-content/uploads/2022/05/thac-voi-duoc-chung-nhan-la-thang-canh-quoc-gia.jpg', N'Located in Nam Ban, the majestic and untamed Elephant Waterfall is a must-visit for nature explorers.', N'Located in Nam Ban, the majestic and untamed Elephant Waterfall is a must-visit for nature explorers.

- Visitor rating: 4.5/5.0 stars.
- Location: Lam Dong (Central Vietnam).
- Key highlights: waterfall, stream, sightseeing, photography.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Lam Dong Province/City, Vietnam', 0),
(32, 2, N'Tam Thanh Cave', 'https://cdn.vntrip.vn/cam-nang/wp-content/uploads/2017/03/Tam-Thanh.jpg', N'Hailed as the ''First of the Eight Scenic Wonders of Lang Son'', featuring fascinating stalactites and a 15th-century Amitabha Buddha statue.', N'Hailed as the ''First of the Eight Scenic Wonders of Lang Son'', featuring fascinating stalactites and a 15th-century Amitabha Buddha statue.

- Visitor rating: 4.2/5.0 stars.
- Location: Lang Son (Northern Vietnam).
- Key highlights: cavern, sightseeing, expedition, photography.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Lang Son Province/City, Vietnam', 0),
(32, 4, N'Dong Kinh Market', 'https://tse2.mm.bing.net/th?id=OIP.jIAxzffR49430SWWKToE6wHaEx&pid=Api&P=0&h=220', N'The largest commercial center in Lang Son, famous for its wide variety of goods.', N'The largest commercial center in Lang Son, famous for its wide variety of goods.

- Visitor rating: 4.5/5.0 stars.
- Location: Lang Son (Northern Vietnam).
- Key highlights: market, dining, sightseeing, culture, shopping.', N'Open 24/7 (Free access)', N'Free admission', N'Lang Son Province/City, Vietnam', 0),
(32, 3, N'Huu Nghi International Border Gate', 'https://tse1.mm.bing.net/th?id=OIP.Wf6JQTisUsMbq6-2euQeKQHaFj&pid=Api&P=0&h=220', N'A major international border crossing between Vietnam and China located along National Highway 1A.', N'A major international border crossing between Vietnam and China located along National Highway 1A.

- Visitor rating: 4.7/5.0 stars.
- Location: Lang Son (Northern Vietnam).
- Key highlights: sightseeing, shopping, culture, photography.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Lang Son Province/City, Vietnam', 0),
(32, 2, N'Bong Lau Pass', 'https://tse4.mm.bing.net/th?id=OIP.bjd29nTPNt90j6mM3SC0qAHaEX&pid=Api&P=0&h=220', N'A scenic mountain pass renowned for its winding curves and breathtaking natural vistas.', N'A scenic mountain pass renowned for its winding curves and breathtaking natural vistas.

- Visitor rating: 4.2/5.0 stars.
- Location: Lang Son (Northern Vietnam).
- Key highlights: sightseeing, photography.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Lang Son Province/City, Vietnam', 0),
(32, 2, N'Tien Pagoda', 'https://tse2.mm.bing.net/th?id=OIP.FxWdyg8edX5JSQPZPlZ8dwHaE7&pid=Api&P=0&h=220', N'Nestled on Dai Tuong Mountain, Tien Pagoda is tied to local legends and rich Buddhist traditions.', N'Nestled on Dai Tuong Mountain, Tien Pagoda is tied to local legends and rich Buddhist traditions.

- Visitor rating: 4.3/5.0 stars.
- Location: Lang Son (Northern Vietnam).
- Key highlights: pagoda, sightseeing, culture.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Lang Son Province/City, Vietnam', 0),
(30, 3, N'Fansipan Peak', 'https://limtravel.vn/wp-content/uploads/2020/10/tour-leo-nui-fansipan-3-1.jpg', N'Known as the ''Roof of Indochina'', standing at an altitude of 3,147 meters.', N'Known as the ''Roof of Indochina'', standing at an altitude of 3,147 meters.

- Visitor rating: 4.8/5.0 stars.
- Location: Lao Cai (Northern Vietnam).
- Key highlights: mountain, sightseeing, expedition, photography.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Lao Cai Province/City, Vietnam', 1),
(30, 2, N'O Quy Ho Heaven Gate', 'https://media.techcity.cloud/vietnam.vn/2023/09/cong-troi-o-quy-ho-sapa_26-09-2022_175234433.jpg', N'Situated atop O Quy Ho Pass, one of Northwest Vietnam''s Four Great Passes linking Lao Cai and Lai Chau.', N'Situated atop O Quy Ho Pass, one of Northwest Vietnam''s Four Great Passes linking Lao Cai and Lai Chau.

- Visitor rating: 4.5/5.0 stars.
- Location: Lao Cai (Northern Vietnam).
- Key highlights: mountain pass, sightseeing, photography.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Lao Cai Province/City, Vietnam', 0),
(30, 4, N'Bac Ha Sunday Market', 'https://tse1.mm.bing.net/th?id=OIP.4K8zaZgInJkSkftXRLz_-wHaFA&pid=Api&P=0&h=220', N'Famous for colorful brocade textiles, highland produce, and traditional dishes of the H''Mong and Dao ethnic groups.', N'Famous for colorful brocade textiles, highland produce, and traditional dishes of the H''Mong and Dao ethnic groups.

- Visitor rating: 4.3/5.0 stars.
- Location: Lao Cai (Northern Vietnam).
- Key highlights: market, sightseeing, dining, shopping.', N'Open 24/7 (Free access)', N'Free admission', N'Lao Cai Province/City, Vietnam', 0),
(30, 2, N'Love Waterfall', 'https://docmiendatnuoc.com/wp-content/uploads/2019/07/thac-tinh-yeu-sapa-1.jpg', N'A romantic destination featuring a crystal-clear stream cascading through primeval forest.', N'A romantic destination featuring a crystal-clear stream cascading through primeval forest.

- Visitor rating: 4.5/5.0 stars.
- Location: Lao Cai (Northern Vietnam).
- Key highlights: waterfall, stream, sightseeing, photography.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Lao Cai Province/City, Vietnam', 0),
(30, 2, N'Thuong Temple', 'https://52hz.vn/wp-content/uploads/2023/01/31-den-thuong-lao-cai-chinh-dien.jpg', N'A sacred temple dedicated to Tran Hung Dao, the legendary military commander in Vietnamese history.', N'A sacred temple dedicated to Tran Hung Dao, the legendary military commander in Vietnamese history.

- Visitor rating: 4.3/5.0 stars.
- Location: Lao Cai (Northern Vietnam).
- Key highlights: temple, sightseeing, photography, history.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Lao Cai Province/City, Vietnam', 0),
(29, 3, N'Tan Lap Floating Village', 'https://disantrangan.vn/wp-content/uploads/2021/05/lang_noi_tan_lap_18-1600x1066.jpg', N'A vast flooded cajuput forest famous for its nearly 5km elevated trail winding through the woods.', N'A vast flooded cajuput forest famous for its nearly 5km elevated trail winding through the woods.

- Visitor rating: 4.4/5.0 stars.
- Location: Long An (Southern Vietnam).
- Key highlights: forest, sightseeing, photography.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Long An Province/City, Vietnam', 0),
(29, 2, N'Hundred-Pillar Ancient House', 'https://tse4.mm.bing.net/th?id=OIP.E5QmqrexARskIuVpHN_f3wHaFR&pid=Api&P=0&h=220', N'A unique heritage house featuring 120 intricately carved precious timber pillars.', N'A unique heritage house featuring 120 intricately carved precious timber pillars.

- Visitor rating: 4.5/5.0 stars.
- Location: Long An (Southern Vietnam).
- Key highlights: sightseeing, photography, culture, historical relic.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Long An Province/City, Vietnam', 0),
(29, 2, N'Ton Thanh Pagoda', 'https://tse4.mm.bing.net/th?id=OIP.4g4eE5ZOp5g9_9DlwrJZrwHaEw&pid=Api&P=0&h=220', N'The historic pagoda where patriot-poet Nguyen Dinh Chieu once lived and composed ''Funeral Oration for the Can Giuoc Martyrs''.', N'The historic pagoda where patriot-poet Nguyen Dinh Chieu once lived and composed ''Funeral Oration for the Can Giuoc Martyrs''.

- Visitor rating: 4.6/5.0 stars.
- Location: Long An (Southern Vietnam).
- Key highlights: pagoda, sightseeing, culture.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Long An Province/City, Vietnam', 0),
(29, 3, N'Vam Co River', 'https://tse2.mm.bing.net/th?id=OIP.ZorRqKgh2xWA02dJByJFpQHaEK&pid=Api&P=0&h=220', N'Two major river branches flowing through Long An, creating its signature Mekong waterway scenery.', N'Two major river branches flowing through Long An, creating its signature Mekong waterway scenery.

- Visitor rating: 4.2/5.0 stars.
- Location: Long An (Southern Vietnam).
- Key highlights: river, sightseeing, photography.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Long An Province/City, Vietnam', 0),
(29, 4, N'Tan An Night Market', 'https://tse1.mm.bing.net/th?id=OIP.pqR8Xckg_RDQQn2YZLpmegHaEK&pid=Api&P=0&h=220', N'An ideal spot to sample local street food and shop for Long An specialties.', N'An ideal spot to sample local street food and shop for Long An specialties.

- Visitor rating: 4.7/5.0 stars.
- Location: Long An (Southern Vietnam).
- Key highlights: market, sightseeing, dining, shopping.', N'Open 24/7 (Free access)', N'Free admission', N'Long An Province/City, Vietnam', 0),
(33, 2, N'Phu Nhai Basilica', 'https://photo-cms-vovworld.zadn.vn/w500/Uploaded/vovworld/yzfsm/2020_01_10/kpvn014_AXJU.jpg', N'One of the largest and oldest churches in Vietnam, renowned for its grand Gothic architecture.', N'One of the largest and oldest churches in Vietnam, renowned for its grand Gothic architecture.

- Visitor rating: 4.5/5.0 stars.
- Location: Nam Dinh (Northern Vietnam).
- Key highlights: church, sightseeing, photography.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Nam Dinh Province/City, Vietnam', 0),
(33, 2, N'Tran Temple', 'https://tse3.mm.bing.net/th?id=OIP.CNccGQUyOTTpBixYdfCL5wHaE7&pid=Api&P=0&h=220', N'Located in Loc Vuong Ward, Nam Dinh City, honoring the Tran Dynasty kings and their glorious history.', N'Located in Loc Vuong Ward, Nam Dinh City, honoring the Tran Dynasty kings and their glorious history.

- Visitor rating: 4.3/5.0 stars.
- Location: Nam Dinh (Northern Vietnam).
- Key highlights: temple, sightseeing, photography, history.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Nam Dinh Province/City, Vietnam', 0),
(33, 3, N'Xuan Thuy National Park', 'https://tse4.mm.bing.net/th?id=OIP.DfkyYRBhnuiU-rR43dUeJAHaFS&pid=Api&P=0&h=220', N'A Ramsar wetland nature reserve located in Giao Thuy District at the Red River estuary.', N'A Ramsar wetland nature reserve located in Giao Thuy District at the Red River estuary.

- Visitor rating: 4.6/5.0 stars.
- Location: Nam Dinh (Northern Vietnam).
- Key highlights: forest, sightseeing, photography.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Nam Dinh Province/City, Vietnam', 0),
(33, 4, N'Vieng Market', 'https://phuday.com/wp-content/uploads/2020/01/cho-vieng-phu-day-nam-dinh-768x432.jpg', N'A unique annual fair held only once a year on the night of the 7th and early morning of the 8th day of the Lunar New Year.', N'A unique annual fair held only once a year on the night of the 7th and early morning of the 8th day of the Lunar New Year.

- Visitor rating: 4.6/5.0 stars.
- Location: Nam Dinh (Northern Vietnam).
- Key highlights: market, sightseeing, dining, shopping.', N'Open 24/7 (Free access)', N'Free admission', N'Nam Dinh Province/City, Vietnam', 0),
(33, 2, N'Vi Xuyen Lake', 'https://tse3.mm.bing.net/th?id=OIP.mrQZh6uVh3jWDHuvlXNjHwHaFj&pid=Api&P=0&h=220', N'Located in the heart of Nam Dinh City, offering a peaceful green space for strolling and relaxation.', N'Located in the heart of Nam Dinh City, offering a peaceful green space for strolling and relaxation.

- Visitor rating: 4.5/5.0 stars.
- Location: Nam Dinh (Northern Vietnam).
- Key highlights: lake, sightseeing, photography.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Nam Dinh Province/City, Vietnam', 0),
(34, 2, N'Sen Village (Kim Lien)', 'https://tse3.mm.bing.net/th?id=OIP.3gHvKfVcK1kovpdqLo2OtwAAAA&pid=Api&P=0&h=220', N'Featuring a humble thatched cottage, Coc Well, and memorabilia from President Ho Chi Minh''s childhood.', N'Featuring a humble thatched cottage, Coc Well, and memorabilia from President Ho Chi Minh''s childhood.

- Visitor rating: 4.7/5.0 stars.
- Location: Nghe An (Central Vietnam).
- Key highlights: history, sightseeing, historical relic, culture.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Nghe An Province/City, Vietnam', 1),
(34, 2, N'Cua Lo Beach', 'https://tse1.mm.bing.net/th?id=OIP.hzSUzcdB1G9w2e52jf6HHAHaD-&pid=Api&P=0&h=220', N'One of Central Vietnam''s finest beaches, attracting visitors with fine white sand, clear blue waters, and fresh seafood.', N'One of Central Vietnam''s finest beaches, attracting visitors with fine white sand, clear blue waters, and fresh seafood.

- Visitor rating: 4.6/5.0 stars.
- Location: Nghe An (Central Vietnam).
- Key highlights: sea, recreation, photography, resort leisure.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Nghe An Province/City, Vietnam', 0),
(34, 2, N'Truong Bon Historical Site', 'https://tse3.mm.bing.net/th?id=OIP.XdhDVeaTTt6NYVOiOOHpSAHaEK&pid=Api&P=0&h=220', N'An important historical monument commemorating the heroic youth volunteers who sacrificed their lives during the war.', N'An important historical monument commemorating the heroic youth volunteers who sacrificed their lives during the war.

- Visitor rating: 4.5/5.0 stars.
- Location: Nghe An (Central Vietnam).
- Key highlights: history, sightseeing, historical relic, culture.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Nghe An Province/City, Vietnam', 0),
(34, 1, N'Thanh Chuong Tea Hills', 'https://cdn.vntrip.vn/cam-nang/wp-content/uploads/2017/08/doi-che-thanh-chuong.jpg', N'Dubbed the ''Tea Oasis'', these terraced green tea islands are perfect for photography and fresh air.', N'Dubbed the ''Tea Oasis'', these terraced green tea islands are perfect for photography and fresh air.

- Visitor rating: 4.5/5.0 stars.
- Location: Nghe An (Central Vietnam).
- Key highlights: hill, sightseeing, photography.', N'Open 24/7 (Free access)', N'Free admission', N'Nghe An Province/City, Vietnam', 0),
(34, 2, N'Tham Om Cave', 'https://tse1.mm.bing.net/th?id=OIP.dqYi6NCHovDo0Srdp6NMwQHaE8&pid=Api&P=0&h=220', N'A vast limestone cave adorned with surreal stalactites and unique rock formations.', N'A vast limestone cave adorned with surreal stalactites and unique rock formations.

- Visitor rating: 4.3/5.0 stars.
- Location: Nghe An (Central Vietnam).
- Key highlights: caves, expedition, photography.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Nghe An Province/City, Vietnam', 0);
GO
INSERT INTO TouristSpots (location_id, category_id, spot_name, thumbnail_url, short_summary, detailed_article, opening_hours, ticket_price_info, address_detail, is_featured) VALUES
(35, 2, N'Trang An Scenic Landscape Complex', 'https://dulichninhbinh.com.vn/mypicture/images/2020/10/Trang-An-2.jpg', N'A UNESCO World Cultural and Natural Heritage site famed for dramatic karst mountains and water-filled caves.', N'A UNESCO World Cultural and Natural Heritage site famed for dramatic karst mountains and water-filled caves.

- Visitor rating: 4.6/5.0 stars.
- Location: Ninh Binh (Northern Vietnam).
- Key highlights: sightseeing, photography, culture, historical relic.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Ninh Binh Province/City, Vietnam', 0),
(35, 2, N'Tam Coc', 'https://tse2.mm.bing.net/th?id=OIP.e1wQWQ7OBNItnMauRi6uwgHaEo&pid=Api&P=0&h=220', N'Nicknamed ''Ha Long Bay on Land'', showcasing limestone karsts, lush rice paddies, and the winding Ngo Dong River.', N'Nicknamed ''Ha Long Bay on Land'', showcasing limestone karsts, lush rice paddies, and the winding Ngo Dong River.

- Visitor rating: 4.7/5.0 stars.
- Location: Ninh Binh (Northern Vietnam).
- Key highlights: sightseeing, photography, culture, historical relic.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Ninh Binh Province/City, Vietnam', 0),
(35, 2, N'Hoa Lu Ancient Capital', 'https://tse3.mm.bing.net/th?id=OIP.HKYPnw54Dsgh0XZTqKPKyQHaE7&pid=Api&P=0&h=220', N'The 10th-century capital of Dai Co Viet under the Dinh and Early Le dynasties, preserving vital historical relics.', N'The 10th-century capital of Dai Co Viet under the Dinh and Early Le dynasties, preserving vital historical relics.

- Visitor rating: 4.5/5.0 stars.
- Location: Ninh Binh (Northern Vietnam).
- Key highlights: history, sightseeing, historical relic, culture.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Ninh Binh Province/City, Vietnam', 0),
(35, 3, N'Cuc Phuong National Park', 'https://tse2.mm.bing.net/th?id=OIP.V7YRaVEqqQndhpDcL0tNSQHaD8&pid=Api&P=0&h=220', N'Vietnam''s first national park, boasting rich biodiversity, thousand-year-old ancient trees, and prehistoric caves.', N'Vietnam''s first national park, boasting rich biodiversity, thousand-year-old ancient trees, and prehistoric caves.

- Visitor rating: 4.8/5.0 stars.
- Location: Ninh Binh (Northern Vietnam).
- Key highlights: forest, sightseeing, photography.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Ninh Binh Province/City, Vietnam', 0),
(35, 2, N'Dong Chuong Lake', 'https://dulichdiaphuong.com/imgs/tinh-ninh-binh/ho-dong-chuong.jpg', N'A tranquil, poetic natural freshwater lake nestled amidst lush pine forests.', N'A tranquil, poetic natural freshwater lake nestled amidst lush pine forests.

- Visitor rating: 4.3/5.0 stars.
- Location: Ninh Binh (Northern Vietnam).
- Key highlights: lake, photography, sightseeing, recreation.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Ninh Binh Province/City, Vietnam', 0),
(36, 2, N'Vinh Hy Bay', 'https://tse1.mm.bing.net/th?id=OIP.1gJ08quIQVapIDmYLV1GRgHaE7&pid=Api&P=0&h=220', N'One of Vietnam''s four most beautiful bays, impressing visitors with turquoise waters, white sand beaches, and vibrant coral reefs.', N'One of Vietnam''s four most beautiful bays, impressing visitors with turquoise waters, white sand beaches, and vibrant coral reefs.

- Visitor rating: 4.6/5.0 stars.
- Location: Ninh Thuan (Central Vietnam).
- Key highlights: bay, sightseeing, photography, resort leisure, recreation.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Ninh Thuan Province/City, Vietnam', 0),
(36, 3, N'Nui Chua National Park', 'https://media.mia.vn/uploads/blog-du-lich/vuon-quoc-gia-nui-chua-khu-du-tru-sinh-quyen-moi-cua-the-gioi-1-1658800083.jpg', N'A nature reserve with a unique semi-arid forest ecosystem, recognized as a UNESCO World Biosphere Reserve.', N'A nature reserve with a unique semi-arid forest ecosystem, recognized as a UNESCO World Biosphere Reserve.

- Visitor rating: 4.7/5.0 stars.
- Location: Ninh Thuan (Central Vietnam).
- Key highlights: forest, sightseeing, photography.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Ninh Thuan Province/City, Vietnam', 0),
(36, 2, N'Po Klong Garai Towers', 'https://tse3.mm.bing.net/th?id=OIP.LO2tIYILI_ngw7Kxfq0L7AHaE5&pid=Api&P=0&h=220', N'A sacred complex honoring King Po Klong Garai, showcasing exquisite Cham architecture and stone sculpture.', N'A sacred complex honoring King Po Klong Garai, showcasing exquisite Cham architecture and stone sculpture.

- Visitor rating: 4.5/5.0 stars.
- Location: Ninh Thuan (Central Vietnam).
- Key highlights: tower, sightseeing, photography, historical relic.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Ninh Thuan Province/City, Vietnam', 0),
(36, 4, N'Ninh Thuan Vineyards', 'https://tse2.mm.bing.net/th?id=OIP.6FjDfpDUcJ0jZrJAVJKVGQHaEK&pid=Api&P=0&h=220', N'Famous local vineyards offering fresh grapes, grape syrup, and regional wine products.', N'Famous local vineyards offering fresh grapes, grape syrup, and regional wine products.

- Visitor rating: 4.2/5.0 stars.
- Location: Ninh Thuan (Central Vietnam).
- Key highlights: sightseeing, dining, shopping, photography.', N'Open 24/7 (Free access)', N'Free admission', N'Ninh Thuan Province/City, Vietnam', 0),
(36, 3, N'Nai Lagoon', 'https://mia.vn/media/uploads/blog-du-lich/dam-nai-tri-thuy-buc-tranh-thien-nhien-binh-yen-giua-nui-doi-11-1658130042.jpg', N'A vast saltwater lagoon in Ninh Thuan home to abundant marine life and aquaculture.', N'A vast saltwater lagoon in Ninh Thuan home to abundant marine life and aquaculture.

- Visitor rating: 4.5/5.0 stars.
- Location: Ninh Thuan (Central Vietnam).
- Key highlights: lagoon, photography, sightseeing, recreation.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Ninh Thuan Province/City, Vietnam', 0),
(37, 2, N'Hung Kings Temple', 'https://tse4.mm.bing.net/th?id=OIP.14_huh2INyBfjWTu11d8hAHaDX&pid=Api&P=0&h=220', N'A Special National Historical Site honoring the Hung Kings, the legendary founders of the Vietnamese nation.', N'A Special National Historical Site honoring the Hung Kings, the legendary founders of the Vietnamese nation.

- Visitor rating: 4.7/5.0 stars.
- Location: Phu Tho (Northern Vietnam).
- Key highlights: temple, sightseeing, photography, history.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Phu Tho Province/City, Vietnam', 1),
(37, 2, N'Hung Lo Ancient Village', 'https://tse1.mm.bing.net/th?id=OIP.PuN6PGPDxH26j32lV3PDNwHaFj&pid=Api&P=0&h=220', N'Renowned for centuries-old traditional houses and heritage crafts such as making banh chung and banh giay.', N'Renowned for centuries-old traditional houses and heritage crafts such as making banh chung and banh giay.

- Visitor rating: 4.5/5.0 stars.
- Location: Phu Tho (Northern Vietnam).
- Key highlights: ancient village, sightseeing, history, photography.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Phu Tho Province/City, Vietnam', 0),
(37, 5, N'Dao Ngoc Xanh Eco-Resort', 'https://tse1.mm.bing.net/th?id=OIP.7efND2yzFvvpeKQnvS52ygHaEb&pid=Api&P=0&h=220', N'An eco-tourism and resort complex featuring lush landscapes, a water park, thrill rides, and hot mineral springs.', N'An eco-tourism and resort complex featuring lush landscapes, a water park, thrill rides, and hot mineral springs.

- Visitor rating: 4.7/5.0 stars.
- Location: Phu Tho (Northern Vietnam).
- Key highlights: sightseeing, photography, resort leisure, recreation, dining.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Phu Tho Province/City, Vietnam', 0),
(37, 2, N'Xuan Son National Park', 'https://tse2.mm.bing.net/th?id=OIP.P0f3XiQklTZTeh11_svtbwHaFt&pid=Api&P=0&h=220', N'One of Northern Vietnam''s largest nature reserves, rich in tropical forest ecosystems and diverse wildlife.', N'One of Northern Vietnam''s largest nature reserves, rich in tropical forest ecosystems and diverse wildlife.

- Visitor rating: 4.6/5.0 stars.
- Location: Phu Tho (Northern Vietnam).
- Key highlights: forest, sightseeing, photography.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Phu Tho Province/City, Vietnam', 0),
(37, 1, N'Thanh Thuy Hot Springs', 'https://tuongtaccongdong.s3.amazonaws.com/a4c1ca5a-cbd3-4f89-a276-0a70527ffa7a/79554a07-25ed-475e-b814-d62ae7bd06ea.jpg', N'A renowned wellness destination offering modern hot mineral spring resorts and spa therapies.', N'A renowned wellness destination offering modern hot mineral spring resorts and spa therapies.

- Visitor rating: 4.5/5.0 stars.
- Location: Phu Tho (Northern Vietnam).
- Key highlights: stream, photography, recreation, resort leisure.', N'Open 24/7 (Free access)', N'Free admission', N'Phu Tho Province/City, Vietnam', 0),
(38, 2, N'Ganh Da Dia (Cliff of Stone Plates)', 'https://tse4.mm.bing.net/th?id=OIP.wBFmyTIu6USelBkHI5SOBQHaE7&pid=Api&P=0&h=220', N'A unique geological wonder featuring thousands of hexagonal basalt columns stacked like giant plates by the sea.', N'A unique geological wonder featuring thousands of hexagonal basalt columns stacked like giant plates by the sea.

- Visitor rating: 4.7/5.0 stars.
- Location: Phu Yen (Central Vietnam).
- Key highlights: sea, recreation, photography, sightseeing.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Phu Yen Province/City, Vietnam', 1),
(38, 2, N'Hon Yen Islet', 'https://tse2.mm.bing.net/th?id=OIP.5r-1v-qQkq4A7RZF8ZALHgHaE7&pid=Api&P=0&h=220', N'A small, unspoiled islet famous for its exposed coral reefs at low tide and dramatic coastal scenery.', N'A small, unspoiled islet famous for its exposed coral reefs at low tide and dramatic coastal scenery.

- Visitor rating: 4.6/5.0 stars.
- Location: Phu Yen (Central Vietnam).
- Key highlights: sightseeing, photography, recreation.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Phu Yen Province/City, Vietnam', 0),
(38, 1, N'Dai Lanh Lighthouse', 'https://tse1.mm.bing.net/th?id=OIP.Q7kI4toZEEYCxS-pM3yRfgHaDX&pid=Api&P=0&h=220', N'The easternmost point on Vietnam''s mainland, famous for welcoming the country''s first sunrise.', N'The easternmost point on Vietnam''s mainland, famous for welcoming the country''s first sunrise.

- Visitor rating: 4.5/5.0 stars.
- Location: Phu Yen (Central Vietnam).
- Key highlights: sea, sightseeing, photography.', N'Open 24/7 (Free access)', N'Free admission', N'Phu Yen Province/City, Vietnam', 0),
(38, 2, N'Triem Duc Hot Springs', 'https://tripmap.vn/wp-content/uploads/2021/07/suoi-nuoc-khoang-triem-duc-1626245826513.jpg', N'A relaxing destination where visitors can soak in warm natural mineral waters.', N'A relaxing destination where visitors can soak in warm natural mineral waters.

- Visitor rating: 4.6/5.0 stars.
- Location: Phu Yen (Central Vietnam).
- Key highlights: stream, sightseeing, resort leisure, photography.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Phu Yen Province/City, Vietnam', 0),
(38, 2, N'Nhan Tower', 'https://tse3.mm.bing.net/th?id=OIP.j7Y3zi_M9U91OkWt3Da8zQHaJQ&pid=Api&P=0&h=220', N'Perched atop Nhan Mountain in Tuy Hoa City, this ancient Cham tower is a sacred architectural landmark.', N'Perched atop Nhan Mountain in Tuy Hoa City, this ancient Cham tower is a sacred architectural landmark.

- Visitor rating: 4.4/5.0 stars.
- Location: Phu Yen (Central Vietnam).
- Key highlights: tower, sightseeing, photography, historical relic.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Phu Yen Province/City, Vietnam', 0),
(39, 3, N'Phong Nha Cave', 'https://tse4.mm.bing.net/th?id=OIP.JdKfzuou2kznDok9wau7EQHaD8&pid=Api&P=0&h=220', N'Located in Phong Nha - Ke Bang National Park, a UNESCO World Natural Heritage site famous for its subterranean river.', N'Located in Phong Nha - Ke Bang National Park, a UNESCO World Natural Heritage site famous for its subterranean river.

- Visitor rating: 4.8/5.0 stars.
- Location: Quang Binh (Central Vietnam).
- Key highlights: cavern, sightseeing, expedition, photography.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Quang Binh Province/City, Vietnam', 1),
(39, 1, N'Da Nhay Beach', 'https://cdn3.ivivu.com/2023/04/bai-da-nhay-ivivu-1.jpg', N'A scenic coastal spot distinguished by uniquely sculpted rock formations along the shore.', N'A scenic coastal spot distinguished by uniquely sculpted rock formations along the shore.

- Visitor rating: 4.4/5.0 stars.
- Location: Quang Binh (Central Vietnam).
- Key highlights: sea, sightseeing, photography.', N'Open 24/7 (Free access)', N'Free admission', N'Quang Binh Province/City, Vietnam', 0),
(39, 2, N'Lieu Hanh Holy Mother Temple', 'https://tse2.mm.bing.net/th?id=OIP.lCVtkvtMPFPPCOoehvKPqgHaFj&pid=Api&P=0&h=220', N'A sacred temple dedicated to Princess Lieu Hanh, a revered figure in Vietnamese folk religion.', N'A sacred temple dedicated to Princess Lieu Hanh, a revered figure in Vietnamese folk religion.

- Visitor rating: 4.3/5.0 stars.
- Location: Quang Binh (Central Vietnam).
- Key highlights: temple, sightseeing, photography, history.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Quang Binh Province/City, Vietnam', 0),
(39, 2, N'Memorial House of General Vo Nguyen Giap', 'https://tse4.mm.bing.net/th?id=OIP.PCk93VVT5QVj78DW3MA54AHaE8&pid=Api&P=0&h=220', N'Preserving cherished memorabilia from the childhood of General Vo Nguyen Giap.', N'Preserving cherished memorabilia from the childhood of General Vo Nguyen Giap.

- Visitor rating: 4.5/5.0 stars.
- Location: Quang Binh (Central Vietnam).
- Key highlights: history, sightseeing, historical relic, culture.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Quang Binh Province/City, Vietnam', 0),
(39, 3, N'Chay River', 'https://tse1.mm.bing.net/th?id=OIP.5-sP9bg-nnIa5GiTqFgWXQHaEK&pid=Api&P=0&h=220', N'An adventure-lover''s paradise combining emerald river waters with dramatic limestone caves.', N'An adventure-lover''s paradise combining emerald river waters with dramatic limestone caves.

- Visitor rating: 4.4/5.0 stars.
- Location: Quang Binh (Central Vietnam).
- Key highlights: sightseeing, photography, discovery.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Quang Binh Province/City, Vietnam', 0),
(40, 2, N'Hoi An Ancient Town', 'http://surl.li/tocerf', N'A UNESCO-listed historic town with tile-roofed houses, iconic yellow walls, and lantern-lit alleys along the Hoai River.', N'A UNESCO-listed historic town with tile-roofed houses, iconic yellow walls, and lantern-lit alleys along the Hoai River.

- Visitor rating: 4.7/5.0 stars.
- Location: Quang Nam (Central Vietnam).
- Key highlights: historic, stone tiles, yellow walls, narrow alleys, Hoai River.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Quang Nam Province/City, Vietnam', 1),
(40, 1, N'An Bang Beach', 'http://surl.li/hdwlva', N'Boasting peaceful, unspoiled beauty with golden sands, blue sea, and a refreshing coastal breeze.', N'Boasting peaceful, unspoiled beauty with golden sands, blue sea, and a refreshing coastal breeze.

- Visitor rating: 4.0/5.0 stars.
- Location: Quang Nam (Central Vietnam).
- Key highlights: sea, golden sand, refreshing, peaceful, unspoiled.', N'Open 24/7 (Free access)', N'Free admission', N'Quang Nam Province/City, Vietnam', 0),
(40, 2, N'Chien Dan Towers', 'http://surl.li/sdynak', N'An ancient Cham temple complex with an exhibition hall displaying rare Champa stone sculptures.', N'An ancient Cham temple complex with an exhibition hall displaying rare Champa stone sculptures.

- Visitor rating: 3.5/5.0 stars.
- Location: Quang Nam (Central Vietnam).
- Key highlights: Champa culture, sculpture, rare species.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Quang Nam Province/City, Vietnam', 0),
(40, 3, N'Que Peak', 'http://surl.li/ympldh', N'Rising 1,400m high in the majestic Truong Son Range, offering heavenly mountain views, Azut Heaven Gate, and Co Tu culture.', N'Rising 1,400m high in the majestic Truong Son Range, offering heavenly mountain views, Azut Heaven Gate, and Co Tu culture.

- Visitor rating: 4.0/5.0 stars.
- Location: Quang Nam (Central Vietnam).
- Key highlights: mountain, nature, majestic, fairyland, peaceful, Truong Son Range, Azut Heaven Gate, Ra-ai Waterfall, Co Tu culture, romantic.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Quang Nam Province/City, Vietnam', 0),
(40, 2, N'My Son Sanctuary', 'http://surl.li/qntmjh', N'A hidden 2km-wide valley surrounded by hills, once the religious and royal ceremonial center of the Champa Kingdom.', N'A hidden 2km-wide valley surrounded by hills, once the religious and royal ceremonial center of the Champa Kingdom.

- Visitor rating: 4.5/5.0 stars.
- Location: Quang Nam (Central Vietnam).
- Key highlights: valley, 2km valley, hills & mountains, secluded, ceremonial, Champa culture, heritage.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Quang Nam Province/City, Vietnam', 0),
(41, 2, N'Thien An Mountain', 'http://surl.li/xvbmjs', N'A famous landmark offering majestic panoramic views and profound historical significance in Quang Ngai.', N'A famous landmark offering majestic panoramic views and profound historical significance in Quang Ngai.

- Visitor rating: 4.0/5.0 stars.
- Location: Quang Ngai (Central Vietnam).
- Key highlights: mountain, centuries-old, majestic, history, poetic, gentle.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Quang Ngai Province/City, Vietnam', 0),
(41, 2, N'My Khe Beach (Quang Ngai)', 'http://surl.li/exhizd', N'A captivating crescent beach lined with scenic beachfront hotels, ideal for a relaxing coastal holiday.', N'A captivating crescent beach lined with scenic beachfront hotels, ideal for a relaxing coastal holiday.

- Visitor rating: 4.5/5.0 stars.
- Location: Quang Ngai (Central Vietnam).
- Key highlights: sea, captivating, vacation, hotels, snow-white.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Quang Ngai Province/City, Vietnam', 0),
(41, 4, N'Sa Huynh Salt Fields', 'http://surl.li/coczhv', N'Central Vietnam''s vital salt pan region, where gleaming white salt mounds offer a unique cultural experience.', N'Central Vietnam''s vital salt pan region, where gleaming white salt mounds offer a unique cultural experience.

- Visitor rating: 4.0/5.0 stars.
- Location: Quang Ngai (Central Vietnam).
- Key highlights: salt fields, activities, Central Vietnam, experience.', N'Open 24/7 (Free access)', N'Free admission', N'Quang Ngai Province/City, Vietnam', 0),
(41, 3, N'White Waterfall (Thac Trang)', 'http://surl.li/vifezm', N'Surrounded by pristine forests, this waterfall plunges into a crystal-clear stream amidst lush greenery.', N'Surrounded by pristine forests, this waterfall plunges into a crystal-clear stream amidst lush greenery.

- Visitor rating: 4.0/5.0 stars.
- Location: Quang Ngai (Central Vietnam).
- Key highlights: mountain forest, unspoiled, waterfall, greenery, river.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Quang Ngai Province/City, Vietnam', 0),
(41, 2, N'Vi O Lac Pass', 'http://surl.li/izldds', N'Situated over 1,300m above sea level, offering winding mountain roads, misty air, and lush green slopes.', N'Situated over 1,300m above sea level, offering winding mountain roads, misty air, and lush green slopes.

- Visitor rating: 4.0/5.0 stars.
- Location: Quang Ngai (Central Vietnam).
- Key highlights: mountain pass, poetic, winding, meandering, scenic route, 1,300m elevation.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Quang Ngai Province/City, Vietnam', 0),
(42, 2, N'Ha Long Bay', 'http://surl.li/oadeki', N'A UNESCO World Natural Heritage site spanning 1,553 km2 with nearly 2,000 limestone islands and magnificent caves.', N'A UNESCO World Natural Heritage site spanning 1,553 km2 with nearly 2,000 limestone islands and magnificent caves.

- Visitor rating: 4.8/5.0 stars.
- Location: Quang Ninh (Northern Vietnam).
- Key highlights: UNESCO heritage, island, caves, rocky islets.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Quang Ninh Province/City, Vietnam', 1),
(42, 1, N'Bai Chay Beach', 'http://surl.li/saniob', N'A vibrant coastal destination offering swimming, jet skiing, parasailing, and modern beachfront resorts.', N'A vibrant coastal destination offering swimming, jet skiing, parasailing, and modern beachfront resorts.

- Visitor rating: 3.9/5.0 stars.
- Location: Quang Ninh (Northern Vietnam).
- Key highlights: beach, beach swimming, parasailing, inflatable water park.', N'Open 24/7 (Free access)', N'Free admission', N'Quang Ninh Province/City, Vietnam', 0),
(42, 5, N'Sun World Ha Long Park', 'http://surl.li/kdadyl', N'A premier entertainment complex for all ages, offering thrilling rides, cable cars, and water parks.', N'A premier entertainment complex for all ages, offering thrilling rides, cable cars, and water parks.

- Visitor rating: 4.4/5.0 stars.
- Location: Quang Ninh (Northern Vietnam).
- Key highlights: park, lively, entertainment.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Quang Ninh Province/City, Vietnam', 0),
(42, 3, N'Cua Van Floating Fishing Village', 'http://surl.li/mxcags', N'A tranquil floating village where visitors can row bamboo boats, fish with friendly locals, and learn about maritime culture.', N'A tranquil floating village where visitors can row bamboo boats, fish with friendly locals, and learn about maritime culture.

- Visitor rating: 4.6/5.0 stars.
- Location: Quang Ninh (Northern Vietnam).
- Key highlights: quiet, tranquil, local life, culture, fishermen, friendly, hospitable, boating, fishing, squid fishing.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Quang Ninh Province/City, Vietnam', 0),
(42, 2, N'Thien Cung Cave', 'http://surl.li/pzwmqk', N'A multi-chambered limestone cave illuminated to highlight intricate stalactites, stalagmites, and ancient archaeological traces.', N'A multi-chambered limestone cave illuminated to highlight intricate stalactites, stalagmites, and ancient archaeological traces.

- Visitor rating: 4.4/5.0 stars.
- Location: Quang Ninh (Northern Vietnam).
- Key highlights: stalactites, carvings, archaeological traces, archaeology, history.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Quang Ninh Province/City, Vietnam', 0),
(43, 2, N'Truong Son National Martyrs Cemetery', 'http://surl.li/mebyuu', N'A solemn national memorial honoring the courage and sacrifice of Vietnamese soldiers during the war.', N'A solemn national memorial honoring the courage and sacrifice of Vietnamese soldiers during the war.

- Visitor rating: 4.8/5.0 stars.
- Location: Quang Tri (Central Vietnam).
- Key highlights: commemorative, sacrifice, historical witness, wartime history, history, heroic, patriotism, independence, national destiny.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Quang Tri Province/City, Vietnam', 1),
(43, 2, N'Vinh Moc Tunnels', 'http://surl.li/ogxfcj', N'An intricate underground tunnel network dug during the war, complete with living quarters, a school, hospital, and command posts.', N'An intricate underground tunnel network dug during the war, complete with living quarters, a school, hospital, and command posts.

- Visitor rating: 4.6/5.0 stars.
- Location: Quang Tri (Central Vietnam).
- Key highlights: deep, underground, wartime resistance.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Quang Tri Province/City, Vietnam', 0),
(43, 1, N'Cua Tung Beach', 'http://surl.li/bxuyel', N'Known as the ''Queen of Beaches'', offering calm blue waters, soft white sand, and mesmerizing sunsets.', N'Known as the ''Queen of Beaches'', offering calm blue waters, soft white sand, and mesmerizing sunsets.

- Visitor rating: 4.3/5.0 stars.
- Location: Quang Tri (Central Vietnam).
- Key highlights: beach, blue sea, white sand, serene.', N'Open 24/7 (Free access)', N'Free admission', N'Quang Tri Province/City, Vietnam', 0),
(43, 3, N'Mien Vien Thao Flower Hill', 'http://surl.li/cidfnv', N'A vibrant year-round flower field featuring roses, daisies, canola blossoms, and buckwheat flowers in cool highland weather.', N'A vibrant year-round flower field featuring roses, daisies, canola blossoms, and buckwheat flowers in cool highland weather.

- Visitor rating: 4.3/5.0 stars.
- Location: Quang Tri (Central Vietnam).
- Key highlights: flower fields, flower gardens, refreshing.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Quang Tri Province/City, Vietnam', 0),
(43, 3, N'Cu Vo Peak', 'http://surl.li/yoyuch', N'A favorite spot for backpackers and young travelers to go cloud-hunting and watch the sunrise above a sea of clouds.', N'A favorite spot for backpackers and young travelers to go cloud-hunting and watch the sunrise above a sea of clouds.

- Visitor rating: 4.5/5.0 stars.
- Location: Quang Tri (Central Vietnam).
- Key highlights: hills, cloud hunting, backpacking, mountain, white clouds.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Quang Tri Province/City, Vietnam', 0),
(44, 4, N'Nga Nam Floating Market', 'http://surl.li/sgckjk', N'A bustling Mekong river market where wooden boats overflow with seasonal tropical fruits, produce, and local goods.', N'A bustling Mekong river market where wooden boats overflow with seasonal tropical fruits, produce, and local goods.

- Visitor rating: 4.0/5.0 stars.
- Location: Soc Trang (Southern Vietnam).
- Key highlights: food, local goods, wooden boats, sampans, seasonal.', N'Open 24/7 (Free access)', N'Free admission', N'Soc Trang Province/City, Vietnam', 0),
(44, 2, N'Bat Pagoda (Chua Doi)', 'http://surl.li/tkcaxe', N'A 16th-century Khmer Theravada Buddhist pagoda famous for thousands of giant fruit bats roosting in its sanctuary trees.', N'A 16th-century Khmer Theravada Buddhist pagoda famous for thousands of giant fruit bats roosting in its sanctuary trees.

- Visitor rating: 4.5/5.0 stars.
- Location: Soc Trang (Southern Vietnam).
- Key highlights: pagoda, Buddhism, fruit bats.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Soc Trang Province/City, Vietnam', 0),
(44, 3, N'Tan Long Stork Garden', 'http://surl.li/acmlvm', N'A pristine wetland sanctuary home to diverse flora and thousands of rare storks and herons.', N'A pristine wetland sanctuary home to diverse flora and thousands of rare storks and herons.

- Visitor rating: 4.2/5.0 stars.
- Location: Soc Trang (Southern Vietnam).
- Key highlights: unspoiled, storks, rare species.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Soc Trang Province/City, Vietnam', 0),
(44, 2, N'Ho Be Beach', 'http://surl.li/urzgei', N'A wide coastal lagoon and unspoiled white-sand beach offering tranquil scenery untouched by mass tourism.', N'A wide coastal lagoon and unspoiled white-sand beach offering tranquil scenery untouched by mass tourism.

- Visitor rating: 4.3/5.0 stars.
- Location: Soc Trang (Southern Vietnam).
- Key highlights: coastal formation, coastal lagoon, white sand, unspoiled, peaceful.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Soc Trang Province/City, Vietnam', 0),
(44, 2, N'Som Rong Pagoda', 'http://surl.li/btdhtl', N'A renowned Khmer pagoda featuring a massive 63-meter reclining Buddha statue, a gray stupa, and a community library.', N'A renowned Khmer pagoda featuring a massive 63-meter reclining Buddha statue, a gray stupa, and a community library.

- Visitor rating: 4.5/5.0 stars.
- Location: Soc Trang (Southern Vietnam).
- Key highlights: spiritual beliefs, religion, stupa, statues.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Soc Trang Province/City, Vietnam', 0);
GO
INSERT INTO TouristSpots (location_id, category_id, spot_name, thumbnail_url, short_summary, detailed_article, opening_hours, ticket_price_info, address_detail, is_featured) VALUES
(45, 2, N'Moc Chau Plateau', 'http://surl.li/dzxuss', N'Famous for seasonal plum, peach, and bauhinia blossoms, lush tea hills, and picturesque Northwest Vietnam road-trip routes.', N'Famous for seasonal plum, peach, and bauhinia blossoms, lush tea hills, and picturesque Northwest Vietnam road-trip routes.

- Visitor rating: 4.5/5.0 stars.
- Location: Son La (Northern Vietnam).
- Key highlights: peach blossoms, plum blossoms, scenic drive.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Son La Province/City, Vietnam', 0),
(45, 3, N'Ngu Dong Ban On (Five Caves of Ban On)', 'http://surl.li/pdnwji', N'A system of five unspoiled limestone caves discovered in 2006, adorned with giant stalactites of unique shapes.', N'A system of five unspoiled limestone caves discovered in 2006, adorned with giant stalactites of unique shapes.

- Visitor rating: 4.5/5.0 stars.
- Location: Son La (Northern Vietnam).
- Key highlights: cavern, unspoiled, mystical, stalactites.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Son La Province/City, Vietnam', 0),
(45, 3, N'Ban Ang Pine Forest', 'http://surl.li/piwwef', N'A 43-hectare pine forest surrounding a serene lake, ideal for overnight camping and breathing crisp highland air.', N'A 43-hectare pine forest surrounding a serene lake, ideal for overnight camping and breathing crisp highland air.

- Visitor rating: 4.3/5.0 stars.
- Location: Son La (Northern Vietnam).
- Key highlights: forest, pine forest, camping, Ban Ang.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Son La Province/City, Vietnam', 0),
(45, 3, N'Dai Yem Waterfall', 'http://surl.li/uvrsec', N'A 100-meter two-tiered waterfall cascading in dramatic white foam, especially spectacular from April to October.', N'A 100-meter two-tiered waterfall cascading in dramatic white foam, especially spectacular from April to October.

- Visitor rating: 4.6/5.0 stars.
- Location: Son La (Northern Vietnam).
- Key highlights: stream flow, waterfall.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Son La Province/City, Vietnam', 0),
(45, 3, N'Ta Xua Peak', 'http://surl.li/hpreeq', N'A premier cloud-hunting peak overlooking lush terraced rice fields, rustic stilt houses, and an endless sea of clouds.', N'A premier cloud-hunting peak overlooking lush terraced rice fields, rustic stilt houses, and an endless sea of clouds.

- Visitor rating: 4.8/5.0 stars.
- Location: Son La (Northern Vietnam).
- Key highlights: summit, terraced rice fields, sea of clouds.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Son La Province/City, Vietnam', 0),
(54, 3, N'Ba Den Mountain', 'http://surl.li/zaoqyj', N'Known as the ''Roof of Southern Vietnam'' at 986m high, featuring scenic cable car rides and sacred mountain pagodas.', N'Known as the ''Roof of Southern Vietnam'' at 986m high, featuring scenic cable car rides and sacred mountain pagodas.

- Visitor rating: 4.5/5.0 stars.
- Location: Tay Ninh (Southern Vietnam).
- Key highlights: rooftop peak, cable car, mountain.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Tay Ninh Province/City, Vietnam', 0),
(54, 2, N'Cao Dai Holy See (Tay Ninh)', 'http://surl.li/wqpvnz', N'The grand headquarters of Cao Dai religion, renowned for its vibrant, ornate architecture and intricate symbolic motifs.', N'The grand headquarters of Cao Dai religion, renowned for its vibrant, ornate architecture and intricate symbolic motifs.

- Visitor rating: 4.7/5.0 stars.
- Location: Tay Ninh (Southern Vietnam).
- Key highlights: Holy See, architecture, intricate carvings, motifs.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Tay Ninh Province/City, Vietnam', 0),
(54, 2, N'Dau Tieng Lake', 'http://surl.li/lftayu', N'A vast reservoir offering fairytale scenery with calm blue waters, gentle mountains, and rocky islets perfect for photography.', N'A vast reservoir offering fairytale scenery with calm blue waters, gentle mountains, and rocky islets perfect for photography.

- Visitor rating: 4.0/5.0 stars.
- Location: Tay Ninh (Southern Vietnam).
- Key highlights: nature, water reservoir, rocky outcrops, oasis.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Tay Ninh Province/City, Vietnam', 0),
(54, 2, N'Chop Mat Tower', 'http://surl.li/wnvrio', N'An ancient Oc Eo brick tower built without mortar, tapering upward into a distinctive flat-topped silhouette.', N'An ancient Oc Eo brick tower built without mortar, tapering upward into a distinctive flat-topped silhouette.

- Visitor rating: 4.0/5.0 stars.
- Location: Tay Ninh (Southern Vietnam).
- Key highlights: tower, tapering tower, nostalgic.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Tay Ninh Province/City, Vietnam', 0),
(54, 3, N'Lo Go - Xa Mat National Park', 'http://surl.li/mobftk', N'A biodiversity haven where visitors can spot rare Red Book species and explore forests by bike or river boat.', N'A biodiversity haven where visitors can spot rare Red Book species and explore forests by bike or river boat.

- Visitor rating: 4.0/5.0 stars.
- Location: Tay Ninh (Southern Vietnam).
- Key highlights: wildlife, flora, rare species, forest trekking.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Tay Ninh Province/City, Vietnam', 0),
(48, 2, N'Keo Pagoda', 'http://surl.li/ivqjww', N'One of Vietnam''s oldest and finest wooden pagodas dating back to the Le Dynasty, celebrated for its traditional architecture.', N'One of Vietnam''s oldest and finest wooden pagodas dating back to the Le Dynasty, celebrated for its traditional architecture.

- Visitor rating: 4.5/5.0 stars.
- Location: Thai Binh (Northern Vietnam).
- Key highlights: pagoda, ancient.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Thai Binh Province/City, Vietnam', 0),
(48, 2, N'Dong Chau Beach', 'http://surl.li/sbizem', N'An unspoiled 5km coastline dotted with iconic stilt clam-watching huts rising above the tidal flats.', N'An unspoiled 5km coastline dotted with iconic stilt clam-watching huts rising above the tidal flats.

- Visitor rating: 3.5/5.0 stars.
- Location: Thai Binh (Northern Vietnam).
- Key highlights: unspoiled, storks, rare species.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Thai Binh Province/City, Vietnam', 0),
(48, 2, N'Con Den Beach', 'http://surl.li/yjhohk', N'A pristine coastal islet blending white sand beaches and primeval mangrove forests, magical at sunrise and sunset.', N'A pristine coastal islet blending white sand beaches and primeval mangrove forests, magical at sunrise and sunset.

- Visitor rating: 4.0/5.0 stars.
- Location: Thai Binh (Northern Vietnam).
- Key highlights: sea, unspoiled, white sand, captivating.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Thai Binh Province/City, Vietnam', 0),
(48, 2, N'Bac Trach Church', 'http://surl.li/vgxrod', N'One of Vietnam''s largest churches, showcasing elaborate Romanesque ornamentation and grand twin bell towers.', N'One of Vietnam''s largest churches, showcasing elaborate Romanesque ornamentation and grand twin bell towers.

- Visitor rating: 4.5/5.0 stars.
- Location: Thai Binh (Northern Vietnam).
- Key highlights: church, largest, Romanesque.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Thai Binh Province/City, Vietnam', 0),
(48, 4, N'Hoi Mat-Weaving Village', 'http://surl.li/hglflh', N'A centuries-old craft village where visitors can observe the traditional process of harvesting sedge and weaving reed mats.', N'A centuries-old craft village where visitors can observe the traditional process of harvesting sedge and weaving reed mats.

- Visitor rating: 4.0/5.0 stars.
- Location: Thai Binh (Northern Vietnam).
- Key highlights: traditional, sedge mats.', N'Open 24/7 (Free access)', N'Free admission', N'Thai Binh Province/City, Vietnam', 0),
(49, 2, N'Nui Coc Lake', 'http://surl.li/uizspq', N'A scenic lake where visitors can take boat rides, explore Fairy Tale Cave, and visit Thac Vang Pagoda inside a giant Buddha statue.', N'A scenic lake where visitors can take boat rides, explore Fairy Tale Cave, and visit Thac Vang Pagoda inside a giant Buddha statue.

- Visitor rating: 4.5/5.0 stars.
- Location: Thai Nguyen (Northern Vietnam).
- Key highlights: bamboo basket boat, Guinness record, pagoda, sightseeing.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Thai Nguyen Province/City, Vietnam', 0),
(49, 2, N'Tan Cuong Tea Hills', 'http://surl.li/hdpzzj', N'Thai Nguyen''s premier tea-growing region, captivating visitors with rolling emerald green hills and fresh highland air.', N'Thai Nguyen''s premier tea-growing region, captivating visitors with rolling emerald green hills and fresh highland air.

- Visitor rating: 4.5/5.0 stars.
- Location: Thai Nguyen (Northern Vietnam).
- Key highlights: tea hills, lush green, cool climate, pleasant.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Thai Nguyen Province/City, Vietnam', 0),
(49, 2, N'Mai Mieu Lake', 'http://surl.li/jnxjfw', N'A serene, unspoiled lake framed by picturesque mountains, resembling a traditional ink-wash landscape painting.', N'A serene, unspoiled lake framed by picturesque mountains, resembling a traditional ink-wash landscape painting.

- Visitor rating: 3.5/5.0 stars.
- Location: Thai Nguyen (Northern Vietnam).
- Key highlights: folk paintings, mountain, impressive.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Thai Nguyen Province/City, Vietnam', 0),
(49, 2, N'Linh Son Cave', 'http://surl.li/xogioj', N'A spacious limestone cavern cool in summer and warm in winter, housing a bustling Buddhist shrine on full-moon days.', N'A spacious limestone cavern cool in summer and warm in winter, housing a bustling Buddhist shrine on full-moon days.

- Visitor rating: 4.0/5.0 stars.
- Location: Thai Nguyen (Northern Vietnam).
- Key highlights: cavern, karst peaks.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Thai Nguyen Province/City, Vietnam', 0),
(49, 2, N'Dat Dang Waterfall', 'http://surl.li/mxojry', N'A secluded forest waterfall with crystal-clear cool waters, offering a peaceful retreat far from city bustle.', N'A secluded forest waterfall with crystal-clear cool waters, offering a peaceful retreat far from city bustle.

- Visitor rating: 4.0/5.0 stars.
- Location: Thai Nguyen (Northern Vietnam).
- Key highlights: mountains & forests, peaceful, waterfall.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Thai Nguyen Province/City, Vietnam', 0),
(47, 2, N'Hieu Stream', 'http://surl.li/fpkeqm', N'Winding through lush forests and rice paddies, this poetic stream is famous for its calcium-rich waters that calcify submerged objects.', N'Winding through lush forests and rice paddies, this poetic stream is famous for its calcium-rich waters that calcify submerged objects.

- Visitor rating: 4.0/5.0 stars.
- Location: Thanh Hoa (Central Vietnam).
- Key highlights: babbling stream, poetic, captivating, rice paddies.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Thanh Hoa Province/City, Vietnam', 0),
(47, 2, N'Pu Luong Rice Terraces', 'http://surl.li/zkyyiq', N'Breathtaking terraced rice fields cascading down valley slopes, a beloved check-in and trekking destination in Thanh Hoa.', N'Breathtaking terraced rice fields cascading down valley slopes, a beloved check-in and trekking destination in Thanh Hoa.

- Visitor rating: 4.7/5.0 stars.
- Location: Thanh Hoa (Central Vietnam).
- Key highlights: terraced rice fields.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Thanh Hoa Province/City, Vietnam', 0),
(47, 2, N'Cam Thuy Sacred Fish Stream', 'http://surl.li/bvriuv', N'Home to thousands of densely swimming fish revered in Muong ethnic folklore, set at the foot of Truong Sinh Mountain.', N'Home to thousands of densely swimming fish revered in Muong ethnic folklore, set at the foot of Truong Sinh Mountain.

- Visitor rating: 4.5/5.0 stars.
- Location: Thanh Hoa (Central Vietnam).
- Key highlights: spiritual beliefs, Muong culture, stream.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Thanh Hoa Province/City, Vietnam', 0),
(47, 3, N'Ben En National Park', 'http://surl.li/jewolc', N'Dubbed the ''Green Lung of Thanh Hoa'', featuring vast lakes, ancient forests, limestone caves, and rare wildlife.', N'Dubbed the ''Green Lung of Thanh Hoa'', featuring vast lakes, ancient forests, limestone caves, and rare wildlife.

- Visitor rating: 4.0/5.0 stars.
- Location: Thanh Hoa (Central Vietnam).
- Key highlights: green lung, endless, caves, limestone mountains.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Thanh Hoa Province/City, Vietnam', 0),
(47, 2, N'Tu Thuc Cave', 'http://surl.li/wbpxdd', N'A legendary limestone cavern filled with shimmering stalactites and a serene underground pool.', N'A legendary limestone cavern filled with shimmering stalactites and a serene underground pool.

- Visitor rating: 4.0/5.0 stars.
- Location: Thanh Hoa (Central Vietnam).
- Key highlights: stalactites, freshwater lake, poetic.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Thanh Hoa Province/City, Vietnam', 0),
(50, 2, N'Hue Imperial Citadel', 'http://surl.li/hwchra', N'Located on the northern bank of the Perfume River, the former political and royal heart of the Nguyen Dynasty.', N'Located on the northern bank of the Perfume River, the former political and royal heart of the Nguyen Dynasty.

- Visitor rating: 4.9/5.0 stars.
- Location: Thua Thien Hue (Central Vietnam).
- Key highlights: architecture, artistry, administrative, political, royal.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Thua Thien Hue Province/City, Vietnam', 1),
(50, 2, N'Thien Mu Pagoda', 'http://surl.li/erxdid', N'Perched on Ha Khe Hill overlooking the Perfume River, featuring the iconic seven-story Phuoc Duyen Tower.', N'Perched on Ha Khe Hill overlooking the Perfume River, featuring the iconic seven-story Phuoc Duyen Tower.

- Visitor rating: 4.5/5.0 stars.
- Location: Thua Thien Hue (Central Vietnam).
- Key highlights: pagoda, historic, Linh Mu Pagoda, centuries-old, distinctive.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Thua Thien Hue Province/City, Vietnam', 0),
(50, 2, N'Tomb of Emperor Khai Dinh', 'http://surl.li/wavyrq', N'A masterpiece of Nguyen Dynasty royal tombs, blending Eastern and Western architecture with intricate porcelain and glass mosaics.', N'A masterpiece of Nguyen Dynasty royal tombs, blending Eastern and Western architecture with intricate porcelain and glass mosaics.

- Visitor rating: 4.5/5.0 stars.
- Location: Thua Thien Hue (Central Vietnam).
- Key highlights: Nguyen Dynasty, sculpting, porcelain mosaic, glass artistry.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Thua Thien Hue Province/City, Vietnam', 0),
(50, 2, N'Tomb of Emperor Minh Mang', 'http://surl.li/pkhszj', N'Also known as Hieu Lang, a majestic royal tomb complex harmoniously set amidst pine hills and lakes 12km from Hue.', N'Also known as Hieu Lang, a majestic royal tomb complex harmoniously set amidst pine hills and lakes 12km from Hue.

- Visitor rating: 5.0/5.0 stars.
- Location: Thua Thien Hue (Central Vietnam).
- Key highlights: Cam Khe Mountain, monumental craftsmanship.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Thua Thien Hue Province/City, Vietnam', 0),
(50, 2, N'Trang Tien Bridge', 'http://surl.li/cduiat', N'A historic iron bridge spanning the Perfume River, serving as an enduring romantic symbol of Hue.', N'A historic iron bridge spanning the Perfume River, serving as an enduring romantic symbol of Hue.

- Visitor rating: 4.5/5.0 stars.
- Location: Thua Thien Hue (Central Vietnam).
- Key highlights: iconic landmark, centuries-old.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Thua Thien Hue Province/City, Vietnam', 0),
(51, 1, N'Tan Thanh Beach', 'http://surl.li/rvmwpj', N'A distinctive 7km black-sand shoreline featuring a iconic blue pier and local clam-farming nets.', N'A distinctive 7km black-sand shoreline featuring a iconic blue pier and local clam-farming nets.

- Visitor rating: 3.5/5.0 stars.
- Location: Tien Giang (Southern Vietnam).
- Key highlights: beach, azure.', N'Open 24/7 (Free access)', N'Free admission', N'Tien Giang Province/City, Vietnam', 0),
(51, 3, N'My Thuan Bridge', 'http://surl.li/dtzopp', N'Inaugurated in 2000 as Vietnam''s first cable-stayed bridge, dazzling with colorful LED lights at night.', N'Inaugurated in 2000 as Vietnam''s first cable-stayed bridge, dazzling with colorful LED lights at night.

- Visitor rating: 4.5/5.0 stars.
- Location: Tien Giang (Southern Vietnam).
- Key highlights: bridge, night illumination, 3-year construction.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Tien Giang Province/City, Vietnam', 0),
(51, 2, N'Cai Be Church', 'http://surl.li/noizrb', N'A Romanesque landmark boasting the tallest bell tower in the Mekong Delta, overlooking the Cai Be River junction.', N'A Romanesque landmark boasting the tallest bell tower in the Mekong Delta, overlooking the Cai Be River junction.

- Visitor rating: 4.0/5.0 stars.
- Location: Tien Giang (Southern Vietnam).
- Key highlights: Romanesque architecture, religion, bell tower.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Tien Giang Province/City, Vietnam', 0),
(51, 2, N'Linh Thuu Pagoda', 'http://surl.li/cdhewg', N'One of Tien Giang''s oldest pagodas, tied to local legends of Emperor Gia Long seeking refuge here.', N'One of Tien Giang''s oldest pagodas, tied to local legends of Emperor Gia Long seeking refuge here.

- Visitor rating: 4.0/5.0 stars.
- Location: Tien Giang (Southern Vietnam).
- Key highlights: history, Emperor Gia Long, pagoda.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Tien Giang Province/City, Vietnam', 0),
(51, 2, N'My Tho Cathedral', 'http://surl.li/migylg', N'Over 100 years old, this historic cathedral showcases ornate details and classic Greek Revival architecture.', N'Over 100 years old, this historic cathedral showcases ornate details and classic Greek Revival architecture.

- Visitor rating: 4.5/5.0 stars.
- Location: Tien Giang (Southern Vietnam).
- Key highlights: over 100 years old, restored, exquisite, Greek Revival.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Tien Giang Province/City, Vietnam', 0),
(46, 4, N'Ben Thanh Market', 'http://surl.li/xyzzzd', N'Ho Chi Minh City''s iconic central market, bustling with textiles, handicrafts, souvenirs, and vibrant local street food.', N'Ho Chi Minh City''s iconic central market, bustling with textiles, handicrafts, souvenirs, and vibrant local street food.

- Visitor rating: 4.5/5.0 stars.
- Location: Ho Chi Minh City (Southern Vietnam).
- Key highlights: city center, trading, market.', N'Open 24/7 (Free access)', N'Free admission', N'Ho Chi Minh City Province/City, Vietnam', 0),
(46, 2, N'Independence Palace (Reunification Palace)', 'http://surl.li/okcots', N'A Special National Relic preserving 1970s architecture, ceremonial halls, and historical artifacts in downtown Saigon.', N'A Special National Relic preserving 1970s architecture, ceremonial halls, and historical artifacts in downtown Saigon.

- Visitor rating: 5.0/5.0 stars.
- Location: Ho Chi Minh City (Southern Vietnam).
- Key highlights: historical relic, exhibition.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Ho Chi Minh City Province/City, Vietnam', 0),
(46, 2, N'Notre-Dame Cathedral Basilica of Saigon', 'http://surl.li/elnblm', N'A striking European-style red-brick cathedral located in the heart of District 1.', N'A striking European-style red-brick cathedral located in the heart of District 1.

- Visitor rating: 4.8/5.0 stars.
- Location: Ho Chi Minh City (Southern Vietnam).
- Key highlights: District 1, unique.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Ho Chi Minh City Province/City, Vietnam', 0),
(46, 2, N'Museum of Vietnamese History', 'http://surl.li/tvoyhe', N'Founded in the early 20th century, showcasing artifacts from prehistoric times to the Nguyen Dynasty in Indochine architecture.', N'Founded in the early 20th century, showcasing artifacts from prehistoric times to the Nguyen Dynasty in Indochine architecture.

- Visitor rating: 4.5/5.0 stars.
- Location: Ho Chi Minh City (Southern Vietnam).
- Key highlights: history, conservation, antiques, East-West fusion.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Ho Chi Minh City Province/City, Vietnam', 0),
(46, 2, N'Cu Chi Tunnels', 'http://surl.li/ebxvcg', N'A legendary underground resistance network featuring living quarters, kitchens, infirmaries, and realistic wartime exhibits.', N'A legendary underground resistance network featuring living quarters, kitchens, infirmaries, and realistic wartime exhibits.

- Visitor rating: 4.5/5.0 stars.
- Location: Ho Chi Minh City (Southern Vietnam).
- Key highlights: historical relic, history, exhibits, impressive.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Ho Chi Minh City Province/City, Vietnam', 0),
(1, 3, N'Tra Su Cajuput Forest', 'https://s.net.vn/PSFP', N'Vietnam''s most famous flooded cajuput forest, offering tranquil sampan rides through emerald duckweed waterways.', N'Vietnam''s most famous flooded cajuput forest, offering tranquil sampan rides through emerald duckweed waterways.

- Visitor rating: 4.4/5.0 stars.
- Location: An Giang (Southern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'An Giang Province/City, Vietnam', 0),
(1, 3, N'Soai So Lake', 'https://s.net.vn/zMn6', N'The largest man-made freshwater lake in An Giang, nestled at the foot of Co To Mountain.', N'The largest man-made freshwater lake in An Giang, nestled at the foot of Co To Mountain.

- Visitor rating: 4.3/5.0 stars.
- Location: An Giang (Southern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'An Giang Province/City, Vietnam', 0),
(1, 2, N'Lau Pagoda (Phuoc Lam Tu)', 'https://s.net.vn/pPll', N'A distinctive multi-tiered pagoda with over 130 years of history and unique architectural styling.', N'A distinctive multi-tiered pagoda with over 130 years of history and unique architectural styling.

- Visitor rating: 4.7/5.0 stars.
- Location: An Giang (Southern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'An Giang Province/City, Vietnam', 0),
(1, 2, N'Ba Chua Xu Temple', 'https://s.net.vn/r9Yr', N'One of Southern Vietnam''s most famous spiritual pilgrimage sites, located at the foot of Sam Mountain.', N'One of Southern Vietnam''s most famous spiritual pilgrimage sites, located at the foot of Sam Mountain.

- Visitor rating: 4.3/5.0 stars.
- Location: An Giang (Southern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'An Giang Province/City, Vietnam', 0),
(1, 2, N'Truc Lam Zen Monastery (An Giang)', 'https://s.net.vn/0Cyg', N'A serene spiritual and sightseeing destination set amidst the scenic That Son mountains of the Mekong Delta.', N'A serene spiritual and sightseeing destination set amidst the scenic That Son mountains of the Mekong Delta.

- Visitor rating: 4.7/5.0 stars.
- Location: An Giang (Southern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'An Giang Province/City, Vietnam', 0),
(2, 2, N'Dinh Mountain (Vung Tau)', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQK5hQDfkci2z3IWc-qBxtVU6KPcIMwYRc7lQ&s', N'Known for its dramatic vertical cliffs, forest trails, and panoramic views over Vung Tau.', N'Known for its dramatic vertical cliffs, forest trails, and panoramic views over Vung Tau.

- Visitor rating: 4.5/5.0 stars.
- Location: Ba Ria - Vung Tau (Southern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Ba Ria - Vung Tau Province/City, Vietnam', 0),
(2, 2, N'Back Beach (Bai Sau)', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ7KnCQZ8kVAgofoujsywHu0xyF-NBMyfHidA&s', N'One of Vietnam''s longest and most popular sandy beaches, ideal for swimming and seaside leisure.', N'One of Vietnam''s longest and most popular sandy beaches, ideal for swimming and seaside leisure.

- Visitor rating: 4.3/5.0 stars.
- Location: Ba Ria - Vung Tau (Southern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Ba Ria - Vung Tau Province/City, Vietnam', 0),
(2, 2, N'Ho Tram Beach', 'https://vcdn1-dulich.vnecdn.net/2024/09/19/cau-Ho-Tram-5872-1726743933.jpg?w=460&h=0&q=100&dpr=2&fit=crop&s=ga2oqi-VuSpZfMneC_YG6Q', N'One of Southern Vietnam''s premier coastal getaways, lined with luxury resorts and tranquil beaches.', N'One of Southern Vietnam''s premier coastal getaways, lined with luxury resorts and tranquil beaches.

- Visitor rating: 4.3/5.0 stars.
- Location: Ba Ria - Vung Tau (Southern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Ba Ria - Vung Tau Province/City, Vietnam', 0),
(2, 2, N'Suoi O Beach', 'https://luhanhvietnam.com.vn/du-lich/vnt_upload/news/10_2022/suoi-o-an-giang.jpg', N'A rare natural wonder where a freshwater stream meets a saltwater beach separated by a white sandbar.', N'A rare natural wonder where a freshwater stream meets a saltwater beach separated by a white sandbar.

- Visitor rating: 3.5/5.0 stars.
- Location: Ba Ria - Vung Tau (Southern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Ba Ria - Vung Tau Province/City, Vietnam', 0),
(2, 2, N'Con Dao Islands', 'https://condao.com.vn/uploads/news/2023_03/toan-canh-thi-tran-con-dao_1.jpg', N'An archipelago famed for its pristine marine beauty as well as poignant wartime historical relics.', N'An archipelago famed for its pristine marine beauty as well as poignant wartime historical relics.

- Visitor rating: 4.6/5.0 stars.
- Location: Ba Ria - Vung Tau (Southern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Ba Ria - Vung Tau Province/City, Vietnam', 0);
GO
INSERT INTO TouristSpots (location_id, category_id, spot_name, thumbnail_url, short_summary, detailed_article, opening_hours, ticket_price_info, address_detail, is_featured) VALUES
(8, 2, N'Bo Da Ancient Pagoda', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRS1BhO9oORxURb02dkvJIwVfm1Fy4TQFzJdg&s', N'One of the oldest and most distinctive Buddhist pagodas in the Kinh Bac region.', N'One of the oldest and most distinctive Buddhist pagodas in the Kinh Bac region.

- Visitor rating: 4.5/5.0 stars.
- Location: Bac Giang (Northern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Bac Giang Province/City, Vietnam', 0),
(8, 2, N'Thum Thum Waterfall', 'https://nld.mediacdn.vn/S5KKUQrkCvT6Eb8lVn0QdkQXCW1U7p/Image/2012/11/thacThumthum_38879.jpg', N'An unspoiled, picturesque waterfall tucked away in the lush forests of Bac Giang.', N'An unspoiled, picturesque waterfall tucked away in the lush forests of Bac Giang.

- Visitor rating: 4.6/5.0 stars.
- Location: Bac Giang (Northern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Bac Giang Province/City, Vietnam', 0),
(8, 2, N'Cam Son Lake', 'https://ik.imagekit.io/tvlk/blog/2023/09/Ho-Cam-Son-2.png?tr=c-at_max?tr=c-at_max', N'One of Northern Vietnam''s largest freshwater lakes, surrounded by rolling hills and ethnic villages.', N'One of Northern Vietnam''s largest freshwater lakes, surrounded by rolling hills and ethnic villages.

- Visitor rating: 4.3/5.0 stars.
- Location: Bac Giang (Northern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Bac Giang Province/City, Vietnam', 0),
(8, 2, N'Trung Temple', 'https://static.vinwonders.com/production/den-trung-ba-vi-6.jpg', N'One of the three main temples dedicated to the Hung Kings, steeped in Vietnam''s founding legends.', N'One of the three main temples dedicated to the Hung Kings, steeped in Vietnam''s founding legends.

- Visitor rating: 4.2/5.0 stars.
- Location: Bac Giang (Northern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Bac Giang Province/City, Vietnam', 0),
(8, 2, N'Khuon Than Lake', 'https://media.mybacgiang.vn/resources/portal//Images/BGG/annn.bgg/%C4%90%E1%BB%8Ba%20%C4%91i%E1%BB%83m/H%E1%BB%93%20Khu%C3%B4n%20Th%E1%BA%A7n/136958118051a2267c8942b_636828172277177207.jpg', N'A poetic freshwater lake surrounded by pine hills and fruit orchards, ideal for eco-retreats.', N'A poetic freshwater lake surrounded by pine hills and fruit orchards, ideal for eco-retreats.

- Visitor rating: 4.8/5.0 stars.
- Location: Bac Giang (Northern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Bac Giang Province/City, Vietnam', 0),
(9, 3, N'Ba Be Lake', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQrQ6YAFJJdX2oBI1bRf6xLlQoBezJNbvWUyw&s', N'Vietnam''s largest natural freshwater lake, encircled by towering limestone mountains and primeval forests.', N'Vietnam''s largest natural freshwater lake, encircled by towering limestone mountains and primeval forests.

- Visitor rating: 4.7/5.0 stars.
- Location: Bac Kan (Northern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Bac Kan Province/City, Vietnam', 1),
(9, 2, N'Puong Cave', 'https://backan.gov.vn/SiteCollectionDocuments/Dong-Puong--3B7-34c8aefd0a9f.jpg', N'A dramatic river cave carved through Lung Nham Mountain, adorned with towering stalactites.', N'A dramatic river cave carved through Lung Nham Mountain, adorned with towering stalactites.

- Visitor rating: 4.9/5.0 stars.
- Location: Bac Kan (Northern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Bac Kan Province/City, Vietnam', 0),
(9, 3, N'Dau Dang Waterfall', 'https://ik.imagekit.io/tvlk/blog/2022/10/thac-dau-dang-1.jpg?tr=dpr-2,w-675', N'A majestic series of cascading rapids along the Nang River, ideal for eco-tourism and nature walks.', N'A majestic series of cascading rapids along the Nang River, ideal for eco-tourism and nature walks.

- Visitor rating: 4.3/5.0 stars.
- Location: Bac Kan (Northern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Bac Kan Province/City, Vietnam', 0),
(9, 2, N'Pac Ngoi Village', 'https://ik.imagekit.io/tvlk/blog/2023/11/ban-pac-ngoi-2.jpg?tr=dpr-2,w-675', N'A traditional Tay ethnic stilt-house village overlooking Ba Be Lake, rich in local hospitality and culture.', N'A traditional Tay ethnic stilt-house village overlooking Ba Be Lake, rich in local hospitality and culture.

- Visitor rating: 4.6/5.0 stars.
- Location: Bac Kan (Northern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Bac Kan Province/City, Vietnam', 0),
(9, 2, N'Nang Tien Cave', 'https://ik.imagekit.io/tvlk/blog/2023/11/dong-nang-tien-4.png?tr=dpr-2,w-675', N'A magnificent limestone cavern filled with fairy-tale stalactite formations and local folklore.', N'A magnificent limestone cavern filled with fairy-tale stalactite formations and local folklore.

- Visitor rating: 4.2/5.0 stars.
- Location: Bac Kan (Northern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Bac Kan Province/City, Vietnam', 0),
(7, 2, N'Quan De Pagoda', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR3TOKOlNtvhExvWc2nlN8dZ6yeyH9KKd1kPw&s', N'An ancient Chinese-style temple dedicated to General Guan Yu, reflecting rich cultural heritage in Bac Lieu.', N'An ancient Chinese-style temple dedicated to General Guan Yu, reflecting rich cultural heritage in Bac Lieu.

- Visitor rating: 4.4/5.0 stars.
- Location: Bac Lieu (Southern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Bac Lieu Province/City, Vietnam', 0),
(7, 2, N'Bac Lieu Beach', 'https://mia.vn/media/uploads/blog-du-lich/bien-bac-lieu-dep-1699487868.jpg', N'A long coastal stretch featuring wind turbines and peaceful seaside scenery in the Mekong Delta.', N'A long coastal stretch featuring wind turbines and peaceful seaside scenery in the Mekong Delta.

- Visitor rating: 3.3/5.0 stars.
- Location: Bac Lieu (Southern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Bac Lieu Province/City, Vietnam', 0),
(7, 3, N'Ancient Mango Tree (Bac Lieu)', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRdKmG6YklkV9Ez1d2Dl2jpE5oJ02SO6vT6gw&s', N'A centuries-old heritage mango tree revered as a local symbol of longevity and prosperity.', N'A centuries-old heritage mango tree revered as a local symbol of longevity and prosperity.

- Visitor rating: 4.4/5.0 stars.
- Location: Bac Lieu (Southern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Bac Lieu Province/City, Vietnam', 0),
(7, 2, N'House of the Prince of Bac Lieu', 'https://ik.imagekit.io/tvlk/blog/2023/03/nha-cong-tu-bac-lieu-1.jpg?tr=dpr-2,w-675', N'The opulent French-designed mansion of the legendary ''Prince of Bac Lieu'' from the early 20th century.', N'The opulent French-designed mansion of the legendary ''Prince of Bac Lieu'' from the early 20th century.

- Visitor rating: 4.3/5.0 stars.
- Location: Bac Lieu (Southern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Bac Lieu Province/City, Vietnam', 0),
(7, 2, N'Thai Duong Sundial', 'https://filedltpbl.baclieu.gov.vn//Upload/NewsImage/R637964323666900687.png', N'A unique historic astronomical sundial built in the early 20th century, symbolizing time and the cosmos.', N'A unique historic astronomical sundial built in the early 20th century, symbolizing time and the cosmos.

- Visitor rating: 4.8/5.0 stars.
- Location: Bac Lieu (Southern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Bac Lieu Province/City, Vietnam', 0),
(10, 2, N'Phat Tich Pagoda', 'https://owa.bestprice.vn/images/destinations/uploads/chua-phat-tich-600fc98393ec1.jpg', N'An ancient pagoda dating back to the Ly Dynasty, closely tied to the early history of Vietnamese Buddhism.', N'An ancient pagoda dating back to the Ly Dynasty, closely tied to the early history of Vietnamese Buddhism.

- Visitor rating: 4.3/5.0 stars.
- Location: Bac Ninh (Northern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Bac Ninh Province/City, Vietnam', 0),
(10, 2, N'But Thap Pagoda', 'https://bacninh.gov.vn/documents/135051/27556595/Butthap1.jpg/715b96c9-a9ab-43b6-ae18-8f7424283cf0?t=1599724975786', N'Renowned for its traditional wooden architecture and the masterpiece thousand-armed Avalokiteshvara statue.', N'Renowned for its traditional wooden architecture and the masterpiece thousand-armed Avalokiteshvara statue.

- Visitor rating: 4.6/5.0 stars.
- Location: Bac Ninh (Northern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Bac Ninh Province/City, Vietnam', 0),
(10, 4, N'Dong Ho Folk Painting Village', 'https://gaohouse.vn/wp-content/uploads/2024/07/lang-tranh-dong-ho.jpg', N'The birthplace of traditional Vietnamese woodblock folk prints depicting rural life and festive wishes.', N'The birthplace of traditional Vietnamese woodblock folk prints depicting rural life and festive wishes.

- Visitor rating: 4.9/5.0 stars.
- Location: Bac Ninh (Northern Vietnam).', N'Open 24/7 (Free access)', N'Free admission', N'Bac Ninh Province/City, Vietnam', 0),
(10, 2, N'Ba Chua Kho Temple', 'https://denbachuakho.com.vn/wp-content/uploads/2021/09/den-ba-chua-kho-tho-ai.jpg', N'A famous spiritual temple in Bac Ninh where visitors pray for prosperity and good fortune.', N'A famous spiritual temple in Bac Ninh where visitors pray for prosperity and good fortune.

- Visitor rating: 4.1/5.0 stars.
- Location: Bac Ninh (Northern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Bac Ninh Province/City, Vietnam', 0),
(10, 4, N'Ninh Hiep Market', 'https://davitrans.com/images/2020/10/27/cho-ninh-hiep-hn.jpg', N'One of Northern Vietnam''s largest wholesale markets specializing in fabrics, textiles, and garments.', N'One of Northern Vietnam''s largest wholesale markets specializing in fabrics, textiles, and garments.

- Visitor rating: 4.4/5.0 stars.
- Location: Bac Ninh (Northern Vietnam).', N'Open 24/7 (Free access)', N'Free admission', N'Bac Ninh Province/City, Vietnam', 0),
(11, 3, N'Con Phung Tourist Area', 'https://gaohouse.vn/wp-content/uploads/2023/07/khu_du_lich_con_phung_de3cc60e04844e7da58abea32a4ddecd_grande.jpg', N'A signature Mekong Delta islet in Ben Tre featuring coconut groves, river canals, and eco-tourism activities.', N'A signature Mekong Delta islet in Ben Tre featuring coconut groves, river canals, and eco-tourism activities.

- Visitor rating: 4.9/5.0 stars.
- Location: Ben Tre (Southern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Ben Tre Province/City, Vietnam', 1),
(11, 2, N'Tomb of Nguyen Dinh Chieu', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQRzKE0ChEgtsYxNyAIp89N1Cd1UxZjo_2-7w&s', N'A grand memorial complex honoring the revered patriotic poet and scholar Nguyen Dinh Chieu.', N'A grand memorial complex honoring the revered patriotic poet and scholar Nguyen Dinh Chieu.

- Visitor rating: 4.3/5.0 stars.
- Location: Ben Tre (Southern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Ben Tre Province/City, Vietnam', 0),
(11, 2, N'Tuyen Linh Pagoda', 'https://baocantho.com.vn/image/fckeditor/upload/2024/20240526/images/Anh%201%20(40).webp', N'A historic pagoda famed for its peaceful garden grounds and traditional Mekong architecture.', N'A historic pagoda famed for its peaceful garden grounds and traditional Mekong architecture.

- Visitor rating: 4.6/5.0 stars.
- Location: Ben Tre (Southern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Ben Tre Province/City, Vietnam', 0),
(11, 2, N'La Ma Church', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRYWPE1YGk-lQofS0oFZKX9ycbGzCixlhMD7w&s', N'An iconic historic parish church featuring classic Western Gothic architectural elements.', N'An iconic historic parish church featuring classic Western Gothic architectural elements.

- Visitor rating: 4.7/5.0 stars.
- Location: Ben Tre (Southern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Ben Tre Province/City, Vietnam', 0),
(11, 3, N'Ba Ngoi Orchard Eco-Tourism Area', 'https://mia.vn/media/uploads/blog-du-lich/khu-du-lich-vuon-ba-ngoi-voi-khong-gian-song-nuoc-huu-tinh-3-1667357530.jpg', N'A lush riverside eco-garden in Ben Tre offering tropical fruit tasting and recreational activities.', N'A lush riverside eco-garden in Ben Tre offering tropical fruit tasting and recreational activities.

- Visitor rating: 4.3/5.0 stars.
- Location: Ben Tre (Southern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Ben Tre Province/City, Vietnam', 0),
(6, 2, N'Quy Nhon Beach', 'https://quynhontourist.com/wp-content/uploads/2019/01/kinh-nghiem-du-lich-quy-nhon-1-ngay-quy-nhon-tourist.jpg', N'A scenic crescent city beach known for golden-white sand and calm turquoise waters.', N'A scenic crescent city beach known for golden-white sand and calm turquoise waters.

- Visitor rating: 4.1/5.0 stars.
- Location: Binh Dinh (Central Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Binh Dinh Province/City, Vietnam', 0),
(6, 1, N'Ky Co Beach', 'https://cdnphoto.dantri.com.vn/75MTzLTi_7Ys_reS6Va31bGWBk4=/zoom/1200_630/2018/7/1/anh-1-1530460120717428571836.jpg', N'A breathtaking cove near Quy Nhon boasting crystal-clear waters, dramatic cliffs, and colorful coral reefs.', N'A breathtaking cove near Quy Nhon boasting crystal-clear waters, dramatic cliffs, and colorful coral reefs.

- Visitor rating: 4.4/5.0 stars.
- Location: Binh Dinh (Central Vietnam).', N'Open 24/7 (Free access)', N'Free admission', N'Binh Dinh Province/City, Vietnam', 0),
(6, 2, N'Cu Lao Xanh Island', 'https://ik.imagekit.io/tvlk/blog/2022/09/cu-lao-xanh-1.jpg?tr=dpr-2,w-675', N'An unspoiled offshore island in Binh Dinh featuring turquoise bays and untouched coastal nature.', N'An unspoiled offshore island in Binh Dinh featuring turquoise bays and untouched coastal nature.

- Visitor rating: 4.3/5.0 stars.
- Location: Binh Dinh (Central Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Binh Dinh Province/City, Vietnam', 0),
(6, 2, N'Thi Nai Lagoon', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTUVFCT7Ph_xMd2qiDsSVKhK13rCp9sJ6YrNA&s', N'One of Central Vietnam''s largest saltwater lagoons, famous for its serene sunsets and mangrove ecosystem.', N'One of Central Vietnam''s largest saltwater lagoons, famous for its serene sunsets and mangrove ecosystem.

- Visitor rating: 4.4/5.0 stars.
- Location: Binh Dinh (Central Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Binh Dinh Province/City, Vietnam', 0),
(6, 2, N'Hon Kho Island', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTjXjzOeHXgs6ds_2TKhzmOJm-OJL7Ns6dAGw&s', N'A small rocky island near Quy Nhon renowned for clear snorkeling waters and a unique tidal sand path.', N'A small rocky island near Quy Nhon renowned for clear snorkeling waters and a unique tidal sand path.

- Visitor rating: 4.4/5.0 stars.
- Location: Binh Dinh (Central Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Binh Dinh Province/City, Vietnam', 0),
(3, 2, N'Tay Tang Pagoda', 'https://bizweb.dktcdn.net/100/405/413/articles/ngoi-chua-tay-tang-thu-dau-mot-binh-duong.jpg?v=1695654021547', N'A famous pagoda in Binh Duong featuring distinctive Tibetan-inspired architecture and a serene atmosphere.', N'A famous pagoda in Binh Duong featuring distinctive Tibetan-inspired architecture and a serene atmosphere.

- Visitor rating: 4.7/5.0 stars.
- Location: Binh Duong (Southern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Binh Duong Province/City, Vietnam', 1),
(3, 5, N'Dai Nam Wonderland (Lac Canh Dai Nam Van Hien)', 'https://trainghiem.vn/blog/wp-content/uploads/2022/02/1-khu-vui-choi-giai-tri-dai-nam.jpg', N'A massive tourism complex combining temples, a theme park, zoo, and artificial sea in Binh Duong.', N'A massive tourism complex combining temples, a theme park, zoo, and artificial sea in Binh Duong.

- Visitor rating: 4.5/5.0 stars.
- Location: Binh Duong (Southern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Binh Duong Province/City, Vietnam', 0),
(3, 3, N'Dau Tieng Lake (Binh Duong)', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSQmlxvXKkBmtWajxFSubOP0Oc-8CbygwNiaA&s', N'A vast scenic reservoir ideal for lakeside camping, fishing, and boating.', N'A vast scenic reservoir ideal for lakeside camping, fishing, and boating.

- Visitor rating: 4.4/5.0 stars.
- Location: Binh Duong (Southern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Binh Duong Province/City, Vietnam', 0),
(3, 2, N'Binh Duong New City Park', 'https://mia.vn/media/uploads/blog-du-lich/kham-pha-cong-vien-thanh-pho-moi-binh-duong-voi-nhung-trai-nghiem-sieu-thu-vi-1-1654574759.jpg', N'A sprawling modern green park ideal for outdoor sports, strolling, and family picnics.', N'A sprawling modern green park ideal for outdoor sports, strolling, and family picnics.

- Visitor rating: 4.6/5.0 stars.
- Location: Binh Duong (Southern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Binh Duong Province/City, Vietnam', 0),
(3, 2, N'Chau Thoi Pagoda', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRyIMViYEfkSXvBSYsuWWsypX6RMCzISdUN2Q&s', N'A historic hilltop pagoda offering panoramic views and a tranquil Buddhist sanctuary.', N'A historic hilltop pagoda offering panoramic views and a tranquil Buddhist sanctuary.

- Visitor rating: 4.6/5.0 stars.
- Location: Binh Duong (Southern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Binh Duong Province/City, Vietnam', 0),
(4, 3, N'Ba Ra Mountain', 'https://media.baobinhphuoc.com.vn/upload/news/3_2021/b5_12320005032021.jpg', N'The highest peak in Binh Phuoc, accessible via a scenic cable car ride to the summit.', N'The highest peak in Binh Phuoc, accessible via a scenic cable car ride to the summit.

- Visitor rating: 4.2/5.0 stars.
- Location: Binh Phuoc (Southern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Binh Phuoc Province/City, Vietnam', 0),
(4, 2, N'Bu Lach Grasslands', 'https://www.sgtiepthi.vn/wp-content/uploads/2023/06/trang-co-bu-lach-132113.jpg', N'A vast expanse of lush green meadows surrounded by primeval forests and serene lakes.', N'A vast expanse of lush green meadows surrounded by primeval forests and serene lakes.

- Visitor rating: 4.4/5.0 stars.
- Location: Binh Phuoc (Southern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Binh Phuoc Province/City, Vietnam', 0),
(4, 2, N'Ta Thiet Historical Relic', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcStyK1QxPdJT9j3sA8TKlv7bOSSKOkSNfsXXw&s', N'The former wartime headquarters of the Southern Liberation Army, preserving command bunkers and historical sites.', N'The former wartime headquarters of the Southern Liberation Army, preserving command bunkers and historical sites.

- Visitor rating: 4.3/5.0 stars.
- Location: Binh Phuoc (Southern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Binh Phuoc Province/City, Vietnam', 0),
(4, 3, N'Thac Mo Lake', 'https://mia.vn/media/uploads/blog-du-lich/ho-thuy-dien-thac-mo-diem-du-lich-tu-tuc-cho-nhung-kham-pha-tuyet-voi-1656424836.jpg', N'A large hydroelectric reservoir dotted with green islets and picturesque mountain backdrops.', N'A large hydroelectric reservoir dotted with green islets and picturesque mountain backdrops.

- Visitor rating: 4.3/5.0 stars.
- Location: Binh Phuoc (Southern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Binh Phuoc Province/City, Vietnam', 0),
(4, 4, N'Binh Phuoc Cashew Craft Villages', 'https://danviet.mediacdn.vn/zoom/600_315/296231569849192448/2022/4/20/vuon-dieu-2-16504549834621494202370-137-67-625-1000-crop-1650455485523479128526.jpg', N'Located in Vietnam''s cashew capital, offering tours of traditional cashew roasting and processing workshops.', N'Located in Vietnam''s cashew capital, offering tours of traditional cashew roasting and processing workshops.

- Visitor rating: 4.6/5.0 stars.
- Location: Binh Phuoc (Southern Vietnam).', N'Open 24/7 (Free access)', N'Free admission', N'Binh Phuoc Province/City, Vietnam', 0),
(5, 2, N'Po Sah Inu Cham Towers', NULL, N'An ancient group of Cham towers perched on Ba Nai Hill, preserving historic Champa artistry.', N'An ancient group of Cham towers perched on Ba Nai Hill, preserving historic Champa artistry.

- Visitor rating: 4.4/5.0 stars.
- Location: Binh Thuan (Central Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Binh Thuan Province/City, Vietnam', 0),
(5, 2, N'Ke Ga Lighthouse', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRxa7SzvqYuT8ZjhCcm7N3DyjfMyTL3BdJUuw&s', N'One of Vietnam''s oldest lighthouses, standing on a rocky islet just off the coast of Binh Thuan.', N'One of Vietnam''s oldest lighthouses, standing on a rocky islet just off the coast of Binh Thuan.

- Visitor rating: 4.3/5.0 stars.
- Location: Binh Thuan (Central Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Binh Thuan Province/City, Vietnam', 0),
(5, 3, N'Bau Trang (White Sand Dunes)', 'https://ik.imagekit.io/tvlk/blog/2023/02/khu-du-lich-bao-trang-2.jpg?tr=dpr-2,w-675', N'Vast freshwater lakes nestled amidst towering white sand dunes, dubbed Vietnam''s ''Mini Sahara''.', N'Vast freshwater lakes nestled amidst towering white sand dunes, dubbed Vietnam''s ''Mini Sahara''.

- Visitor rating: 4.7/5.0 stars.
- Location: Binh Thuan (Central Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Binh Thuan Province/City, Vietnam', 0),
(5, 1, N'Mui Ne Fishing Village', 'https://mia.vn/media/uploads/blog-du-lich/ghe-tham-lang-chai-mui-ne-binh-yen-va-day-tho-mong-1657634723.jpg', N'A vibrant traditional fishing harbor where hundreds of colorful coracles and boats anchor at dawn.', N'A vibrant traditional fishing harbor where hundreds of colorful coracles and boats anchor at dawn.

- Visitor rating: 4.9/5.0 stars.
- Location: Binh Thuan (Central Vietnam).', N'Open 24/7 (Free access)', N'Free admission', N'Binh Thuan Province/City, Vietnam', 0),
(5, 1, N'Hon Rom', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSGLlkBsaPyFKARJzCxv_mll17BY3bsJcyS4w&s', N'A scenic coastal hill and beach renowned for clear blue waters, long sandy shores, and peaceful vibes.', N'A scenic coastal hill and beach renowned for clear blue waters, long sandy shores, and peaceful vibes.

- Visitor rating: 4.5/5.0 stars.
- Location: Binh Thuan (Central Vietnam).', N'Open 24/7 (Free access)', N'Free admission', N'Binh Thuan Province/City, Vietnam', 0),
(13, 3, N'Ca Mau Cape (Mui Ca Mau)', 'https://diemdenantoan.sgtiepthi.vn/wp-content/uploads/2023/08/muicamau-9.jpg', N'The southernmost point of Vietnam, home to the National Coordinate Marker and lush mangrove forests.', N'The southernmost point of Vietnam, home to the National Coordinate Marker and lush mangrove forests.

- Visitor rating: 4.1/5.0 stars.
- Location: Ca Mau (Southern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Ca Mau Province/City, Vietnam', 0),
(13, 3, N'U Minh Ha National Park', 'https://hanoitourist.com.vn/uploaded/images/2020/02/kin-nghiem-du-lich-u-minh-ha-3.jpg', N'A unique peat-swamp cajuput forest teeming with diverse wildlife and rare plant species.', N'A unique peat-swamp cajuput forest teeming with diverse wildlife and rare plant species.

- Visitor rating: 4.9/5.0 stars.
- Location: Ca Mau (Southern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Ca Mau Province/City, Vietnam', 0),
(13, 1, N'Hon Da Bac Island', 'https://luhanhvietnam.com.vn/du-lich/vnt_upload/news/07_2020/noi-day-duoc-menh-danh-la-bien-ho-giua-dong-bang.jpg', N'A picturesque cluster of granite islets connected by bridges, rich in coastal biodiversity.', N'A picturesque cluster of granite islets connected by bridges, rich in coastal biodiversity.

- Visitor rating: 4.3/5.0 stars.
- Location: Ca Mau (Southern Vietnam).', N'Open 24/7 (Free access)', N'Free admission', N'Ca Mau Province/City, Vietnam', 0),
(13, 1, N'Thi Tuong Lagoon', 'https://dulichtravinh.com.vn/wp-content/uploads/2021/01/605a0a3db40c76522f1d.jpg', N'Known as the ''Sea Lake in the Delta'', it is the largest natural lagoon in the Mekong Delta.', N'Known as the ''Sea Lake in the Delta'', it is the largest natural lagoon in the Mekong Delta.

- Visitor rating: 4.7/5.0 stars.
- Location: Ca Mau (Southern Vietnam).', N'Open 24/7 (Free access)', N'Free admission', N'Ca Mau Province/City, Vietnam', 0),
(13, 2, N'President Ho Chi Minh Memorial Temple (Ca Mau)', 'https://bizweb.dktcdn.net/100/366/377/files/hinh-anh-cho-noi-cai-rang.jpg?v=1681008363485', N'A revered spiritual and cultural site where local residents pay tribute to President Ho Chi Minh.', N'A revered spiritual and cultural site where local residents pay tribute to President Ho Chi Minh.

- Visitor rating: 4.8/5.0 stars.
- Location: Ca Mau (Southern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Ca Mau Province/City, Vietnam', 0);
GO
INSERT INTO TouristSpots (location_id, category_id, spot_name, thumbnail_url, short_summary, detailed_article, opening_hours, ticket_price_info, address_detail, is_featured) VALUES
(14, 4, N'Cai Rang Floating Market', 'https://vemekong.com/wp-content/uploads/2021/04/can-tho-bridge-vietnam-7a-1024x576.jpg', N'The largest and most famous wholesale floating market in the Mekong Delta, bustling with river trade at dawn.', N'The largest and most famous wholesale floating market in the Mekong Delta, bustling with river trade at dawn.

- Visitor rating: 4.2/5.0 stars.
- Location: Can Tho (Southern Vietnam).', N'Open 24/7 (Free access)', N'Free admission', N'Can Tho Province/City, Vietnam', 0),
(14, 3, N'Can Tho Bridge', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSxyvBpY5_eaRCVeve7UNtEdal3b-tXmfIj6g&s', N'A monumental cable-stayed bridge spanning the Hau River, serving as an iconic symbol of the Mekong Delta.', N'A monumental cable-stayed bridge spanning the Hau River, serving as an iconic symbol of the Mekong Delta.

- Visitor rating: 4.3/5.0 stars.
- Location: Can Tho (Southern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Can Tho Province/City, Vietnam', 0),
(14, 3, N'Ong De Eco-Tourism Village', 'https://thamhiemmekong.com/wp-content/uploads/2019/05/Ch%C3%B9a_%C3%94ng_C%E1%BA%A7n_Th%C6%A1.jpg', N'A lively Mekong garden retreat offering folk games, canal rowing, and traditional Southern cuisine.', N'A lively Mekong garden retreat offering folk games, canal rowing, and traditional Southern cuisine.

- Visitor rating: 3.9/5.0 stars.
- Location: Can Tho (Southern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Can Tho Province/City, Vietnam', 0),
(14, 2, N'Ong Pagoda (Can Tho)', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS-X0nitGgMoDdl872gvoX7O36J24UYtatnQw&s', N'An ornate 19th-century Cantonese temple dedicated to Guan Yu, renowned for its spiral incense coils.', N'An ornate 19th-century Cantonese temple dedicated to Guan Yu, renowned for its spiral incense coils.

- Visitor rating: 4.6/5.0 stars.
- Location: Can Tho (Southern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Can Tho Province/City, Vietnam', 0),
(14, 3, N'Con Son Islet', 'https://dulichviet.com.vn/images/bandidau/review-tron-bo-kinh-nghiem-du-lich-con-son-can-tho-cuc-chi-tiet.jpg', N'A community-based eco-tourism islet famous for floating fish farms, traditional cake-making, and fruit orchards.', N'A community-based eco-tourism islet famous for floating fish farms, traditional cake-making, and fruit orchards.

- Visitor rating: 4.3/5.0 stars.
- Location: Can Tho (Southern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Can Tho Province/City, Vietnam', 0),
(12, 2, N'Ban Gioc Waterfall', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR8q5L6WXqDFFhtORzBnJg_oAuNoZL_HOk12A&s', N'One of Southeast Asia''s largest and most majestic border waterfalls, cascading down limestone tiers into jade waters.', N'One of Southeast Asia''s largest and most majestic border waterfalls, cascading down limestone tiers into jade waters.

- Visitor rating: 4.6/5.0 stars.
- Location: Cao Bang (Northern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Cao Bang Province/City, Vietnam', 0),
(12, 3, N'Nguom Ngao Cave', 'https://www.kynghidongduong.vn/userfiles/images/tour-trong-nuoc/ba-be-ban-gioc/dong-nguom-ngao-du-lich-thac-ban-gioc-kynghidongduong-003.jpg', N'A 2.1km limestone cavern near Ban Gioc Waterfall, famed for its fantastical stalactite formations.', N'A 2.1km limestone cavern near Ban Gioc Waterfall, famed for its fantastical stalactite formations.

- Visitor rating: 4.6/5.0 stars.
- Location: Cao Bang (Northern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Cao Bang Province/City, Vietnam', 0),
(12, 2, N'Angel Eye Mountain (Nui Mat Than)', 'https://cdn.tuoitre.vn/zoom/700_700/2020/2/7/thu4-read-only-15810754865291338931220-crop-1581075584794374189472.jpg', N'A unique mountain pierced by a massive circular hole near the summit, surrounded by lush valleys.', N'A unique mountain pierced by a massive circular hole near the summit, surrounded by lush valleys.

- Visitor rating: 4.7/5.0 stars.
- Location: Cao Bang (Northern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Cao Bang Province/City, Vietnam', 0),
(12, 2, N'Tran Hung Dao Forest Historical Site', 'https://images.vietnamtourism.gov.vn/vn//images/2019/Thang10/Rung-THD5.jpg', N'The historic forest where the Vietnam Propaganda Liberation Army was founded in 1944.', N'The historic forest where the Vietnam Propaganda Liberation Army was founded in 1944.

- Visitor rating: 4.4/5.0 stars.
- Location: Cao Bang (Northern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Cao Bang Province/City, Vietnam', 0),
(12, 4, N'Phuc Sen Forging Village', 'https://luhanhvietnam.com.vn/du-lich/vnt_upload/news/03_2023/lang-ren-phuc-sen-8.jpg', N'A centuries-old Nung ethnic blacksmith village famous for hand-forged knives and agricultural tools.', N'A centuries-old Nung ethnic blacksmith village famous for hand-forged knives and agricultural tools.

- Visitor rating: 4.2/5.0 stars.
- Location: Cao Bang (Northern Vietnam).', N'Open 24/7 (Free access)', N'Free admission', N'Cao Bang Province/City, Vietnam', 0),
(59, 1, N'Ba Na Hills', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTM6kdP5kHtS7vvCKTyaUeiWlHxo7LRW9HAeg&s', N'A mountaintop resort complex renowned for the iconic Golden Bridge, French Village, and Fantasy Park.', N'A mountaintop resort complex renowned for the iconic Golden Bridge, French Village, and Fantasy Park.

- Visitor rating: 4.6/5.0 stars.
- Location: Da Nang (Central Vietnam).', N'Open 24/7 (Free access)', N'Free admission', N'Da Nang Province/City, Vietnam', 0),
(59, 3, N'Dragon Bridge', 'https://furamavietnam.com/wp-content/uploads/2024/11/Furama-Resort-Danang-Sightseeing-Dragon-Brigde-2-1024x576.jpg', N'Da Nang''s modern symbol spanning the Han River, breathing fire and water on weekend nights.', N'Da Nang''s modern symbol spanning the Han River, breathing fire and water on weekend nights.

- Visitor rating: 4.3/5.0 stars.
- Location: Da Nang (Central Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Da Nang Province/City, Vietnam', 0),
(59, 2, N'Marble Mountains (Ngu Hanh Son)', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQdTi2qoTGuFODJZyhn7dgJ6Oh5zpv8qNKciQ&s', N'A cluster of five marble and limestone hills housing sacred pagodas, grottoes, and panoramic viewpoints.', N'A cluster of five marble and limestone hills housing sacred pagodas, grottoes, and panoramic viewpoints.

- Visitor rating: 4.7/5.0 stars.
- Location: Da Nang (Central Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Da Nang Province/City, Vietnam', 0),
(59, 2, N'My Khe Beach (Da Nang)', 'https://ik.imagekit.io/tvlk/blog/2023/09/bien-my-khe-16.jpg?tr=dpr-2,w-675', N'Celebrated among the world''s most attractive beaches for its powdery white sand, gentle waves, and water sports.', N'Celebrated among the world''s most attractive beaches for its powdery white sand, gentle waves, and water sports.

- Visitor rating: 4.8/5.0 stars.
- Location: Da Nang (Central Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Da Nang Province/City, Vietnam', 0),
(59, 3, N'Love Bridge Da Nang', 'https://flane.vn/wp-content/uploads/2024/03/kham-pha-cau-tinh-yeu-da-nang.jpg', N'A romantic riverside pier along the Han River adorned with heart-shaped lanterns and love padlocks.', N'A romantic riverside pier along the Han River adorned with heart-shaped lanterns and love padlocks.

- Visitor rating: 4.2/5.0 stars.
- Location: Da Nang (Central Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Da Nang Province/City, Vietnam', 0),
(52, 2, N'Ba Om Pond', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRDwAYvrczPEgIMA3BxZk7FuuDVdr_85Y0Sbg&s', N'A tranquil square-shaped pond surrounded by centuries-old trees with gnarled roots, tied to Khmer legends.', N'A tranquil square-shaped pond surrounded by centuries-old trees with gnarled roots, tied to Khmer legends.

- Visitor rating: 4.1/5.0 stars.
- Location: Tra Vinh (Southern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Tra Vinh Province/City, Vietnam', 0),
(52, 2, N'Hang Pagoda (Chua Hang)', 'https://dulichnuisam.vn/wp-content/uploads/2023/01/CHUAHANG1-scaled.jpg', N'A Khmer pagoda famous for its gate-like architecture and intricate wood carvings crafted by local artisans.', N'A Khmer pagoda famous for its gate-like architecture and intricate wood carvings crafted by local artisans.

- Visitor rating: 4.9/5.0 stars.
- Location: Tra Vinh (Southern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Tra Vinh Province/City, Vietnam', 0),
(52, 2, N'Ba Dong Beach', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSIGIWhgylUovF3TjKNq5WlTWXLBj_ZyCNKlQ&s', N'A rare sandy beach in the Mekong Delta offering gentle waves, casuarina groves, and fresh seafood.', N'A rare sandy beach in the Mekong Delta offering gentle waves, casuarina groves, and fresh seafood.

- Visitor rating: 4.3/5.0 stars.
- Location: Tra Vinh (Southern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Tra Vinh Province/City, Vietnam', 0),
(52, 2, N'Khmer Ethnic Culture Museum', 'https://dulichthuduc.com.vn/vnt_upload/news/MIEN-TAY/tra-vinh/bao_tang_van_hoa_dan_toc_khmer_tra_vinh_du_lich_thu_duc_1.jpg', N'Showcasing artifacts, costumes, and musical instruments reflecting the rich heritage of Southern Khmer people.', N'Showcasing artifacts, costumes, and musical instruments reflecting the rich heritage of Southern Khmer people.

- Visitor rating: 4.1/5.0 stars.
- Location: Tra Vinh (Southern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Tra Vinh Province/City, Vietnam', 0),
(52, 2, N'Vam Ray Pagoda', 'https://dulichtravinh.com.vn/wp-content/uploads/2021/08/3-Chua-Vam-Ray-XTDLTV-scaled.jpg', N'Vietnam''s largest Khmer Theravada pagoda, dazzling with golden spires and a giant reclining Buddha statue.', N'Vietnam''s largest Khmer Theravada pagoda, dazzling with golden spires and a giant reclining Buddha statue.

- Visitor rating: 4.2/5.0 stars.
- Location: Tra Vinh (Southern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Tra Vinh Province/City, Vietnam', 0),
(53, 2, N'Ban Ba Waterfall', 'https://mia.vn/media/uploads/blog-du-lich/thac-ban-ba-04-1699834746.jpeg', N'A three-tiered waterfall cascading 40 meters amidst pristine forests in Chiem Hoa District.', N'A three-tiered waterfall cascading 40 meters amidst pristine forests in Chiem Hoa District.

- Visitor rating: 4.3/5.0 stars.
- Location: Tuyen Quang (Northern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Tuyen Quang Province/City, Vietnam', 0),
(53, 2, N'Tuyen Quang Hydropower Lake (Na Hang)', 'https://seho.vn/tintuc/wp-content/uploads/2022/04/thuy-dien-tuyen-quang1.jpg', N'Dubbed ''Ha Long Bay amidst the Mountains'', featuring emerald waters, limestone peaks, and primeval forests.', N'Dubbed ''Ha Long Bay amidst the Mountains'', featuring emerald waters, limestone peaks, and primeval forests.

- Visitor rating: 4.6/5.0 stars.
- Location: Tuyen Quang (Northern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Tuyen Quang Province/City, Vietnam', 0),
(53, 2, N'Ha, Thuong & Y La Temples', 'https://images.vietnamtourism.gov.vn/vn/images/2017/LHDenHa.jpg', N'Three sacred temples in Tuyen Quang City dedicated to the Vietnamese Mother Goddess worship tradition.', N'Three sacred temples in Tuyen Quang City dedicated to the Vietnamese Mother Goddess worship tradition.

- Visitor rating: 4.3/5.0 stars.
- Location: Tuyen Quang (Northern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Tuyen Quang Province/City, Vietnam', 0),
(53, 1, N'My Lam Mineral Hot Springs', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTwyfLa6v5N6x6Aok7aGaEoES0PzF30BSiv4g&s', N'Renowned for its natural therapeutic hot mineral waters set in a lush valley resort.', N'Renowned for its natural therapeutic hot mineral waters set in a lush valley resort.

- Visitor rating: 4.7/5.0 stars.
- Location: Tuyen Quang (Northern Vietnam).', N'Open 24/7 (Free access)', N'Free admission', N'Tuyen Quang Province/City, Vietnam', 0),
(53, 2, N'Khuoi Nhi Waterfall', 'https://top7vietnam.sgtiepthi.vn/wp-content/uploads/2022/08/288795147_3268773303400481_5232539090563656620_n.jpg', N'One of Na Hang''s finest waterfalls, plunging in white cascades surrounded by untouched jungle.', N'One of Na Hang''s finest waterfalls, plunging in white cascades surrounded by untouched jungle.

- Visitor rating: 4.8/5.0 stars.
- Location: Tuyen Quang (Northern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Tuyen Quang Province/City, Vietnam', 0),
(55, 4, N'An Binh Islet', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSo8bVAfvIhdi7Rohc1LwF3awMwhDQ6U-yUKw&s', N'A quintessential Mekong Delta orchard island famous for rambutan, durian, mangosteen, and sampan canal tours.', N'A quintessential Mekong Delta orchard island famous for rambutan, durian, mangosteen, and sampan canal tours.

- Visitor rating: 4.7/5.0 stars.
- Location: Vinh Long (Southern Vietnam).', N'Open 24/7 (Free access)', N'Free admission', N'Vinh Long Province/City, Vietnam', 1),
(55, 2, N'Tien Chau Pagoda', 'https://dulichvn.org.vn/nhaptin/uploads/images/ditichchuatienchau.jpg', N'An ancient riverside pagoda on An Binh Islet offering peaceful architecture and serene river views.', N'An ancient riverside pagoda on An Binh Islet offering peaceful architecture and serene river views.

- Visitor rating: 4.3/5.0 stars.
- Location: Vinh Long (Southern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Vinh Long Province/City, Vietnam', 0),
(55, 3, N'My Thuan Bridge (Vinh Long)', 'https://upload.wikimedia.org/wikipedia/commons/thumb/2/2d/C%E1%BA%A7u_M%E1%BB%B9_Thu%E1%BA%ADn_1_v%C3%A0_2.jpg/800px-C%E1%BA%A7u_M%E1%BB%B9_Thu%E1%BA%ADn_1_v%C3%A0_2.jpg', N'An iconic cable-stayed bridge linking Vinh Long and Tien Giang, illuminated brilliantly at night.', N'An iconic cable-stayed bridge linking Vinh Long and Tien Giang, illuminated brilliantly at night.

- Visitor rating: 4.3/5.0 stars.
- Location: Vinh Long (Southern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Vinh Long Province/City, Vietnam', 0),
(55, 1, N'Vinh Sang Eco-Tourism Area', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSAMYRHq7hfcxBWVme9fvXMBmb-FnXbEt40Cw&s', N'A fun riverside park on An Binh Islet offering folk games, ostrich riding, and fruit garden tours.', N'A fun riverside park on An Binh Islet offering folk games, ostrich riding, and fruit garden tours.

- Visitor rating: 3.9/5.0 stars.
- Location: Vinh Long (Southern Vietnam).', N'Open 24/7 (Free access)', N'Free admission', N'Vinh Long Province/City, Vietnam', 0),
(55, 2, N'Van Thanh Temple of Literature', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ6ZLRmHxKAL8nQ6GEnc1avbYj_bDxiFvBKPg&s', N'A 19th-century Confucian temple honoring scholars and education amidst tranquil ancient trees.', N'A 19th-century Confucian temple honoring scholars and education amidst tranquil ancient trees.

- Visitor rating: 4.3/5.0 stars.
- Location: Vinh Long (Southern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Vinh Long Province/City, Vietnam', 0),
(56, 4, N'Tam Dao Hill Station', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRprv_3BsUfM_Bu9DQrCo3VUSDatb5a73--PQ&s', N'A misty mountain retreat cool year-round, featuring the Stone Church, TV Tower, and lively night market.', N'A misty mountain retreat cool year-round, featuring the Stone Church, TV Tower, and lively night market.

- Visitor rating: 4.4/5.0 stars.
- Location: Vinh Phuc (Northern Vietnam).', N'Open 24/7 (Free access)', N'Free admission', N'Vinh Phuc Province/City, Vietnam', 0),
(56, 2, N'Dai Lai Lake', 'https://wyndham-thanhthuy.com/wp-content/uploads/2024/09/ho-dai-lai-10.jpg', N'A vast scenic lake surrounded by pine-covered hills, ideal for boating, camping, and luxury lakeside stays.', N'A vast scenic lake surrounded by pine-covered hills, ideal for boating, camping, and luxury lakeside stays.

- Visitor rating: 4.3/5.0 stars.
- Location: Vinh Phuc (Northern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Vinh Phuc Province/City, Vietnam', 0),
(56, 4, N'Huong Canh Pottery Village', 'https://i.ytimg.com/vi/3XC7fPzfKa8/maxresdefault.jpg', N'A traditional craft village celebrated for its durable, unglazed brown stoneware pottery.', N'A traditional craft village celebrated for its durable, unglazed brown stoneware pottery.

- Visitor rating: 4.1/5.0 stars.
- Location: Vinh Phuc (Northern Vietnam).', N'Open 24/7 (Free access)', N'Free admission', N'Vinh Phuc Province/City, Vietnam', 0),
(56, 2, N'FLC Vinh Thinh Resort', 'https://motogo.vn/wp-content/uploads/2020/04/flc-vinh-phuc-9-min.jpg', N'An upscale resort complex offering European-inspired luxury, spa facilities, swimming pools, and family leisure.', N'An upscale resort complex offering European-inspired luxury, spa facilities, swimming pools, and family leisure.

- Visitor rating: 4.1/5.0 stars.
- Location: Vinh Phuc (Northern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Vinh Phuc Province/City, Vietnam', 0),
(56, 2, N'Dam Vac Eco-Tourism Area', 'https://postumtravel.vn/wp-content/uploads/2022/06/khu-du-lich-dam-vac-2.jpg', N'One of Vinh Phuc''s largest natural lagoons, offering rich birdlife, boating, and lakeside resorts.', N'One of Vinh Phuc''s largest natural lagoons, offering rich birdlife, boating, and lakeside resorts.

- Visitor rating: 4.2/5.0 stars.
- Location: Vinh Phuc (Northern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Vinh Phuc Province/City, Vietnam', 0),
(57, 2, N'Mu Cang Chai Rice Terraces', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRK66m6GnUSJ7OdjdD2BIgcEkNxillIq3zJeg&s', N'A National Heritage masterpiece of H''Mong terraced farming, breathtaking during the golden harvest in September–October.', N'A National Heritage masterpiece of H''Mong terraced farming, breathtaking during the golden harvest in September–October.

- Visitor rating: 4.8/5.0 stars.
- Location: Yen Bai (Northern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Yen Bai Province/City, Vietnam', 1),
(57, 2, N'Thac Ba Lake', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT1L7AB6L_cA8vq4sI3Yy17tMYk2yx4jmV_2Q&s', N'One of Vietnam''s largest man-made lakes, dotted with over 1,300 green islands and hidden limestone caves.', N'One of Vietnam''s largest man-made lakes, dotted with over 1,300 green islands and hidden limestone caves.

- Visitor rating: 4.5/5.0 stars.
- Location: Yen Bai (Northern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Yen Bai Province/City, Vietnam', 0),
(57, 3, N'Suoi Giang', 'https://motogo.vn/wp-content/uploads/2020/02/du-lich-yen-bai-mu-cang-chai-7.jpg', N'Home to centuries-old ancient Shan Tuyet tea trees in a cool, misty highland climate.', N'Home to centuries-old ancient Shan Tuyet tea trees in a cool, misty highland climate.

- Visitor rating: 4.3/5.0 stars.
- Location: Yen Bai (Northern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Yen Bai Province/City, Vietnam', 0),
(57, 2, N'Lim Mong Village', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTSxk3hjozJUo0JtAfDF67UVi5NiofujgEHYw&s', N'A picturesque H''Mong hamlet nestled amidst dramatic mountains and sweeping terraced rice fields.', N'A picturesque H''Mong hamlet nestled amidst dramatic mountains and sweeping terraced rice fields.

- Visitor rating: 4.7/5.0 stars.
- Location: Yen Bai (Northern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Yen Bai Province/City, Vietnam', 0),
(57, 3, N'Thien Cung Cave (Yen Bai)', 'https://ik.imagekit.io/tvlk/blog/2023/06/dong-thien-cung-19-1024x684.jpg?tr=dpr-2,w-675', N'A shimmering limestone cave located near Thac Ba Lake, famous for its colorful stalactite formations.', N'A shimmering limestone cave located near Thac Ba Lake, famous for its colorful stalactite formations.

- Visitor rating: 4.5/5.0 stars.
- Location: Yen Bai (Northern Vietnam).', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Yen Bai Province/City, Vietnam', 0),
(60, 2, N'Buon Don', 'https://cdn.tgdd.vn/Files/2023/09/28/1549550/du-lich-buon-don-dak-lak-7-dia-diem-khong-the-bo-lo-202309282152153920.jpg', N'A renowned cultural hub in Dak Lak home to Ede and M''Nong communities, suspension bridges, and Central Highlands traditions.', N'A renowned cultural hub in Dak Lak home to Ede and M''Nong communities, suspension bridges, and Central Highlands traditions.

- Visitor rating: 3.6/5.0 stars.
- Location: Dak Lak (Central Vietnam).
- Key highlights: tourism, nature, scenic views.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Dak Lak Province/City, Vietnam', 0),
(60, 2, N'Lak Lake', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTsOvhXUBk60SmnYLmkC5qZ1c-BF0w4VF5Dyw&s', N'One of Vietnam''s largest natural freshwater lakes, surrounded by M''Nong villages, dugout canoes, and scenic hills.', N'One of Vietnam''s largest natural freshwater lakes, surrounded by M''Nong villages, dugout canoes, and scenic hills.

- Visitor rating: 3.4/5.0 stars.
- Location: Dak Lak (Central Vietnam).
- Key highlights: history, culture, discovery.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Dak Lak Province/City, Vietnam', 0),
(60, 2, N'Dray Nur Waterfall', 'https://images.baodantoc.vn/uploads/2021/Th%C3%A1ng_10/Ng%C3%A0y_14/NGN%C3%82/th%C3%A1c%20Dray%20Nur/41-1634140188-dray-nur.jpg', N'One of the Central Highlands'' grandest waterfalls along the Serepok River, famed for its misty, majestic curtain of water.', N'One of the Central Highlands'' grandest waterfalls along the Serepok River, famed for its misty, majestic curtain of water.

- Visitor rating: 3.9/5.0 stars.
- Location: Dak Lak (Central Vietnam).
- Key highlights: famous landmark, iconic landmark.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Dak Lak Province/City, Vietnam', 0),
(60, 2, N'World Coffee Museum', 'https://thaiantravel.com/wp-content/uploads/2024/06/bao-tang-the-gioi-ca-phe-o-tay-nguyen-1-jpg.webp', N'An iconic architectural landmark in Buon Ma Thuot celebrating global and Vietnamese coffee culture.', N'An iconic architectural landmark in Buon Ma Thuot celebrating global and Vietnamese coffee culture.

- Visitor rating: 3.7/5.0 stars.
- Location: Dak Lak (Central Vietnam).
- Key highlights: relaxation, peaceful, eco-tourism.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Dak Lak Province/City, Vietnam', 0),
(60, 2, N'Ko Tam Eco-Tourism Area', 'https://vcdn1-dulich.vnecdn.net/2023/09/18/thac-lieng-nung-ha-the-bao-169-4064-1297-1695029127.jpg?w=1200&h=0&q=100&dpr=1&fit=crop&s=PEGSVxss36taUtg2gGqjxA', N'A 13-hectare cultural and ecological park in Buon Ma Thuot showcasing Ede longhouses and lush gardens.', N'A 13-hectare cultural and ecological park in Buon Ma Thuot showcasing Ede longhouses and lush gardens.

- Visitor rating: 3.0/5.0 stars.
- Location: Dak Lak (Central Vietnam).
- Key highlights: conservation, fauna, flora.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Dak Lak Province/City, Vietnam', 0),
(61, 2, N'Dak Nong UNESCO Global Geopark', 'https://vcdn1-dulich.vnecdn.net/2023/09/18/thac-lieng-nung-ha-the-bao-169-4064-1297-1695029127.jpg?w=1200&h=0&q=100&dpr=1&fit=crop&s=PEGSVxss36taUtg2gGqjxA', N'Featuring a unique volcanic cave system of nearly 50 caves alongside indigenous Ma, M''Nong, and Ede heritage.', N'Featuring a unique volcanic cave system of nearly 50 caves alongside indigenous Ma, M''Nong, and Ede heritage.

- Visitor rating: 4.3/5.0 stars.
- Location: Dak Nong (Central Vietnam).
- Key highlights: heritage, history, culture.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Dak Nong Province/City, Vietnam', 0),
(61, 2, N'Dray Sap Waterfall', 'https://cdn.vntrip.vn/cam-nang/wp-content/uploads/2017/10/dray-sap-1.jpg', N'Known as the ''Smoke Waterfall'', roaring down dramatic basalt cliffs amidst lush highland forest.', N'Known as the ''Smoke Waterfall'', roaring down dramatic basalt cliffs amidst lush highland forest.

- Visitor rating: 3.4/5.0 stars.
- Location: Dak Nong (Central Vietnam).
- Key highlights: local, unique, discovery.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Dak Nong Province/City, Vietnam', 0),
(61, 3, N'Chu Bluk Volcanic Cave', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTnfpJMgpfKMIvaekKmSaiDLqoAG1EkhGtEJg&s', N'Southeast Asia''s longest volcanic lava tube system, offering rugged basalt formations for adventurous explorers.', N'Southeast Asia''s longest volcanic lava tube system, offering rugged basalt formations for adventurous explorers.

- Visitor rating: 4.8/5.0 stars.
- Location: Dak Nong (Central Vietnam).
- Key highlights: nature, tourism, peace.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Dak Nong Province/City, Vietnam', 0),
(61, 3, N'Ea Sno Lake', 'https://nqs.1cdn.vn/2023/06/11/dautu.kinhtechungkhoan.vn-stores-news_dataimages-2023-062023-11-11-_t1-222620230611115748.jpg', N'A serene natural lake surrounded by lush vegetation and indigenous ethnic communities.', N'A serene natural lake surrounded by lush vegetation and indigenous ethnic communities.

- Visitor rating: 4.6/5.0 stars.
- Location: Dak Nong (Central Vietnam).
- Key highlights: landscape, landmark, prominent.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Dak Nong Province/City, Vietnam', 0),
(61, 3, N'Nam Nung Nature Reserve', 'https://danviet.mediacdn.vn/296231569849192448/2022/7/7/d7d72db1fc3e3f60662f-16571735477191741026026.jpg', N'A rich highland reserve boasting primeval forests, scenic waterfalls, and rare flora and fauna.', N'A rich highland reserve boasting primeval forests, scenic waterfalls, and rare flora and fauna.

- Visitor rating: 4.3/5.0 stars.
- Location: Dak Nong (Central Vietnam).
- Key highlights: discovery, nature, relaxation.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Dak Nong Province/City, Vietnam', 0);
GO
INSERT INTO TouristSpots (location_id, category_id, spot_name, thumbnail_url, short_summary, detailed_article, opening_hours, ticket_price_info, address_detail, is_featured) VALUES
(58, 2, N'A1 Hill (Eliane 2)', 'https://dienbientv.vn/dataimages/201907/original/images2790806_29.jpg', N'A pivotal historical battlefield of the 1954 Dien Bien Phu Campaign, preserving bunkers, trenches, and wartime relics.', N'A pivotal historical battlefield of the 1954 Dien Bien Phu Campaign, preserving bunkers, trenches, and wartime relics.

- Visitor rating: 3.7/5.0 stars.
- Location: Dien Bien (Northern Vietnam).
- Key highlights: tourism, nature, scenic views.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Dien Bien Province/City, Vietnam', 0),
(58, 2, N'De Castries Bunker', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSh6mulULwY4KND80JkIMOAeIg2wkGdNHAjZw&s', N'The fortified command bunker of French General De Castries during the Dien Bien Phu battle.', N'The fortified command bunker of French General De Castries during the Dien Bien Phu battle.

- Visitor rating: 3.5/5.0 stars.
- Location: Dien Bien (Northern Vietnam).
- Key highlights: history, culture, discovery.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Dien Bien Province/City, Vietnam', 0),
(58, 2, N'Dien Bien Phu Victory Museum', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTum8lds95DiG7GYG-gW2VKxz0lUn0sJUqiGw&s', N'Housing artifacts, documents, and a monumental panorama depicting the historic 1954 Dien Bien Phu victory.', N'Housing artifacts, documents, and a monumental panorama depicting the historic 1954 Dien Bien Phu victory.

- Visitor rating: 4.8/5.0 stars.
- Location: Dien Bien (Northern Vietnam).
- Key highlights: famous landmark, iconic landmark.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Dien Bien Province/City, Vietnam', 0),
(58, 2, N'Muong Thanh Rice Fields', 'https://dulichkhatvongviet.com/wp-content/uploads/2022/02/Dep-ngo-ngang-truoc-ve-dep-mua-vang-cua-canh-dong-Muong-Thanh.jpg', N'The largest rice basin in Northwest Vietnam, famous for both its golden harvest beauty and wartime history.', N'The largest rice basin in Northwest Vietnam, famous for both its golden harvest beauty and wartime history.

- Visitor rating: 3.7/5.0 stars.
- Location: Dien Bien (Northern Vietnam).
- Key highlights: relaxation, peaceful, eco-tourism.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Dien Bien Province/City, Vietnam', 0),
(58, 2, N'Dien Bien Phu Victory Monument', 'https://bizweb.dktcdn.net/100/006/093/files/tuong-dai-chien-thang-dien-bien-phu-1.jpg?v=1709521625245', N'Standing atop D1 Hill, honoring the heroic victory and offering panoramic views of Dien Bien Phu City.', N'Standing atop D1 Hill, honoring the heroic victory and offering panoramic views of Dien Bien Phu City.

- Visitor rating: 4.1/5.0 stars.
- Location: Dien Bien (Northern Vietnam).
- Key highlights: conservation, fauna, flora.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Dien Bien Province/City, Vietnam', 0),
(62, 2, N'Cat Tien National Park', 'https://cattiennationalpark.com.vn/wp-content/uploads/2023/03/word-image-6772-3-768x512.jpeg', N'One of Vietnam''s premier biosphere reserves, home to ancient trees, rare wildlife, birdwatching, and jungle treks.', N'One of Vietnam''s premier biosphere reserves, home to ancient trees, rare wildlife, birdwatching, and jungle treks.

- Visitor rating: 4.9/5.0 stars.
- Location: Dong Nai (Southern Vietnam).
- Key highlights: heritage, history, culture.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Dong Nai Province/City, Vietnam', 1),
(62, 2, N'Buu Long Tourist Area', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTRUQFhtdPrAb32sIE09O6TgymIvvjoRn5JSA&s', N'Nicknamed ''Miniature Ha Long Bay of Dong Nai'', featuring emerald lakes, karst cliffs, and scenic picnic spots.', N'Nicknamed ''Miniature Ha Long Bay of Dong Nai'', featuring emerald lakes, karst cliffs, and scenic picnic spots.

- Visitor rating: 3.3/5.0 stars.
- Location: Dong Nai (Southern Vietnam).
- Key highlights: local, unique, discovery.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Dong Nai Province/City, Vietnam', 0),
(62, 1, N'Tri An Lake', 'https://mia.vn/media/uploads/blog-du-lich/camping-ho-tri-an-4-1693238728.jpg', N'A sprawling reservoir dotted with over 70 islands, popular for lakeside camping, kayaking, and sunsets.', N'A sprawling reservoir dotted with over 70 islands, popular for lakeside camping, kayaking, and sunsets.

- Visitor rating: 4.9/5.0 stars.
- Location: Dong Nai (Southern Vietnam).
- Key highlights: nature, tourism, peace.', N'Open 24/7 (Free access)', N'Free admission', N'Dong Nai Province/City, Vietnam', 0),
(62, 2, N'O Island (Dao O)', 'https://zoomtravel.vn/upload/news/vien-ngoc-giua-long-ho-tri-an-thien-nhien-hoang-so-ky-vi12230.jpg', N'A peaceful green island in the middle of Tri An Lake, ideal for weekend camping and nature escapes.', N'A peaceful green island in the middle of Tri An Lake, ideal for weekend camping and nature escapes.

- Visitor rating: 3.5/5.0 stars.
- Location: Dong Nai (Southern Vietnam).
- Key highlights: landscape, landmark, prominent.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Dong Nai Province/City, Vietnam', 0),
(62, 2, N'Giang Dien Waterfall', 'https://mia.vn/media/uploads/blog-du-lich/thac-giang-dien-va-nhung-trai-nghiem-thu-vi-co-mot-khong-hai-03-1689266277.jpg', N'A picturesque cascade surrounded by lush gardens and forests, perfect for family picnics and relaxation.', N'A picturesque cascade surrounded by lush gardens and forests, perfect for family picnics and relaxation.

- Visitor rating: 3.0/5.0 stars.
- Location: Dong Nai (Southern Vietnam).
- Key highlights: discovery, nature, relaxation.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Dong Nai Province/City, Vietnam', 0),
(63, 2, N'Tram Chim National Park', 'https://tainguyenvamoitruong.vn/images/news/lg-danh-gia-tac-dong-cua-nguoi-dan-den-khu-vuc-vuon-quoc-gia-tram-chim-tai-xa-phu-tho-phu-duc-huyen-tam-nong-tinh-dong-thap_566.jpg', N'A Ramsar wetland sanctuary in Dong Thap preserving Mekong Delta ecosystems and rare red-crowned cranes.', N'A Ramsar wetland sanctuary in Dong Thap preserving Mekong Delta ecosystems and rare red-crowned cranes.

- Visitor rating: 4.6/5.0 stars.
- Location: Dong Thap (Southern Vietnam).
- Key highlights: tourism, nature, scenic views.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Dong Thap Province/City, Vietnam', 0),
(63, 4, N'Sa Dec Flower Village', 'https://scontent.iocvnpt.com/resources/portal/Images/DTP/dtblieu/lang_hoa/48bf9d85d2d3118d48c2_826106342.jpeg', N'A famous century-old horticultural village bursting with hundreds of vibrant flower and ornamental plant species.', N'A famous century-old horticultural village bursting with hundreds of vibrant flower and ornamental plant species.

- Visitor rating: 4.8/5.0 stars.
- Location: Dong Thap (Southern Vietnam).
- Key highlights: history, culture, discovery.', N'Open 24/7 (Free access)', N'Free admission', N'Dong Thap Province/City, Vietnam', 0),
(63, 2, N'Xeo Quyt Relic Site', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTNFW3oOOp10fGV9fAYtic3l1Y4dmLSb7Q3zg&s', N'A historic revolutionary base hidden within a lush cajuput forest, explored via tranquil wooden sampans.', N'A historic revolutionary base hidden within a lush cajuput forest, explored via tranquil wooden sampans.

- Visitor rating: 3.5/5.0 stars.
- Location: Dong Thap (Southern Vietnam).
- Key highlights: famous landmark, iconic landmark.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Dong Thap Province/City, Vietnam', 0),
(63, 2, N'Tomb of Nguyen Sinh Sac', 'https://scontent.iocvnpt.com/resources/portal/Images/DTP/superadminportal.dtp/trangchu/portal/luutru/diadiem/ditichnguyensinhsac/h1.jpg_636758375125902652.jpg', N'The dignified memorial and resting place of Nguyen Sinh Sac, father of President Ho Chi Minh.', N'The dignified memorial and resting place of Nguyen Sinh Sac, father of President Ho Chi Minh.

- Visitor rating: 3.4/5.0 stars.
- Location: Dong Thap (Southern Vietnam).
- Key highlights: relaxation, peaceful, eco-tourism.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Dong Thap Province/City, Vietnam', 0),
(63, 4, N'Cao Lanh Market', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcREw0kvfKqWUVy7gogbII8hIDj_ivcyzfhDiQ&s', N'A bustling riverside market in Cao Lanh City showcasing local Mekong Delta delicacies and daily life.', N'A bustling riverside market in Cao Lanh City showcasing local Mekong Delta delicacies and daily life.

- Visitor rating: 4.7/5.0 stars.
- Location: Dong Thap (Southern Vietnam).
- Key highlights: conservation, fauna, flora.', N'Open 24/7 (Free access)', N'Free admission', N'Dong Thap Province/City, Vietnam', 0),
(15, 4, N'Bien Ho (T''Nung Lake)', 'https://sakos.vn/wp-content/uploads/2024/08/1-18.jpg', N'A pristine volcanic crater lake in Pleiku often called the ''Eyes of Pleiku'', surrounded by pine forests.', N'A pristine volcanic crater lake in Pleiku often called the ''Eyes of Pleiku'', surrounded by pine forests.

- Visitor rating: 4.3/5.0 stars.
- Location: Gia Lai (Central Vietnam).
- Key highlights: heritage, history, culture.', N'Open 24/7 (Free access)', N'Free admission', N'Gia Lai Province/City, Vietnam', 0),
(15, 2, N'Phu Cuong Waterfall', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT_VHJsbvkvT0mm43ZwE4YjRaLmOPaDjxeXKQ&s', N'A majestic 45-meter waterfall plunging over ancient lava cliffs amidst lush Gia Lai greenery.', N'A majestic 45-meter waterfall plunging over ancient lava cliffs amidst lush Gia Lai greenery.

- Visitor rating: 4.9/5.0 stars.
- Location: Gia Lai (Central Vietnam).
- Key highlights: local, unique, discovery.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Gia Lai Province/City, Vietnam', 0),
(15, 2, N'Minh Thanh Pagoda', 'https://datviettour.com.vn/uploads/images/tin-tuc-SEO/tay-nguyen/danh-thang/chua-minh-thanh-pleiku.jpg', N'A striking pagoda in Pleiku blending Japanese and traditional East Asian Buddhist architecture.', N'A striking pagoda in Pleiku blending Japanese and traditional East Asian Buddhist architecture.

- Visitor rating: 4.0/5.0 stars.
- Location: Gia Lai (Central Vietnam).
- Key highlights: nature, tourism, peace.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Gia Lai Province/City, Vietnam', 0),
(15, 3, N'Dai Doan Ket Square', 'https://mia.vn/media/uploads/blog-du-lich/quang-truong-dai-doan-ket-noi-ket-tinh-tu-tuong-dan-toc-1659087815.jpg', N'The largest public square in the Central Highlands, located in Pleiku as a symbol of national unity.', N'The largest public square in the Central Highlands, located in Pleiku as a symbol of national unity.

- Visitor rating: 4.7/5.0 stars.
- Location: Gia Lai (Central Vietnam).
- Key highlights: landscape, landmark, prominent.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Gia Lai Province/City, Vietnam', 0),
(15, 2, N'Bau Can Tea Hills', 'https://mia.vn/media/uploads/blog-du-lich/ghe-tham-doi-che-bau-can-voi-sac-xanh-cuc-quyen-ru-02-1659459923.jpg', N'One of Vietnam''s oldest tea plantations, offering endless rows of lush green tea bushes and fresh highland air.', N'One of Vietnam''s oldest tea plantations, offering endless rows of lush green tea bushes and fresh highland air.

- Visitor rating: 3.7/5.0 stars.
- Location: Gia Lai (Central Vietnam).
- Key highlights: discovery, nature, relaxation.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Gia Lai Province/City, Vietnam', 0),
(16, 2, N'Lung Cu Flag Tower', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSigfgZFV4EvIXqI5SCa9MfMv9bGaePC9_0VQ&s', N'Standing at Vietnam''s northernmost point in Ha Giang, symbolizing national sovereignty with sweeping karst views.', N'Standing at Vietnam''s northernmost point in Ha Giang, symbolizing national sovereignty with sweeping karst views.

- Visitor rating: 3.9/5.0 stars.
- Location: Ha Giang (Northern Vietnam).
- Key highlights: tourism, nature, scenic views.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Ha Giang Province/City, Vietnam', 0),
(16, 2, N'Ma Pi Leng Pass', 'https://owa.bestprice.vn/images/destinations/uploads/deo-ma-pi-leng-6001155be6540.jpg', N'One of Vietnam''s most dramatic mountain passes, overlooking the emerald Nho Que River winding far below.', N'One of Vietnam''s most dramatic mountain passes, overlooking the emerald Nho Que River winding far below.

- Visitor rating: 4.0/5.0 stars.
- Location: Ha Giang (Northern Vietnam).
- Key highlights: history, culture, discovery.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Ha Giang Province/City, Vietnam', 0),
(16, 4, N'Dong Van Old Quarter', 'https://tuyengiao.hagiang.gov.vn/upload/64711/fck/leminhtien.btgtu/2022_06_16_23_23_014.png', N'Preserving centuries-old rammed-earth houses with yin-yang tiled roofs and a vibrant Sunday ethnic market.', N'Preserving centuries-old rammed-earth houses with yin-yang tiled roofs and a vibrant Sunday ethnic market.

- Visitor rating: 5.0/5.0 stars.
- Location: Ha Giang (Northern Vietnam).
- Key highlights: famous landmark, iconic landmark.', N'Open 24/7 (Free access)', N'Free admission', N'Ha Giang Province/City, Vietnam', 0),
(16, 3, N'Tu San Canyon', 'https://images.baodantoc.vn/uploads/2022/Th%C3%A1ng%201/Ng%C3%A0y%207/NG%C3%82N/Tu%20S%E1%BA%A3n/kham-pha-ve-dep-hem-tu-san-hem-vuc-sau-nhat-tai-dong-nam-a-o-ha-giang3-1639281377835787560145.jpg', N'Southeast Asia''s deepest canyon with 800m vertical cliffs towering above the turquoise Nho Que River.', N'Southeast Asia''s deepest canyon with 800m vertical cliffs towering above the turquoise Nho Que River.

- Visitor rating: 4.5/5.0 stars.
- Location: Ha Giang (Northern Vietnam).
- Key highlights: relaxation, peaceful, eco-tourism.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Ha Giang Province/City, Vietnam', 0),
(16, 2, N'H''Mong King''s Palace (Dinh Vua Meo)', 'https://i2.ex-cdn.com/crystalbay.com/files/content/2024/09/25/dinh-thu-vua-meo-1-1430.jpg', N'The historic fortified mansion of the Vuong family, blending Chinese, French, and H''Mong architectural styles.', N'The historic fortified mansion of the Vuong family, blending Chinese, French, and H''Mong architectural styles.

- Visitor rating: 4.8/5.0 stars.
- Location: Ha Giang (Northern Vietnam).
- Key highlights: conservation, fauna, flora.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Ha Giang Province/City, Vietnam', 0),
(17, 2, N'Tam Chuc Pagoda', 'https://www.kynghidongduong.vn/images/product/img2/du-lich-chua-tam-chuc-kynghidongduong-004.jpg', N'One of Vietnam''s largest Buddhist complexes, set between dramatic limestone karsts and a vast scenic lake.', N'One of Vietnam''s largest Buddhist complexes, set between dramatic limestone karsts and a vast scenic lake.

- Visitor rating: 4.0/5.0 stars.
- Location: Ha Nam (Northern Vietnam).
- Key highlights: heritage, history, culture.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Ha Nam Province/City, Vietnam', 0),
(17, 2, N'Tran Thuong Temple', 'https://mia.vn/media/uploads/blog-du-lich/den-tran-thuong-7-1696133302.jpg', N'An ancient temple dedicated to General Tran Hung Dao, renowned for its sacred festivals and serene architecture.', N'An ancient temple dedicated to General Tran Hung Dao, renowned for its sacred festivals and serene architecture.

- Visitor rating: 4.9/5.0 stars.
- Location: Ha Nam (Northern Vietnam).
- Key highlights: local, unique, discovery.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Ha Nam Province/City, Vietnam', 0),
(17, 2, N'Luon Cave', 'https://www.dulichhalong.net/wp-content/uploads/Hang-Luon-Halong.jpg', N'A scenic water cave accessed by bamboo boat, opening into a tranquil enclosed lagoon surrounded by cliffs.', N'A scenic water cave accessed by bamboo boat, opening into a tranquil enclosed lagoon surrounded by cliffs.

- Visitor rating: 4.1/5.0 stars.
- Location: Ha Nam (Northern Vietnam).
- Key highlights: nature, tourism, peace.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Ha Nam Province/City, Vietnam', 0),
(17, 2, N'Lanh Giang Temple', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRC0tZbj_KAypbee0hvzuXUKlPNYZrhTvMsCQ&s', N'A historic riverfront temple honoring legendary generals from the Hung Kings era.', N'A historic riverfront temple honoring legendary generals from the Hung Kings era.

- Visitor rating: 3.1/5.0 stars.
- Location: Ha Nam (Northern Vietnam).
- Key highlights: landscape, landmark, prominent.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Ha Nam Province/City, Vietnam', 0),
(17, 2, N'Vu Dai Village', 'https://baogiaothong.mediacdn.vn/upload/images/2019-3/article_img/2019-09-12/ngo-i-nha-ba-kie-n-gio-tro-tha-nh-mo-t-die-m-tham-quan-mie-n-phi-cho-du-kha-ch--1568293960-width914height486.jpg', N'Famous as the setting of writer Nam Cao''s literary classic ''Chi Pheo'', preserving traditional Northern village charm.', N'Famous as the setting of writer Nam Cao''s literary classic ''Chi Pheo'', preserving traditional Northern village charm.

- Visitor rating: 4.6/5.0 stars.
- Location: Ha Nam (Northern Vietnam).
- Key highlights: discovery, nature, relaxation.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Ha Nam Province/City, Vietnam', 0),
(18, 2, N'Ho Chi Minh Mausoleum', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRMHx0pkR_hUf4DaJq8ywbEqYONg2J014vbnw&s', N'The solemn resting place of President Ho Chi Minh at Ba Dinh Square, a symbol of national reverence.', N'The solemn resting place of President Ho Chi Minh at Ba Dinh Square, a symbol of national reverence.

- Visitor rating: 4.2/5.0 stars.
- Location: Hanoi (Northern Vietnam).
- Key highlights: tourism, nature, scenic views.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Hanoi Province/City, Vietnam', 0),
(18, 2, N'Hoan Kiem Lake (Sword Lake)', 'https://images.vietnamtourism.gov.vn/vn/images/2021/ho_guom.jpg', N'The scenic heart of Hanoi featuring Turtle Tower and The Huc Bridge, steeped in legend and local life.', N'The scenic heart of Hanoi featuring Turtle Tower and The Huc Bridge, steeped in legend and local life.

- Visitor rating: 3.2/5.0 stars.
- Location: Hanoi (Northern Vietnam).
- Key highlights: history, culture, discovery.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Hanoi Province/City, Vietnam', 0),
(18, 2, N'Temple of Literature (Van Mieu - Quoc Tu Giam)', 'https://honglam.vn/pic/general/images/van-mieu-quoc-tu-giam%20(5).png', N'Vietnam''s first national university built in 1070, dedicated to Confucius and scholarly tradition.', N'Vietnam''s first national university built in 1070, dedicated to Confucius and scholarly tradition.

- Visitor rating: 3.1/5.0 stars.
- Location: Hanoi (Northern Vietnam).
- Key highlights: famous landmark, iconic landmark.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Hanoi Province/City, Vietnam', 0),
(18, 2, N'Imperial Citadel of Thang Long', 'https://hoangthanhthanglong.vn/wp-content/uploads/2023/05/hoangthanh.jpg', N'A UNESCO World Heritage site that served as the political center of Vietnamese dynasties for over a millennium.', N'A UNESCO World Heritage site that served as the political center of Vietnamese dynasties for over a millennium.

- Visitor rating: 3.6/5.0 stars.
- Location: Hanoi (Northern Vietnam).
- Key highlights: relaxation, peaceful, eco-tourism.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Hanoi Province/City, Vietnam', 0),
(18, 2, N'Long Bien Bridge', 'https://i2.ex-cdn.com/crystalbay.com/files/content/2024/09/12/cau-long-bien-1-1709.jpg', N'A historic cantilever bridge spanning the Red River, standing as an enduring architectural icon of Hanoi.', N'A historic cantilever bridge spanning the Red River, standing as an enduring architectural icon of Hanoi.

- Visitor rating: 3.5/5.0 stars.
- Location: Hanoi (Northern Vietnam).
- Key highlights: conservation, fauna, flora.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Hanoi Province/City, Vietnam', 0),
(19, 2, N'Dong Loc Junction', 'https://lh5.googleusercontent.com/proxy/sF7ugItIUxhPD4gRthgCfsONGinLrN4hEqo_HzazT8C3WqdNtM-xAkxSX-huljbHsrCQLUpdXEgl5zs6Ne7fTaq__2Y', N'A sacred wartime historical site commemorating ten young female volunteers who sacrificed their lives.', N'A sacred wartime historical site commemorating ten young female volunteers who sacrificed their lives.

- Visitor rating: 4.4/5.0 stars.
- Location: Ha Tinh (Central Vietnam).
- Key highlights: heritage, history, culture.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Ha Tinh Province/City, Vietnam', 0),
(19, 2, N'Huong Tich Pagoda (Ha Tinh)', 'https://static.kinhtedothi.vn/images/upload/2021/12/20/7a462a22-c4d4-492f-b92a-c83c57c2e93d.jpg', N'Perched high on Hong Linh Mountain, revered as the ''First Scenic Spot of Hoan Chau''.', N'Perched high on Hong Linh Mountain, revered as the ''First Scenic Spot of Hoan Chau''.

- Visitor rating: 3.9/5.0 stars.
- Location: Ha Tinh (Central Vietnam).
- Key highlights: local, unique, discovery.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Ha Tinh Province/City, Vietnam', 0),
(19, 1, N'Thien Cam Beach', 'https://thiencam.net/wp-content/uploads/2017/04/thien-cam-ha-tinh.jpg', N'A serene crescent beach with crystal-clear waters and golden sand framed by coastal mountains.', N'A serene crescent beach with crystal-clear waters and golden sand framed by coastal mountains.

- Visitor rating: 3.2/5.0 stars.
- Location: Ha Tinh (Central Vietnam).
- Key highlights: nature, tourism, peace.', N'Open 24/7 (Free access)', N'Free admission', N'Ha Tinh Province/City, Vietnam', 0),
(19, 2, N'Nguyen Du Memorial Site', 'https://bizweb.dktcdn.net/100/467/540/files/5e51f1b2-2e3d-495d-ba66-b2fc90acdf3f-c2174aa5-b9f4-484f-9089-1e386f3d8ff1.jpg?v=1695609583388', N'Honoring great national poet Nguyen Du, author of the literary masterpiece ''The Tale of Kieu''.', N'Honoring great national poet Nguyen Du, author of the literary masterpiece ''The Tale of Kieu''.

- Visitor rating: 4.9/5.0 stars.
- Location: Ha Tinh (Central Vietnam).
- Key highlights: landscape, landmark, prominent.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Ha Tinh Province/City, Vietnam', 0),
(19, 2, N'Ngang Pass', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSYlUKMe1H2ET_dO5xzAeo6GyQ6R07Ci3huow&s', N'A historic mountain pass straddling Ha Tinh and Quang Binh, celebrated in classic Vietnamese poetry.', N'A historic mountain pass straddling Ha Tinh and Quang Binh, celebrated in classic Vietnamese poetry.

- Visitor rating: 4.3/5.0 stars.
- Location: Ha Tinh (Central Vietnam).
- Key highlights: discovery, nature, relaxation.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Ha Tinh Province/City, Vietnam', 0),
(22, 2, N'Chi Lang Nam Stork Island', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRpzhFtGutS_W02Fr-0hiSq89Y7JzA_vKdnSA&s', N'A tranquil lake sanctuary home to thousands of storks and herons nesting amidst lush greenery.', N'A tranquil lake sanctuary home to thousands of storks and herons nesting amidst lush greenery.

- Visitor rating: 3.3/5.0 stars.
- Location: Hai Duong (Northern Vietnam).
- Key highlights: tourism, nature, scenic views.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Hai Duong Province/City, Vietnam', 0),
(22, 2, N'Con Son Pagoda', 'https://consonkiepbac.org.vn/wp-content/uploads/2021/03/Cuu-pham-3.jpg', N'An ancient Truc Lam Zen Buddhist pagoda associated with national hero and poet Nguyen Trai.', N'An ancient Truc Lam Zen Buddhist pagoda associated with national hero and poet Nguyen Trai.

- Visitor rating: 3.5/5.0 stars.
- Location: Hai Duong (Northern Vietnam).
- Key highlights: history, culture, discovery.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Hai Duong Province/City, Vietnam', 0),
(22, 3, N'Thanh Hai Water Puppet Village', 'https://luhanhvietnam.com.vn/du-lich/vnt_upload/news/06_2021/lang-roi-nuoc-thanh-hai-sa.png', N'A traditional craft village preserving the folk art of Vietnamese water puppetry.', N'A traditional craft village preserving the folk art of Vietnamese water puppetry.

- Visitor rating: 4.1/5.0 stars.
- Location: Hai Duong (Northern Vietnam).
- Key highlights: famous landmark, iconic landmark.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Hai Duong Province/City, Vietnam', 0),
(22, 2, N'Kiep Bac Temple', 'https://vietsensetravel.com/view/at_den-kiep-bac_910af4a7a9046696946822e976e0a962.jpg', N'A sacred temple dedicated to national hero Tran Hung Dao, hosting vibrant annual autumn festivals.', N'A sacred temple dedicated to national hero Tran Hung Dao, hosting vibrant annual autumn festivals.

- Visitor rating: 3.1/5.0 stars.
- Location: Hai Duong (Northern Vietnam).
- Key highlights: relaxation, peaceful, eco-tourism.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Hai Duong Province/City, Vietnam', 0),
(22, 4, N'Dong Ngo Quyen Market', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR5VsYHUiMpVj0SqNQ-3n5vB7orjjCW2v9jzw&s', N'A bustling traditional market offering diverse local goods, fresh produce, and regional specialties.', N'A bustling traditional market offering diverse local goods, fresh produce, and regional specialties.

- Visitor rating: 3.5/5.0 stars.
- Location: Hai Duong (Northern Vietnam).
- Key highlights: conservation, fauna, flora.', N'Open 24/7 (Free access)', N'Free admission', N'Hai Duong Province/City, Vietnam', 0),
(23, 2, N'Do Son Beach', 'https://vietrapro.com/wp-content/uploads/2017/05/bai-bien-do-son-hai-phong.jpg', N'A classic coastal resort peninsula featuring tree-lined hills, sandy beaches, and historic landmarks.', N'A classic coastal resort peninsula featuring tree-lined hills, sandy beaches, and historic landmarks.

- Visitor rating: 3.5/5.0 stars.
- Location: Hai Phong (Northern Vietnam).
- Key highlights: heritage, history, culture.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Hai Phong Province/City, Vietnam', 0),
(23, 2, N'Cat Ba Island', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR3GEramqChIIWX08m0x2Cq_5N26odngXetIA&s', N'The largest island in Ha Long Bay, renowned for Lan Ha Bay, limestone karsts, and Cat Ba National Park.', N'The largest island in Ha Long Bay, renowned for Lan Ha Bay, limestone karsts, and Cat Ba National Park.

- Visitor rating: 4.8/5.0 stars.
- Location: Hai Phong (Northern Vietnam).
- Key highlights: local, unique, discovery.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Hai Phong Province/City, Vietnam', 0),
(23, 2, N'Ben Nghieng - Pier K15', 'https://image.vietgoing.com/editor/image_czc1638431389.jpg', N'A historic naval departure point of the legendary Ho Chi Minh Trail at Sea.', N'A historic naval departure point of the legendary Ho Chi Minh Trail at Sea.

- Visitor rating: 4.1/5.0 stars.
- Location: Hai Phong (Northern Vietnam).
- Key highlights: nature, tourism, peace.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Hai Phong Province/City, Vietnam', 0),
(23, 2, N'Hon Dau Lighthouse', 'https://ticotravel.com.vn/wp-content/uploads/2022/05/Hai-dang-Hon-Dau-2.jpg', N'A century-old French-built lighthouse standing amidst primeval forest on Hon Dau Island.', N'A century-old French-built lighthouse standing amidst primeval forest on Hon Dau Island.

- Visitor rating: 4.0/5.0 stars.
- Location: Hai Phong (Northern Vietnam).
- Key highlights: landscape, landmark, prominent.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Hai Phong Province/City, Vietnam', 0),
(23, 2, N'Hoang Van Thu Bridge', 'https://imagev3.dantocmiennui.vn/w1000/Uploaded/2024/ngotzz/2022_08_25/cauhoangvanthu2.jpeg', N'A modern bird-wing arch bridge spanning the Cam River, a signature architectural landmark of Hai Phong.', N'A modern bird-wing arch bridge spanning the Cam River, a signature architectural landmark of Hai Phong.

- Visitor rating: 3.3/5.0 stars.
- Location: Hai Phong (Northern Vietnam).
- Key highlights: discovery, nature, relaxation.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Hai Phong Province/City, Vietnam', 0);
GO
INSERT INTO TouristSpots (location_id, category_id, spot_name, thumbnail_url, short_summary, detailed_article, opening_hours, ticket_price_info, address_detail, is_featured) VALUES
(24, 3, N'Lung Ngoc Hoang Nature Reserve', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRCuDRxQuW4UyoIJKAcItE_ahWHE3_moYpOXg&s', N'A vast wetland biodiversity sanctuary in Hau Giang featuring flooded cajuput forests and rare birdlife.', N'A vast wetland biodiversity sanctuary in Hau Giang featuring flooded cajuput forests and rare birdlife.

- Visitor rating: 5.0/5.0 stars.
- Location: Hau Giang (Southern Vietnam).
- Key highlights: tourism, nature, scenic views.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Hau Giang Province/City, Vietnam', 1),
(24, 4, N'Nga Bay Floating Market', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTWb2p0D3meLtBculBebw-4Pea5g8O-zyvo1g&s', N'A historic seven-canal junction floating market showcasing authentic Mekong Delta river commerce.', N'A historic seven-canal junction floating market showcasing authentic Mekong Delta river commerce.

- Visitor rating: 3.0/5.0 stars.
- Location: Hau Giang (Southern Vietnam).
- Key highlights: history, culture, discovery.', N'Open 24/7 (Free access)', N'Free admission', N'Hau Giang Province/City, Vietnam', 0),
(24, 5, N'Vinpearl Entertainment Park Hau Giang', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTKcf2MdvR1tzFaSudJbTNbCmNy5Jxo-qQoIw&s', N'A modern recreational and leisure complex offering family-friendly rides and entertainment.', N'A modern recreational and leisure complex offering family-friendly rides and entertainment.

- Visitor rating: 4.3/5.0 stars.
- Location: Hau Giang (Southern Vietnam).
- Key highlights: famous landmark, iconic landmark.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Hau Giang Province/City, Vietnam', 0),
(24, 3, N'Mua Xuan Eco-Tourism Area', 'https://thamhiemmekong.com/wp-content/uploads/2025/06/khu-du-lich-mua-xuan3.jpg', N'A lush agricultural and cajuput forest park where visitors take boat rides to watch flocks of storks.', N'A lush agricultural and cajuput forest park where visitors take boat rides to watch flocks of storks.

- Visitor rating: 4.5/5.0 stars.
- Location: Hau Giang (Southern Vietnam).
- Key highlights: relaxation, peaceful, eco-tourism.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Hau Giang Province/City, Vietnam', 0),
(24, 3, N'Cai Lon River', 'https://cdn.tuoitre.vn/thumb_w/480/2022/3/13/logo-dptrungnam7-1647141329088927871571.jpg', N'A major Mekong Delta waterway winding through lush riverine ecosystems and rural communities.', N'A major Mekong Delta waterway winding through lush riverine ecosystems and rural communities.

- Visitor rating: 3.2/5.0 stars.
- Location: Hau Giang (Southern Vietnam).
- Key highlights: conservation, fauna, flora.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Hau Giang Province/City, Vietnam', 0),
(20, 2, N'Thung Nai', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQYz1fmShZLDoqjX0N9o-8uDiP5fvlaUGP4Ow&s', N'Known as ''Ha Long Bay on Land in Hoa Binh'', featuring emerald reservoir waters and limestone islands.', N'Known as ''Ha Long Bay on Land in Hoa Binh'', featuring emerald reservoir waters and limestone islands.

- Visitor rating: 4.7/5.0 stars.
- Location: Hoa Binh (Northern Vietnam).
- Key highlights: heritage, history, culture.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Hoa Binh Province/City, Vietnam', 1),
(20, 2, N'Mai Chau Valley', 'https://vcdn1-dulich.vnecdn.net/2022/04/12/du-lich-Mai-Chau-thang-07-mobi-5431-9625-1649760588.jpg?w=0&h=0&q=100&dpr=1&fit=crop&s=5cITecmks1K0MS75q6iQnQ', N'A peaceful mountain valley famous for White Thai stilt houses, terraced fields, and traditional hospitality.', N'A peaceful mountain valley famous for White Thai stilt houses, terraced fields, and traditional hospitality.

- Visitor rating: 4.2/5.0 stars.
- Location: Hoa Binh (Northern Vietnam).
- Key highlights: local, unique, discovery.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Hoa Binh Province/City, Vietnam', 0),
(20, 2, N'Da Bac Cave', 'https://tour.dulichvietnam.com.vn/uploads/image/a-dia-danh-du-lich/dong-da-bac-1.jpg', N'A natural limestone cave adorned with sparkling stalactites and intriguing rock formations.', N'A natural limestone cave adorned with sparkling stalactites and intriguing rock formations.

- Visitor rating: 3.9/5.0 stars.
- Location: Hoa Binh (Northern Vietnam).
- Key highlights: nature, tourism, peace.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Hoa Binh Province/City, Vietnam', 0),
(20, 2, N'Cuu Thac Tu Son (Nine Waterfalls of Tu Son)', 'https://dulichbennghe.cdn.vccloud.vn/wp-content/uploads/2020/03/du-lich-ben-nghe-cuu-thac-tu-son.jpg', N'A scenic cascade of nine waterfalls tumbling through pristine mountain forest.', N'A scenic cascade of nine waterfalls tumbling through pristine mountain forest.

- Visitor rating: 3.2/5.0 stars.
- Location: Hoa Binh (Northern Vietnam).
- Key highlights: landscape, landmark, prominent.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Hoa Binh Province/City, Vietnam', 0),
(20, 2, N'Thac Bo Temple', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcShxh5UJa4Rwa6DjOg-8EmOofNkwvzf9QuAQA&s', N'A sacred cliffside temple overlooking Hoa Binh Lake, popular for spiritual boat pilgrimages.', N'A sacred cliffside temple overlooking Hoa Binh Lake, popular for spiritual boat pilgrimages.

- Visitor rating: 4.4/5.0 stars.
- Location: Hoa Binh (Northern Vietnam).
- Key highlights: discovery, nature, relaxation.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Hoa Binh Province/City, Vietnam', 0),
(21, 2, N'Pho Hien Ancient Town', 'https://media.thanhtra.com.vn/public/data/images/0/2022/02/19/travan/pho%CC%82%CC%81-hie%CC%82%CC%81n-1.jpeg', N'Once a bustling 17th-century international river port, preserving ancient temples, pagodas, and assembly halls.', N'Once a bustling 17th-century international river port, preserving ancient temples, pagodas, and assembly halls.

- Visitor rating: 4.0/5.0 stars.
- Location: Hung Yen (Northern Vietnam).
- Key highlights: tourism, nature, scenic views.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Hung Yen Province/City, Vietnam', 0),
(21, 2, N'Chuong Pagoda (Golden Bell Pagoda)', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTN_eID3pJlJkMN1b66P0GMq8yYTTUBj05Y6w&s', N'An ancient pagoda renowned for its classic ''inner courtyard, outer enclosure'' architecture and serene grounds.', N'An ancient pagoda renowned for its classic ''inner courtyard, outer enclosure'' architecture and serene grounds.

- Visitor rating: 4.3/5.0 stars.
- Location: Hung Yen (Northern Vietnam).
- Key highlights: history, culture, discovery.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Hung Yen Province/City, Vietnam', 0),
(21, 4, N'Long Thuong Bronze Casting Village', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSZBAnp--Ji_JlUPtWDWROIXwNRBCdT5cjONQ&s', N'A centuries-old traditional craft village famous for exquisite handcrafted bronze bells and statues.', N'A centuries-old traditional craft village famous for exquisite handcrafted bronze bells and statues.

- Visitor rating: 4.7/5.0 stars.
- Location: Hung Yen (Northern Vietnam).
- Key highlights: famous landmark, iconic landmark.', N'Open 24/7 (Free access)', N'Free admission', N'Hung Yen Province/City, Vietnam', 0),
(21, 2, N'Phu Ung Temple', 'https://s-aicmscdn.vietnamhoinhap.vn/vnhn-media/20/1/26/img_2020-01-26_1580004165.jpg', N'A historic temple honoring General Pham Ngu Lao of the Tran Dynasty, set amidst tranquil ancient trees.', N'A historic temple honoring General Pham Ngu Lao of the Tran Dynasty, set amidst tranquil ancient trees.

- Visitor rating: 4.6/5.0 stars.
- Location: Hung Yen (Northern Vietnam).
- Key highlights: relaxation, peaceful, eco-tourism.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Hung Yen Province/City, Vietnam', 0),
(21, 2, N'Nom Village Communal House', 'https://imagev3.vietnamplus.vn/w1000/Uploaded/2024/qfsqy/2022_11_04/dinh_lang_nom.JPG.webp', N'A remarkably preserved ancient Northern Vietnamese village complex featuring a stone bridge, pagoda, and communal house.', N'A remarkably preserved ancient Northern Vietnamese village complex featuring a stone bridge, pagoda, and communal house.

- Visitor rating: 3.9/5.0 stars.
- Location: Hung Yen (Northern Vietnam).
- Key highlights: conservation, fauna, flora.', N'07:00 - 18:00 daily', N'From $2.00 - $25.00 / guest (depending on services)', N'Hung Yen Province/City, Vietnam', 0);
GO

-- 5. HOTELS / RESORTS / RESTAURANTS ACROSS ALL 63 PROVINCES (ServiceProviders)
INSERT INTO ServiceProviders (location_id, service_type, provider_name, star_rating, address, phone, website, min_price, max_price, short_intro, detailed_description, amenities, check_in_out_policy, thumbnail_url, is_active) VALUES
(1, 'Hotel', N'Victoria Chau Doc Hotel', 4, N'No. 1 Le Loi Street, Chau Doc City, An Giang', '02963865010', NULL, 85.00, 190.00, N'A French colonial heritage hotel located at the Hau River junction.', N'Victoria Chau Doc Hotel is located at No. 1 Le Loi Street, Chau Doc City, An Giang, serving as an ideal stopover when traveling in An Giang. A French colonial heritage hotel located at the Hau River junction. The property offers 4-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://s.net.vn/PSFP', 1),
(1, 'Resort', N'Victoria Nui Sam Lodge', 4, N'Vinh Dong 1, Sam Mountain, Chau Doc, An Giang', '02963575888', NULL, 95.00, 210.00, N'A mountainside resort on Sam Mountain featuring an infinity pool overlooking the plains.', N'Victoria Nui Sam Lodge is located at Vinh Dong 1, Sam Mountain, Chau Doc, An Giang, serving as an ideal stopover when traveling in An Giang. A mountainside resort on Sam Mountain featuring an infinity pool overlooking the plains. The property offers 4-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://s.net.vn/PSFP', 1),
(2, 'Resort', N'The Grand Ho Tram Strip Resort', 5, N'Phuoc Thuan, Xuyen Moc, Ba Ria - Vung Tau', '02543788888', NULL, 145.00, 420.00, N'An international-class 5-star beachfront resort complex in Ho Tram.', N'The Grand Ho Tram Strip Resort is located at Phuoc Thuan, Xuyen Moc, Ba Ria - Vung Tau, serving as an ideal stopover when traveling in Ba Ria - Vung Tau. An international-class 5-star beachfront resort complex in Ho Tram. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQK5hQDfkci2z3IWc-qBxtVU6KPcIMwYRc7lQ&s', 1),
(2, 'Hotel', N'The Imperial Vung Tau Hotel', 5, N'159 Thuy Van, Thang Tam, Vung Tau City', '02543628888', NULL, 110.00, 290.00, N'A classic Victorian-style 5-star hotel right on Vung Tau''s Back Beach.', N'The Imperial Vung Tau Hotel is located at 159 Thuy Van, Thang Tam, Vung Tau City, serving as an ideal stopover when traveling in Ba Ria - Vung Tau. A classic Victorian-style 5-star hotel right on Vung Tau''s Back Beach. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQK5hQDfkci2z3IWc-qBxtVU6KPcIMwYRc7lQ&s', 1),
(2, 'Resort', N'Six Senses Con Dao', 5, N'Dat Doc Beach, Con Dao District, Ba Ria - Vung Tau', '02543831222', NULL, 550.00, 1200.00, N'Con Dao''s premier ultra-luxury secluded eco-resort.', N'Six Senses Con Dao is located at Dat Doc Beach, Con Dao District, Ba Ria - Vung Tau, serving as an ideal stopover when traveling in Ba Ria - Vung Tau. Con Dao''s premier ultra-luxury secluded eco-resort. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQK5hQDfkci2z3IWc-qBxtVU6KPcIMwYRc7lQ&s', 1),
(3, 'Hotel', N'Becamex Hotel New City', 4, N'Hung Vuong Street, Binh Duong New City', '02743801118', NULL, 55.00, 130.00, N'A modern business and leisure hotel right in the heart of Binh Duong New City.', N'Becamex Hotel New City is located at Hung Vuong Street, Binh Duong New City, serving as an ideal stopover when traveling in Binh Duong. A modern business and leisure hotel right in the heart of Binh Duong New City. The property offers 4-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://bizweb.dktcdn.net/100/405/413/articles/ngoi-chua-tay-tang-thu-dau-mot-binh-duong.jpg?v=1695654021547', 1),
(3, 'Resort', N'An Lam Retreats Saigon River', 5, N'21/4 Trung Street, Thuan An, Binh Duong', '02743785555', NULL, 220.00, 480.00, N'A lush riverside retreat along the Saigon River, just 25 minutes from downtown HCMC.', N'An Lam Retreats Saigon River is located at 21/4 Trung Street, Thuan An, Binh Duong, serving as an ideal stopover when traveling in Binh Duong. A lush riverside retreat along the Saigon River, just 25 minutes from downtown HCMC. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://bizweb.dktcdn.net/100/405/413/articles/ngoi-chua-tay-tang-thu-dau-mot-binh-duong.jpg?v=1695654021547', 1),
(4, 'Hotel', N'Bom Bo Hotel Dong Xoai', 3, N'National Highway 14, Tan Phu, Dong Xoai City, Binh Phuoc', '02713881999', NULL, 35.00, 80.00, N'A centrally located hotel in Dong Xoai City, convenient for exploring Bu Lach and Ba Ra Mountain.', N'Bom Bo Hotel Dong Xoai is located at National Highway 14, Tan Phu, Dong Xoai City, Binh Phuoc, serving as an ideal stopover when traveling in Binh Phuoc. A centrally located hotel in Dong Xoai City, convenient for exploring Bu Lach and Ba Ra Mountain. The property offers 3-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://media.baobinhphuoc.com.vn/upload/news/3_2021/b5_12320005032021.jpg', 1),
(5, 'Resort', N'Anantara Mui Ne Resort', 5, N'12A Nguyen Dinh Chieu, Ham Tien, Phan Thiet, Binh Thuan', '02523741888', NULL, 160.00, 450.00, N'A 5-star beachfront resort infused with traditional Vietnamese charm along Mui Ne Beach.', N'Anantara Mui Ne Resort is located at 12A Nguyen Dinh Chieu, Ham Tien, Phan Thiet, Binh Thuan, serving as an ideal stopover when traveling in Binh Thuan. A 5-star beachfront resort infused with traditional Vietnamese charm along Mui Ne Beach. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRxa7SzvqYuT8ZjhCcm7N3DyjfMyTL3BdJUuw&s', 1),
(5, 'Resort', N'Centara Mirage Resort Mui Ne', 5, N'Huynh Thuc Khang, Mui Ne, Phan Thiet, Binh Thuan', '02522222202', NULL, 115.00, 320.00, N'A Mediterranean-inspired family resort featuring an integrated water amusement park.', N'Centara Mirage Resort Mui Ne is located at Huynh Thuc Khang, Mui Ne, Phan Thiet, Binh Thuan, serving as an ideal stopover when traveling in Binh Thuan. A Mediterranean-inspired family resort featuring an integrated water amusement park. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRxa7SzvqYuT8ZjhCcm7N3DyjfMyTL3BdJUuw&s', 1),
(6, 'Resort', N'FLC Luxury Resort Quy Nhon', 5, N'Zone 4, Nhon Ly - Cat Tien Beach, Quy Nhon City, Binh Dinh', '02566288888', NULL, 135.00, 380.00, N'A 5-star coastal resort complex near Eo Gio and Ky Co Beach.', N'FLC Luxury Resort Quy Nhon is located at Zone 4, Nhon Ly - Cat Tien Beach, Quy Nhon City, Binh Dinh, serving as an ideal stopover when traveling in Binh Dinh. A 5-star coastal resort complex near Eo Gio and Ky Co Beach. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://quynhontourist.com/wp-content/uploads/2019/01/kinh-nghiem-du-lich-quy-nhon-1-ngay-quy-nhon-tourist.jpg', 1),
(6, 'Hotel', N'Anya Premier Hotel Quy Nhon', 5, N'44 An Duong Vuong, Quy Nhon City, Binh Dinh', '02562222268', NULL, 75.00, 195.00, N'A modern 5-star hotel right along Quy Nhon''s central beachfront.', N'Anya Premier Hotel Quy Nhon is located at 44 An Duong Vuong, Quy Nhon City, Binh Dinh, serving as an ideal stopover when traveling in Binh Dinh. A modern 5-star hotel right along Quy Nhon''s central beachfront. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://quynhontourist.com/wp-content/uploads/2019/01/kinh-nghiem-du-lich-quy-nhon-1-ngay-quy-nhon-tourist.jpg', 1),
(7, 'Hotel', N'Sai Gon Bac Lieu Hotel', 3, N'2-4-6 Hoang Van Thu, Ward 3, Bac Lieu City', '02913959666', NULL, 40.00, 95.00, N'A central hotel located right next to the House of the Prince of Bac Lieu.', N'Sai Gon Bac Lieu Hotel is located at 2-4-6 Hoang Van Thu, Ward 3, Bac Lieu City, serving as an ideal stopover when traveling in Bac Lieu. A central hotel located right next to the House of the Prince of Bac Lieu. The property offers 3-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR3TOKOlNtvhExvWc2nlN8dZ6yeyH9KKd1kPw&s', 1),
(8, 'Hotel', N'Muong Thanh Grand Bac Giang Hotel', 4, N'3/2 Square, Hoang Van Thu, Bac Giang City', '02043525555', NULL, 50.00, 120.00, N'An international-standard 4-star hotel in the heart of Bac Giang City.', N'Muong Thanh Grand Bac Giang Hotel is located at 3/2 Square, Hoang Van Thu, Bac Giang City, serving as an ideal stopover when traveling in Bac Giang. An international-standard 4-star hotel in the heart of Bac Giang City. The property offers 4-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRS1BhO9oORxURb02dkvJIwVfm1Fy4TQFzJdg&s', 1),
(9, 'Resort', N'Ba Be Legend Hotel & Lodge', 3, N'Pac Ngoi Village, Nam Mau, Ba Be, Bac Kan', '02093894666', NULL, 42.00, 95.00, N'An eco-lodge offering direct panoramic views over poetic Ba Be Lake.', N'Ba Be Legend Hotel & Lodge is located at Pac Ngoi Village, Nam Mau, Ba Be, Bac Kan, serving as an ideal stopover when traveling in Bac Kan. An eco-lodge offering direct panoramic views over poetic Ba Be Lake. The property offers 3-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQrQ6YAFJJdX2oBI1bRf6xLlQoBezJNbvWUyw&s', 1),
(10, 'Hotel', N'Muong Thanh Luxury Bac Ninh Hotel', 5, N'395 Ngo Gia Tu, Tien An, Bac Ninh City', '02223665555', NULL, 65.00, 160.00, N'The premier luxury 5-star hotel in the historic Kinh Bac region.', N'Muong Thanh Luxury Bac Ninh Hotel is located at 395 Ngo Gia Tu, Tien An, Bac Ninh City, serving as an ideal stopover when traveling in Bac Ninh. The premier luxury 5-star hotel in the historic Kinh Bac region. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://owa.bestprice.vn/images/destinations/uploads/chua-phat-tich-600fc98393ec1.jpg', 1),
(11, 'Resort', N'Ben Tre Riverside Resort', 4, N'708 Nguyen Van Tu, Ward 7, Ben Tre City', '02753545454', NULL, 65.00, 150.00, N'A riverside resort along the Ham Luong River capturing the essence of Coconut Land.', N'Ben Tre Riverside Resort is located at 708 Nguyen Van Tu, Ward 7, Ben Tre City, serving as an ideal stopover when traveling in Ben Tre. A riverside resort along the Ham Luong River capturing the essence of Coconut Land. The property offers 4-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://gaohouse.vn/wp-content/uploads/2023/07/khu_du_lich_con_phung_de3cc60e04844e7da58abea32a4ddecd_grande.jpg', 1),
(12, 'Resort', N'Saigon Ban Gioc Resort', 4, N'Dam Thuy, Trung Khanh, Cao Bang', '02063828222', NULL, 60.00, 145.00, N'The only resort offering direct views of the majestic Ban Gioc Waterfall.', N'Saigon Ban Gioc Resort is located at Dam Thuy, Trung Khanh, Cao Bang, serving as an ideal stopover when traveling in Cao Bang. The only resort offering direct views of the majestic Ban Gioc Waterfall. The property offers 4-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR8q5L6WXqDFFhtORzBnJg_oAuNoZL_HOk12A&s', 1),
(12, 'Hotel', N'Muong Thanh Luxury Cao Bang', 5, N'42 Kim Dong, Hop Giang, Cao Bang City', '02063958888', NULL, 65.00, 155.00, N'A 5-star hotel conveniently located in downtown Cao Bang City.', N'Muong Thanh Luxury Cao Bang is located at 42 Kim Dong, Hop Giang, Cao Bang City, serving as an ideal stopover when traveling in Cao Bang. A 5-star hotel conveniently located in downtown Cao Bang City. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR8q5L6WXqDFFhtORzBnJg_oAuNoZL_HOk12A&s', 1),
(13, 'Hotel', N'Muong Thanh Luxury Ca Mau Hotel', 5, N'Tai Loc Urban Area, Ward 5, Ca Mau City', '02902228888', NULL, 60.00, 150.00, N'The first 5-star hotel at Vietnam''s southernmost tip.', N'Muong Thanh Luxury Ca Mau Hotel is located at Tai Loc Urban Area, Ward 5, Ca Mau City, serving as an ideal stopover when traveling in Ca Mau. The first 5-star hotel at Vietnam''s southernmost tip. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://diemdenantoan.sgtiepthi.vn/wp-content/uploads/2023/08/muicamau-9.jpg', 1),
(14, 'Resort', N'Azerai Can Tho Resort', 5, N'Con Au Islet, Hung Phu, Cai Rang, Can Tho City', '02923627888', NULL, 240.00, 580.00, N'A secluded island resort on Con Au Islet amidst the Hau River.', N'Azerai Can Tho Resort is located at Con Au Islet, Hung Phu, Cai Rang, Can Tho City, serving as an ideal stopover when traveling in Can Tho. A secluded island resort on Con Au Islet amidst the Hau River. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://vemekong.com/wp-content/uploads/2021/04/can-tho-bridge-vietnam-7a-1024x576.jpg', 1),
(14, 'Hotel', N'Sheraton Can Tho Hotel', 5, N'209 30/4 Street, Xuan Khanh, Ninh Kieu, Can Tho City', '02923761888', NULL, 95.00, 240.00, N'The tallest hotel in the Mekong Delta, offering panoramic views of Ninh Kieu Wharf.', N'Sheraton Can Tho Hotel is located at 209 30/4 Street, Xuan Khanh, Ninh Kieu, Can Tho City, serving as an ideal stopover when traveling in Can Tho. The tallest hotel in the Mekong Delta, offering panoramic views of Ninh Kieu Wharf. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://vemekong.com/wp-content/uploads/2021/04/can-tho-bridge-vietnam-7a-1024x576.jpg', 1),
(15, 'Hotel', N'Muong Thanh Grand Gia Lai Hotel', 4, N'537 Hung Vuong, Phu Dong, Pleiku City, Gia Lai', '02693658888', NULL, 50.00, 125.00, N'A 4-star hotel located right in the heart of Pleiku mountain town.', N'Muong Thanh Grand Gia Lai Hotel is located at 537 Hung Vuong, Phu Dong, Pleiku City, Gia Lai, serving as an ideal stopover when traveling in Gia Lai. A 4-star hotel located right in the heart of Pleiku mountain town. The property offers 4-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://sakos.vn/wp-content/uploads/2024/08/1-18.jpg', 1),
(16, 'Resort', N'Papiu Resort Ha Giang', 5, N'Yen Dinh Commune, Bac Me District, Ha Giang', '02193841999', NULL, 320.00, 650.00, N'An exclusive, romantic hideaway nestled amidst the Northeast mountains for couples.', N'Papiu Resort Ha Giang is located at Yen Dinh Commune, Bac Me District, Ha Giang, serving as an ideal stopover when traveling in Ha Giang. An exclusive, romantic hideaway nestled amidst the Northeast mountains for couples. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSigfgZFV4EvIXqI5SCa9MfMv9bGaePC9_0VQ&s', 1),
(16, 'Resort', N'HMong Village Resort', 4, N'Trang Kim Area, Dong Ha, Quan Ba, Ha Giang', '02193836868', NULL, 85.00, 195.00, N'A unique H''Mong ethnic cultural resort set on the Dong Van Karst Plateau.', N'HMong Village Resort is located at Trang Kim Area, Dong Ha, Quan Ba, Ha Giang, serving as an ideal stopover when traveling in Ha Giang. A unique H''Mong ethnic cultural resort set on the Dong Van Karst Plateau. The property offers 4-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSigfgZFV4EvIXqI5SCa9MfMv9bGaePC9_0VQ&s', 1),
(17, 'Hotel', N'Melia Vinpearl Phu Ly', 5, N'60 Bien Hoa, Minh Khai, Phu Ly City, Ha Nam', '02263522222', NULL, 75.00, 180.00, N'An upscale 5-star hotel convenient for visiting the Tam Chuc Pagoda complex.', N'Melia Vinpearl Phu Ly is located at 60 Bien Hoa, Minh Khai, Phu Ly City, Ha Nam, serving as an ideal stopover when traveling in Ha Nam. An upscale 5-star hotel convenient for visiting the Tam Chuc Pagoda complex. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://www.kynghidongduong.vn/images/product/img2/du-lich-chua-tam-chuc-kynghidongduong-004.jpg', 1),
(18, 'Hotel', N'Sofitel Legend Metropole Hanoi', 5, N'15 Ngo Quyen, Hoan Kiem, Hanoi', '02438266919', NULL, 280.00, 750.00, N'An iconic historical luxury hotel with over 120 years of heritage near Hoan Kiem Lake.', N'Sofitel Legend Metropole Hanoi is located at 15 Ngo Quyen, Hoan Kiem, Hanoi, serving as an ideal stopover when traveling in Hanoi. An iconic historical luxury hotel with over 120 years of heritage near Hoan Kiem Lake. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRMHx0pkR_hUf4DaJq8ywbEqYONg2J014vbnw&s', 1),
(18, 'Hotel', N'Lotte Hotel Hanoi', 5, N'54 Lieu Giai, Ba Dinh, Hanoi', '02433331000', NULL, 175.00, 420.00, N'A 5-star hotel occupying the upper floors of Lotte Center with sweeping views of Hanoi.', N'Lotte Hotel Hanoi is located at 54 Lieu Giai, Ba Dinh, Hanoi, serving as an ideal stopover when traveling in Hanoi. A 5-star hotel occupying the upper floors of Lotte Center with sweeping views of Hanoi. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRMHx0pkR_hUf4DaJq8ywbEqYONg2J014vbnw&s', 1),
(18, 'Restaurant', N'Cha Ca Thang Long Restaurant', 4, N'6B Duong Thanh, Hoan Kiem, Hanoi', '02438245115', NULL, 15.00, 45.00, N'A renowned traditional Cha Ca La Vong specialty restaurant in Hanoi''s Old Quarter.', N'Cha Ca Thang Long Restaurant is located at 6B Duong Thanh, Hoan Kiem, Hanoi, serving as an ideal stopover when traveling in Hanoi. A renowned traditional Cha Ca La Vong specialty restaurant in Hanoi''s Old Quarter. The property offers 4-star standard rooms/services along with a professional staff.', N'Air conditioning, VIP rooms, Local specialty menu, Spacious parking, Free Wi-Fi', N'Opening hours: 09:00 - 22:00 daily. Group table reservations supported in advance.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRMHx0pkR_hUf4DaJq8ywbEqYONg2J014vbnw&s', 1),
(19, 'Hotel', N'Melia Vinpearl Ha Tinh', 5, N'Ha Huy Tap - Ham Nghi Intersection, Ha Tinh City', '02393638888', NULL, 70.00, 175.00, N'An iconic 5-star hotel tower right in the center of Ha Tinh Province.', N'Melia Vinpearl Ha Tinh is located at Ha Huy Tap - Ham Nghi Intersection, Ha Tinh City, serving as an ideal stopover when traveling in Ha Tinh. An iconic 5-star hotel tower right in the center of Ha Tinh Province. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://lh5.googleusercontent.com/proxy/sF7ugItIUxhPD4gRthgCfsONGinLrN4hEqo_HzazT8C3WqdNtM-xAkxSX-huljbHsrCQLUpdXEgl5zs6Ne7fTaq__2Y', 1),
(19, 'Resort', N'Melia Vinpearl Cua Sot Beach Resort', 5, N'Thinh Loc Commune, Loc Ha District, Ha Tinh', '02393628888', NULL, 110.00, 290.00, N'A peaceful beachfront villa resort along Xuan Hai Beach.', N'Melia Vinpearl Cua Sot Beach Resort is located at Thinh Loc Commune, Loc Ha District, Ha Tinh, serving as an ideal stopover when traveling in Ha Tinh. A peaceful beachfront villa resort along Xuan Hai Beach. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://lh5.googleusercontent.com/proxy/sF7ugItIUxhPD4gRthgCfsONGinLrN4hEqo_HzazT8C3WqdNtM-xAkxSX-huljbHsrCQLUpdXEgl5zs6Ne7fTaq__2Y', 1),
(20, 'Resort', N'Mai Chau Ecolodge', 4, N'Na Chieng Village, Na Phon Commune, Mai Chau, Hoa Binh', '02183819888', NULL, 95.00, 220.00, N'An eco-resort perched on a private hill overlooking the lush Mai Chau Valley.', N'Mai Chau Ecolodge is located at Na Chieng Village, Na Phon Commune, Mai Chau, Hoa Binh, serving as an ideal stopover when traveling in Hoa Binh. An eco-resort perched on a private hill overlooking the lush Mai Chau Valley. The property offers 4-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQYz1fmShZLDoqjX0N9o-8uDiP5fvlaUGP4Ow&s', 1),
(20, 'Resort', N'Serena Resort Kim Boi', 4, N'Khai Doi, Sao Bay, Kim Boi, Hoa Binh', '02186256666', NULL, 105.00, 250.00, N'Hoa Binh''s premier natural hot mineral spring resort.', N'Serena Resort Kim Boi is located at Khai Doi, Sao Bay, Kim Boi, Hoa Binh, serving as an ideal stopover when traveling in Hoa Binh. Hoa Binh''s premier natural hot mineral spring resort. The property offers 4-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQYz1fmShZLDoqjX0N9o-8uDiP5fvlaUGP4Ow&s', 1),
(21, 'Hotel', N'Sen Hotel Pho Hien', 3, N'Nguyen Van Linh Street, Hung Yen City', '02213863666', NULL, 38.00, 85.00, N'A comfortable hotel located right in the heart of the historic Pho Hien relic area.', N'Sen Hotel Pho Hien is located at Nguyen Van Linh Street, Hung Yen City, serving as an ideal stopover when traveling in Hung Yen. A comfortable hotel located right in the heart of the historic Pho Hien relic area. The property offers 3-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://media.thanhtra.com.vn/public/data/images/0/2022/02/19/travan/pho%CC%82%CC%81-hie%CC%82%CC%81n-1.jpeg', 1),
(22, 'Hotel', N'Nam Cuong Hai Duong Hotel', 4, N'No. 1 Vo Nguyen Giap Boulevard, Hai Duong City', '02203894888', NULL, 55.00, 135.00, N'An elegant 4-star hotel at the gateway to Hai Duong City.', N'Nam Cuong Hai Duong Hotel is located at No. 1 Vo Nguyen Giap Boulevard, Hai Duong City, serving as an ideal stopover when traveling in Hai Duong. An elegant 4-star hotel at the gateway to Hai Duong City. The property offers 4-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRpzhFtGutS_W02Fr-0hiSq89Y7JzA_vKdnSA&s', 1),
(23, 'Resort', N'Flamingo Cat Ba Beach Resort', 5, N'Cat Co 1 & 2 Beaches, Cat Hai, Hai Phong', '02253888686', NULL, 125.00, 340.00, N'A 5-star resort complex overlooking Lan Ha Bay on Cat Ba Pearl Island.', N'Flamingo Cat Ba Beach Resort is located at Cat Co 1 & 2 Beaches, Cat Hai, Hai Phong, serving as an ideal stopover when traveling in Hai Phong. A 5-star resort complex overlooking Lan Ha Bay on Cat Ba Pearl Island. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://vietrapro.com/wp-content/uploads/2017/05/bai-bien-do-son-hai-phong.jpg', 1),
(23, 'Hotel', N'Mercure Hai Phong', 5, N'12 Lach Tray, Ngo Quyen, Hai Phong City', '02253240999', NULL, 85.00, 210.00, N'A modern 5-star hotel right in the center of the Port City.', N'Mercure Hai Phong is located at 12 Lach Tray, Ngo Quyen, Hai Phong City, serving as an ideal stopover when traveling in Hai Phong. A modern 5-star hotel right in the center of the Port City. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://vietrapro.com/wp-content/uploads/2017/05/bai-bien-do-son-hai-phong.jpg', 1),
(24, 'Hotel', N'Van Phat Hau Giang Hotel', 3, N'Area 4, Ward 5, Vi Thanh City, Hau Giang', '02933583999', NULL, 38.00, 90.00, N'A central hotel in Vi Thanh City, convenient for visiting Lung Ngoc Hoang Nature Reserve.', N'Van Phat Hau Giang Hotel is located at Area 4, Ward 5, Vi Thanh City, Hau Giang, serving as an ideal stopover when traveling in Hau Giang. A central hotel in Vi Thanh City, convenient for visiting Lung Ngoc Hoang Nature Reserve. The property offers 3-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRCuDRxQuW4UyoIJKAcItE_ahWHE3_moYpOXg&s', 1),
(25, 'Resort', N'Vinpearl Resort Nha Trang', 5, N'Hon Tre Island, Vinh Nguyen, Nha Trang City, Khanh Hoa', '02583598900', NULL, 150.00, 420.00, N'An Indochine-style 5-star resort along a private beach on Hon Tre Island.', N'Vinpearl Resort Nha Trang is located at Hon Tre Island, Vinh Nguyen, Nha Trang City, Khanh Hoa, serving as an ideal stopover when traveling in Khanh Hoa. An Indochine-style 5-star resort along a private beach on Hon Tre Island. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://www.uncovervietnam.com/wp-content/uploads/2021/06/bai-dai-beach-cam-ranh-vietnam.jpg', 1),
(25, 'Resort', N'Alma Resort Cam Ranh', 5, N'Bai Dai Beach, Cam Hai Dong, Cam Lam, Khanh Hoa', '02583991666', NULL, 165.00, 450.00, N'A 5-star family resort right on Bai Dai Cam Ranh with its own private water park.', N'Alma Resort Cam Ranh is located at Bai Dai Beach, Cam Hai Dong, Cam Lam, Khanh Hoa, serving as an ideal stopover when traveling in Khanh Hoa. A 5-star family resort right on Bai Dai Cam Ranh with its own private water park. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://www.uncovervietnam.com/wp-content/uploads/2021/06/bai-dai-beach-cam-ranh-vietnam.jpg', 1),
(25, 'Hotel', N'InterContinental Nha Trang', 5, N'32-34 Tran Phu, Loc Tho, Nha Trang City, Khanh Hoa', '02583887777', NULL, 135.00, 350.00, N'An international 5-star hotel situated along Nha Trang''s vibrant Tran Phu beachfront.', N'InterContinental Nha Trang is located at 32-34 Tran Phu, Loc Tho, Nha Trang City, Khanh Hoa, serving as an ideal stopover when traveling in Khanh Hoa. An international 5-star hotel situated along Nha Trang''s vibrant Tran Phu beachfront. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://www.uncovervietnam.com/wp-content/uploads/2021/06/bai-dai-beach-cam-ranh-vietnam.jpg', 1),
(26, 'Resort', N'JW Marriott Phu Quoc Emerald Bay Resort', 5, N'Khem Beach, An Thoi, Phu Quoc City, Kien Giang', '02973779999', NULL, 320.00, 850.00, N'A 5-star luxury resort masterpiece nestled along Phu Quoc''s Khem Beach.', N'JW Marriott Phu Quoc Emerald Bay Resort is located at Khem Beach, An Thoi, Phu Quoc City, Kien Giang, serving as an ideal stopover when traveling in Kien Giang. A 5-star luxury resort masterpiece nestled along Phu Quoc''s Khem Beach. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://vietnam.travel/sites/default/files/inline-images/du-lich-phu-quoc-thang-10-.jpeg', 1),
(26, 'Resort', N'Vinpearl Resort & Spa Phu Quoc', 5, N'Bai Dai Beach, Ganh Dau, Phu Quoc City, Kien Giang', '02973550550', NULL, 140.00, 380.00, N'A 5-star resort located right next to VinWonders and Grand World Phu Quoc.', N'Vinpearl Resort & Spa Phu Quoc is located at Bai Dai Beach, Ganh Dau, Phu Quoc City, Kien Giang, serving as an ideal stopover when traveling in Kien Giang. A 5-star resort located right next to VinWonders and Grand World Phu Quoc. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://vietnam.travel/sites/default/files/inline-images/du-lich-phu-quoc-thang-10-.jpeg', 1),
(26, 'Hotel', N'Sai Gon Rach Gia Hotel', 4, N'844 Nguyen Trung Truc, Rach Gia City, Kien Giang', '02973812222', NULL, 55.00, 130.00, N'A 4-star hotel in central Rach Gia, the main high-speed ferry hub to the islands.', N'Sai Gon Rach Gia Hotel is located at 844 Nguyen Trung Truc, Rach Gia City, Kien Giang, serving as an ideal stopover when traveling in Kien Giang. A 4-star hotel in central Rach Gia, the main high-speed ferry hub to the islands. The property offers 4-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://vietnam.travel/sites/default/files/inline-images/du-lich-phu-quoc-thang-10-.jpeg', 1),
(27, 'Hotel', N'Window 1 Hotel Kon Tum', 3, N'204 Tran Hung Dao, Quyet Thang, Kon Tum City', '02603915999', NULL, 38.00, 90.00, N'A central hotel near the Kon Tum Wooden Church and Kon Klor Suspension Bridge.', N'Window 1 Hotel Kon Tum is located at 204 Tran Hung Dao, Quyet Thang, Kon Tum City, serving as an ideal stopover when traveling in Kon Tum. A central hotel near the Kon Tum Wooden Church and Kon Klor Suspension Bridge. The property offers 3-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://tse1.mm.bing.net/th?id=OIP.RzH7A5ksQ9692U5WrfW10gHaFu&pid=Api&P=0&h=220', 1),
(28, 'Hotel', N'Muong Thanh Luxury Lai Chau Hotel', 5, N'113 Le Duan, Tan Phong, Lai Chau City', '02133792888', NULL, 55.00, 135.00, N'Lai Chau''s largest 5-star hotel, an ideal base for conquering Pu Ta Leng and O Quy Ho Pass.', N'Muong Thanh Luxury Lai Chau Hotel is located at 113 Le Duan, Tan Phong, Lai Chau City, serving as an ideal stopover when traveling in Lai Chau. Lai Chau''s largest 5-star hotel, an ideal base for conquering Pu Ta Leng and O Quy Ho Pass. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://www.kynghidongduong.vn/userfiles/images/Vietnam/Sapa/deo-o-quy-ho-sapa-kynghidongduong.vn%20(02).jpg', 1),
(29, 'Resort', N'Tan Lap Floating Village Resort', 3, N'National Highway 62, Tan Lap Commune, Moc Hoa, Long An', '02723968133', NULL, 45.00, 110.00, N'An eco-resort nestled right inside the cajuput forest of Tan Lap Floating Village.', N'Tan Lap Floating Village Resort is located at National Highway 62, Tan Lap Commune, Moc Hoa, Long An, serving as an ideal stopover when traveling in Long An. An eco-resort nestled right inside the cajuput forest of Tan Lap Floating Village. The property offers 3-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://disantrangan.vn/wp-content/uploads/2021/05/lang_noi_tan_lap_18-1600x1066.jpg', 1),
(30, 'Hotel', N'Hotel de la Coupole - MGallery Sapa', 5, N'No. 1 Hoang Lien, Sa Pa Town, Lao Cai', '02143629999', NULL, 185.00, 480.00, N'A 5-star French Haute Couture-inspired luxury hotel in the heart of Sa Pa town.', N'Hotel de la Coupole - MGallery Sapa is located at No. 1 Hoang Lien, Sa Pa Town, Lao Cai, serving as an ideal stopover when traveling in Lao Cai. A 5-star French Haute Couture-inspired luxury hotel in the heart of Sa Pa town. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://limtravel.vn/wp-content/uploads/2020/10/tour-leo-nui-fansipan-3-1.jpg', 1),
(30, 'Resort', N'Topas Ecolodge Sapa', 4, N'Thanh Kim, Sa Pa Town, Lao Cai', '02437151005', NULL, 240.00, 520.00, N'A hilltop eco-lodge offering sweeping views over the Muong Hoa Valley.', N'Topas Ecolodge Sapa is located at Thanh Kim, Sa Pa Town, Lao Cai, serving as an ideal stopover when traveling in Lao Cai. A hilltop eco-lodge offering sweeping views over the Muong Hoa Valley. The property offers 4-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://limtravel.vn/wp-content/uploads/2020/10/tour-leo-nui-fansipan-3-1.jpg', 1),
(31, 'Hotel', N'Dalat Palace Heritage Hotel', 5, N'No. 2 Tran Phu, Ward 3, Da Lat City, Lam Dong', '02633825444', NULL, 175.00, 450.00, N'A grand French colonial heritage hotel overlooking Da Lat''s Xuan Huong Lake.', N'Dalat Palace Heritage Hotel is located at No. 2 Tran Phu, Ward 3, Da Lat City, Lam Dong, serving as an ideal stopover when traveling in Lam Dong. A grand French colonial heritage hotel overlooking Da Lat''s Xuan Huong Lake. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://tse3.mm.bing.net/th?id=OIP.chmIO_bl-TWTEivpGFWdCAHaFj&pid=Api&P=0&h=220', 1);
GO
INSERT INTO ServiceProviders (location_id, service_type, provider_name, star_rating, address, phone, website, min_price, max_price, short_intro, detailed_description, amenities, check_in_out_policy, thumbnail_url, is_active) VALUES
(31, 'Resort', N'Ana Mandara Villas Dalat Resort & Spa', 5, N'Le Lai Street, Ward 5, Da Lat City, Lam Dong', '02633555888', NULL, 155.00, 390.00, N'A collection of restored historic French villas tucked amidst Da Lat''s pine forests.', N'Ana Mandara Villas Dalat Resort & Spa is located at Le Lai Street, Ward 5, Da Lat City, Lam Dong, serving as an ideal stopover when traveling in Lam Dong. A collection of restored historic French villas tucked amidst Da Lat''s pine forests. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://tse3.mm.bing.net/th?id=OIP.chmIO_bl-TWTEivpGFWdCAHaFj&pid=Api&P=0&h=220', 1),
(32, 'Hotel', N'Muong Thanh Luxury Lang Son Hotel', 5, N'68 Ngo Quyen, Vinh Trai, Lang Son City', '02053866668', NULL, 60.00, 145.00, N'A 5-star hotel in central Lang Son, convenient for Dong Kinh Market and Huu Nghi Border Gate.', N'Muong Thanh Luxury Lang Son Hotel is located at 68 Ngo Quyen, Vinh Trai, Lang Son City, serving as an ideal stopover when traveling in Lang Son. A 5-star hotel in central Lang Son, convenient for Dong Kinh Market and Huu Nghi Border Gate. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://cdn.vntrip.vn/cam-nang/wp-content/uploads/2017/03/Tam-Thanh.jpg', 1),
(33, 'Hotel', N'Nam Cuong Nam Dinh Hotel', 4, N'538 Tran Hung Dao, Loc Vuong, Nam Dinh City', '02283668888', NULL, 50.00, 125.00, N'A 4-star hotel in downtown Nam Dinh City, close to the historic Tran Temple.', N'Nam Cuong Nam Dinh Hotel is located at 538 Tran Hung Dao, Loc Vuong, Nam Dinh City, serving as an ideal stopover when traveling in Nam Dinh. A 4-star hotel in downtown Nam Dinh City, close to the historic Tran Temple. The property offers 4-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://photo-cms-vovworld.zadn.vn/w500/Uploaded/vovworld/yzfsm/2020_01_10/kpvn014_AXJU.jpg', 1),
(34, 'Resort', N'Melia Vinpearl Cua Hoi Beach Resort', 5, N'Binh Minh Street, Nghi Hai, Cua Lo, Nghe An', '02383968888', NULL, 105.00, 270.00, N'A luxury beachfront villa resort located right on Cua Lo Beach.', N'Melia Vinpearl Cua Hoi Beach Resort is located at Binh Minh Street, Nghi Hai, Cua Lo, Nghe An, serving as an ideal stopover when traveling in Nghe An. A luxury beachfront villa resort located right on Cua Lo Beach. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://tse3.mm.bing.net/th?id=OIP.3gHvKfVcK1kovpdqLo2OtwAAAA&pid=Api&P=0&h=220', 1),
(34, 'Hotel', N'Muong Thanh Luxury Song Lam Hotel', 5, N'13 Quang Trung, Vinh City, Nghe An', '02383737888', NULL, 65.00, 160.00, N'An international-standard 5-star hotel in the heart of Vinh City.', N'Muong Thanh Luxury Song Lam Hotel is located at 13 Quang Trung, Vinh City, Nghe An, serving as an ideal stopover when traveling in Nghe An. An international-standard 5-star hotel in the heart of Vinh City. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://tse3.mm.bing.net/th?id=OIP.3gHvKfVcK1kovpdqLo2OtwAAAA&pid=Api&P=0&h=220', 1),
(35, 'Resort', N'Emeralda Resort Ninh Binh', 5, N'Van Long Nature Reserve, Gia Van, Gia Vien, Ninh Binh', '02293658333', NULL, 115.00, 280.00, N'A Northern Vietnamese village-style eco-resort set amidst Ninh Binh''s heritage landscape.', N'Emeralda Resort Ninh Binh is located at Van Long Nature Reserve, Gia Van, Gia Vien, Ninh Binh, serving as an ideal stopover when traveling in Ninh Binh. A Northern Vietnamese village-style eco-resort set amidst Ninh Binh''s heritage landscape. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://dulichninhbinh.com.vn/mypicture/images/2020/10/Trang-An-2.jpg', 1),
(35, 'Resort', N'Tam Coc Garden Resort', 4, N'Hai Nham Hamlet, Ninh Hai, Hoa Lu, Ninh Binh', '02293623678', NULL, 145.00, 320.00, N'A boutique eco-resort nestled between lush rice paddies and Tam Coc limestone karsts.', N'Tam Coc Garden Resort is located at Hai Nham Hamlet, Ninh Hai, Hoa Lu, Ninh Binh, serving as an ideal stopover when traveling in Ninh Binh. A boutique eco-resort nestled between lush rice paddies and Tam Coc limestone karsts. The property offers 4-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://dulichninhbinh.com.vn/mypicture/images/2020/10/Trang-An-2.jpg', 1),
(36, 'Resort', N'Amanoi Resort Ninh Thuan', 5, N'Vinh Hy Village, Vinh Hai Commune, Ninh Hai, Ninh Thuan', '02593770777', NULL, 750.00, 1800.00, N'A world-class ultra-luxury resort inside Nui Chua National Park overlooking Vinh Hy Bay.', N'Amanoi Resort Ninh Thuan is located at Vinh Hy Village, Vinh Hai Commune, Ninh Hai, Ninh Thuan, serving as an ideal stopover when traveling in Ninh Thuan. A world-class ultra-luxury resort inside Nui Chua National Park overlooking Vinh Hy Bay. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://tse1.mm.bing.net/th?id=OIP.1gJ08quIQVapIDmYLV1GRgHaE7&pid=Api&P=0&h=220', 1),
(36, 'Resort', N'Aniise Villa Resort Ninh Chu', 4, N'173 Yen Ninh, Khanh Hai Town, Ninh Hai, Ninh Thuan', '02592478222', NULL, 65.00, 160.00, N'A beachfront resort on Ninh Chu Beach, convenient for exploring Vinh Hy Bay and Cham Towers.', N'Aniise Villa Resort Ninh Chu is located at 173 Yen Ninh, Khanh Hai Town, Ninh Hai, Ninh Thuan, serving as an ideal stopover when traveling in Ninh Thuan. A beachfront resort on Ninh Chu Beach, convenient for exploring Vinh Hy Bay and Cham Towers. The property offers 4-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://tse1.mm.bing.net/th?id=OIP.1gJ08quIQVapIDmYLV1GRgHaE7&pid=Api&P=0&h=220', 1),
(37, 'Resort', N'Wyndham Lynn Times Thanh Thuy', 5, N'Bao Yen, Thanh Thuy, Phu Tho', '02106279999', NULL, 95.00, 240.00, N'A 5-star Japanese-standard hot mineral spring resort complex in Thanh Thuy.', N'Wyndham Lynn Times Thanh Thuy is located at Bao Yen, Thanh Thuy, Phu Tho, serving as an ideal stopover when traveling in Phu Tho. A 5-star Japanese-standard hot mineral spring resort complex in Thanh Thuy. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://tse4.mm.bing.net/th?id=OIP.14_huh2INyBfjWTu11d8hAHaDX&pid=Api&P=0&h=220', 1),
(37, 'Hotel', N'Muong Thanh Luxury Phu Tho Hotel', 5, N'Lot CC17 Hung Vuong Square, Viet Tri City, Phu Tho', '02103616666', NULL, 60.00, 145.00, N'A 5-star hotel in downtown Viet Tri, close to the Hung Kings Temple Historical Site.', N'Muong Thanh Luxury Phu Tho Hotel is located at Lot CC17 Hung Vuong Square, Viet Tri City, Phu Tho, serving as an ideal stopover when traveling in Phu Tho. A 5-star hotel in downtown Viet Tri, close to the Hung Kings Temple Historical Site. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://tse4.mm.bing.net/th?id=OIP.14_huh2INyBfjWTu11d8hAHaDX&pid=Api&P=0&h=220', 1),
(38, 'Resort', N'Zannier Hotels Bai San Ho', 5, N'Hoa Thanh, Xuan Canh, Song Cau, Phu Yen', '02573830000', NULL, 380.00, 950.00, N'A luxury eco-resort tucked beside an unspoiled secluded bay in Phu Yen.', N'Zannier Hotels Bai San Ho is located at Hoa Thanh, Xuan Canh, Song Cau, Phu Yen, serving as an ideal stopover when traveling in Phu Yen. A luxury eco-resort tucked beside an unspoiled secluded bay in Phu Yen. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://tse4.mm.bing.net/th?id=OIP.wBFmyTIu6USelBkHI5SOBQHaE7&pid=Api&P=0&h=220', 1),
(38, 'Hotel', N'Sala Grand Tuy Hoa Hotel', 4, N'09 Doc Lap, Ward 7, Tuy Hoa City, Phu Yen', '02573686666', NULL, 60.00, 150.00, N'A coastal hotel in Tuy Hoa convenient for exploring Ganh Da Dia and Nhan Tower.', N'Sala Grand Tuy Hoa Hotel is located at 09 Doc Lap, Ward 7, Tuy Hoa City, Phu Yen, serving as an ideal stopover when traveling in Phu Yen. A coastal hotel in Tuy Hoa convenient for exploring Ganh Da Dia and Nhan Tower. The property offers 4-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://tse4.mm.bing.net/th?id=OIP.wBFmyTIu6USelBkHI5SOBQHaE7&pid=Api&P=0&h=220', 1),
(39, 'Resort', N'Sun Spa Resort Quang Binh', 5, N'My Canh, Bao Ninh, Dong Hoi City, Quang Binh', '02323842999', NULL, 95.00, 250.00, N'A 5-star resort on Bao Ninh Peninsula beside the scenic Nhat Le River.', N'Sun Spa Resort Quang Binh is located at My Canh, Bao Ninh, Dong Hoi City, Quang Binh, serving as an ideal stopover when traveling in Quang Binh. A 5-star resort on Bao Ninh Peninsula beside the scenic Nhat Le River. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://tse4.mm.bing.net/th?id=OIP.JdKfzuou2kznDok9wau7EQHaD8&pid=Api&P=0&h=220', 1),
(39, 'Resort', N'Chay Lap Farmstay & Resort', 4, N'Chay Hamlet, Phuc Trach, Bo Trach, Quang Binh', '02323678678', NULL, 75.00, 180.00, N'An eco-resort located right at the gateway to Phong Nha - Ke Bang National Park.', N'Chay Lap Farmstay & Resort is located at Chay Hamlet, Phuc Trach, Bo Trach, Quang Binh, serving as an ideal stopover when traveling in Quang Binh. An eco-resort located right at the gateway to Phong Nha - Ke Bang National Park. The property offers 4-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://tse4.mm.bing.net/th?id=OIP.JdKfzuou2kznDok9wau7EQHaD8&pid=Api&P=0&h=220', 1),
(40, 'Resort', N'Four Seasons Resort The Nam Hai', 5, N'Ha My Dong B Block, Dien Duong, Dien Ban, Quang Nam', '02353940000', NULL, 650.00, 1600.00, N'A world-renowned 5-star beachfront villa resort near Hoi An Ancient Town.', N'Four Seasons Resort The Nam Hai is located at Ha My Dong B Block, Dien Duong, Dien Ban, Quang Nam, serving as an ideal stopover when traveling in Quang Nam. A world-renowned 5-star beachfront villa resort near Hoi An Ancient Town. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'http://surl.li/tocerf', 1),
(40, 'Resort', N'Anantara Hoi An Resort', 5, N'No. 1 Pham Hong Thai, Cam Chau, Hoi An City, Quang Nam', '02353914555', NULL, 180.00, 420.00, N'A luxury riverside resort along the Thu Bon River, just minutes on foot from Hoi An Ancient Town.', N'Anantara Hoi An Resort is located at No. 1 Pham Hong Thai, Cam Chau, Hoi An City, Quang Nam, serving as an ideal stopover when traveling in Quang Nam. A luxury riverside resort along the Thu Bon River, just minutes on foot from Hoi An Ancient Town. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'http://surl.li/tocerf', 1),
(41, 'Hotel', N'Central Hotel Quang Ngai', 4, N'No. 1 Le Loi, Chanh Lo, Quang Ngai City', '02553829999', NULL, 48.00, 115.00, N'A 4-star hotel in downtown Quang Ngai, convenient for My Khe Beach and Ly Son Island.', N'Central Hotel Quang Ngai is located at No. 1 Le Loi, Chanh Lo, Quang Ngai City, serving as an ideal stopover when traveling in Quang Ngai. A 4-star hotel in downtown Quang Ngai, convenient for My Khe Beach and Ly Son Island. The property offers 4-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'http://surl.li/xvbmjs', 1),
(42, 'Resort', N'Vinpearl Resort & Spa Ha Long', 5, N'Reu Island, Bai Chay, Ha Long City, Quang Ninh', '02033857858', NULL, 135.00, 360.00, N'A 5-star resort set entirely on private Reu Island in the middle of Ha Long Bay.', N'Vinpearl Resort & Spa Ha Long is located at Reu Island, Bai Chay, Ha Long City, Quang Ninh, serving as an ideal stopover when traveling in Quang Ninh. A 5-star resort set entirely on private Reu Island in the middle of Ha Long Bay. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'http://surl.li/oadeki', 1),
(42, 'Hotel', N'Muong Thanh Luxury Quang Ninh Hotel', 5, N'Group 1, Zone 2, Bai Chay, Ha Long City, Quang Ninh', '02033646618', NULL, 75.00, 195.00, N'A 5-star hotel in the heart of Bai Chay tourist area and Sun World Ha Long.', N'Muong Thanh Luxury Quang Ninh Hotel is located at Group 1, Zone 2, Bai Chay, Ha Long City, Quang Ninh, serving as an ideal stopover when traveling in Quang Ninh. A 5-star hotel in the heart of Bai Chay tourist area and Sun World Ha Long. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'http://surl.li/oadeki', 1),
(43, 'Hotel', N'Muong Thanh Grand Quang Tri Hotel', 4, N'68 Le Duan, Ward 1, Dong Ha City, Quang Tri', '02333818888', NULL, 48.00, 115.00, N'A 4-star hotel in central Dong Ha, an ideal base for visiting Vinh Moc Tunnels and Quang Tri Citadel.', N'Muong Thanh Grand Quang Tri Hotel is located at 68 Le Duan, Ward 1, Dong Ha City, Quang Tri, serving as an ideal stopover when traveling in Quang Tri. A 4-star hotel in central Dong Ha, an ideal base for visiting Vinh Moc Tunnels and Quang Tri Citadel. The property offers 4-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'http://surl.li/mebyuu', 1),
(44, 'Hotel', N'Thien An Hotel Soc Trang', 3, N'593 Tran Hung Dao, Ward 3, Soc Trang City', '02993621666', NULL, 35.00, 85.00, N'A comfortable hotel in central Soc Trang near the Bat Pagoda and Som Rong Pagoda.', N'Thien An Hotel Soc Trang is located at 593 Tran Hung Dao, Ward 3, Soc Trang City, serving as an ideal stopover when traveling in Soc Trang. A comfortable hotel in central Soc Trang near the Bat Pagoda and Som Rong Pagoda. The property offers 3-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'http://surl.li/sgckjk', 1),
(45, 'Resort', N'Moc Chau Island - The Bullet Hotel', 5, N'Muong Sang Commune, Moc Chau Town, Son La', '02123566888', NULL, 110.00, 260.00, N'A unique resort complex beside Bach Long Glass Bridge on the Moc Chau Plateau.', N'Moc Chau Island - The Bullet Hotel is located at Muong Sang Commune, Moc Chau Town, Son La, serving as an ideal stopover when traveling in Son La. A unique resort complex beside Bach Long Glass Bridge on the Moc Chau Plateau. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'http://surl.li/dzxuss', 1),
(46, 'Hotel', N'The Reverie Saigon', 5, N'22-36 Nguyen Hue, Ben Nghe, District 1, Ho Chi Minh City', '02838236688', NULL, 290.00, 780.00, N'An ultra-luxury 5-star hotel right on Nguyen Hue Walking Street in downtown District 1.', N'The Reverie Saigon is located at 22-36 Nguyen Hue, Ben Nghe, District 1, Ho Chi Minh City, serving as an ideal stopover when traveling in Ho Chi Minh City. An ultra-luxury 5-star hotel right on Nguyen Hue Walking Street in downtown District 1. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'http://surl.li/xyzzzd', 1),
(46, 'Hotel', N'Rex Hotel Saigon', 5, N'141 Nguyen Hue, Ben Nghe, District 1, Ho Chi Minh City', '02838292185', NULL, 145.00, 360.00, N'A historic landmark hotel in central District 1 near Ben Thanh Market and Independence Palace.', N'Rex Hotel Saigon is located at 141 Nguyen Hue, Ben Nghe, District 1, Ho Chi Minh City, serving as an ideal stopover when traveling in Ho Chi Minh City. A historic landmark hotel in central District 1 near Ben Thanh Market and Independence Palace. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'http://surl.li/xyzzzd', 1),
(46, 'Restaurant', N'Cuc Gach Quan Restaurant', 4, N'10 Dang Tat, Tan Dinh, District 1, Ho Chi Minh City', '02838480144', NULL, 18.00, 55.00, N'A celebrated traditional Vietnamese restaurant set in a nostalgic Indochine architectural space.', N'Cuc Gach Quan Restaurant is located at 10 Dang Tat, Tan Dinh, District 1, Ho Chi Minh City, serving as an ideal stopover when traveling in Ho Chi Minh City. A celebrated traditional Vietnamese restaurant set in a nostalgic Indochine architectural space. The property offers 4-star standard rooms/services along with a professional staff.', N'Air conditioning, VIP rooms, Local specialty menu, Spacious parking, Free Wi-Fi', N'Opening hours: 09:00 - 22:00 daily. Group table reservations supported in advance.', 'http://surl.li/xyzzzd', 1),
(47, 'Resort', N'FLC Luxury Resort Samson', 5, N'Ho Xuan Huong Street, Quang Cu, Sam Son City, Thanh Hoa', '02378788888', NULL, 115.00, 310.00, N'The largest 5-star coastal resort complex in Thanh Hoa Province.', N'FLC Luxury Resort Samson is located at Ho Xuan Huong Street, Quang Cu, Sam Son City, Thanh Hoa, serving as an ideal stopover when traveling in Thanh Hoa. The largest 5-star coastal resort complex in Thanh Hoa Province. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'http://surl.li/fpkeqm', 1),
(47, 'Resort', N'Pu Luong Retreat', 4, N'Don Village, Thanh Lam, Ba Thuoc, Thanh Hoa', '02438239988', NULL, 85.00, 195.00, N'An eco-retreat offering panoramic views over the terraced rice valleys of Pu Luong.', N'Pu Luong Retreat is located at Don Village, Thanh Lam, Ba Thuoc, Thanh Hoa, serving as an ideal stopover when traveling in Thanh Hoa. An eco-retreat offering panoramic views over the terraced rice valleys of Pu Luong. The property offers 4-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'http://surl.li/fpkeqm', 1),
(48, 'Hotel', N'Petro Thai Binh Hotel', 4, N'458 Ly Bon, De Tham, Thai Binh City', '02273642666', NULL, 45.00, 110.00, N'An international-standard 4-star hotel right in downtown Thai Binh City.', N'Petro Thai Binh Hotel is located at 458 Ly Bon, De Tham, Thai Binh City, serving as an ideal stopover when traveling in Thai Binh. An international-standard 4-star hotel right in downtown Thai Binh City. The property offers 4-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'http://surl.li/ivqjww', 1),
(49, 'Hotel', N'May Plaza Hotel Thai Nguyen', 4, N'668 Phan Dinh Phung, Dong Quang, Thai Nguyen City', '02083843888', NULL, 48.00, 120.00, N'A modern 4-star hotel convenient for exploring Nui Coc Lake and Tan Cuong Tea Hills.', N'May Plaza Hotel Thai Nguyen is located at 668 Phan Dinh Phung, Dong Quang, Thai Nguyen City, serving as an ideal stopover when traveling in Thai Nguyen. A modern 4-star hotel convenient for exploring Nui Coc Lake and Tan Cuong Tea Hills. The property offers 4-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'http://surl.li/uizspq', 1),
(50, 'Resort', N'Banyan Tree Lang Co', 5, N'Cu Du, Loc Vinh, Phu Loc, Thua Thien Hue', '02343695888', NULL, 420.00, 1100.00, N'A 5-star private pool villa resort overlooking scenic Lang Co Bay.', N'Banyan Tree Lang Co is located at Cu Du, Loc Vinh, Phu Loc, Thua Thien Hue, serving as an ideal stopover when traveling in Thua Thien Hue. A 5-star private pool villa resort overlooking scenic Lang Co Bay. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'http://surl.li/hwchra', 1),
(50, 'Hotel', N'Azerai La Residence Hue', 5, N'No. 5 Le Loi, Vinh Ninh, Hue City, Thua Thien Hue', '02343837475', NULL, 195.00, 460.00, N'An Art Deco heritage hotel on the banks of the Perfume River facing the Hue Imperial Citadel.', N'Azerai La Residence Hue is located at No. 5 Le Loi, Vinh Ninh, Hue City, Thua Thien Hue, serving as an ideal stopover when traveling in Thua Thien Hue. An Art Deco heritage hotel on the banks of the Perfume River facing the Hue Imperial Citadel. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'http://surl.li/hwchra', 1),
(51, 'Resort', N'Mekong Riverside Boutique Resort & Spa', 4, N'Hoa Hung, Cai Be, Tien Giang', '02733924466', NULL, 75.00, 175.00, N'A riverside orchard eco-resort along the Tien River in Cai Be.', N'Mekong Riverside Boutique Resort & Spa is located at Hoa Hung, Cai Be, Tien Giang, serving as an ideal stopover when traveling in Tien Giang. A riverside orchard eco-resort along the Tien River in Cai Be. The property offers 4-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'http://surl.li/rvmwpj', 1),
(52, 'Hotel', N'Cuu Long Hotel Tra Vinh', 3, N'999 Nguyen Thi Minh Khai, Ward 7, Tra Vinh City', '02943862615', NULL, 35.00, 80.00, N'A central hotel in Tra Vinh City convenient for visiting Ba Om Pond and Hang Pagoda.', N'Cuu Long Hotel Tra Vinh is located at 999 Nguyen Thi Minh Khai, Ward 7, Tra Vinh City, serving as an ideal stopover when traveling in Tra Vinh. A central hotel in Tra Vinh City convenient for visiting Ba Om Pond and Hang Pagoda. The property offers 3-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRDwAYvrczPEgIMA3BxZk7FuuDVdr_85Y0Sbg&s', 1),
(53, 'Resort', N'Flamingo Heritage Tan Trao City', 4, N'Tan Trao Commune, Son Duong, Tuyen Quang', '02073888666', NULL, 75.00, 180.00, N'A cultural and hot-spring resort connecting Tan Trao Historical Site and Na Hang Lake.', N'Flamingo Heritage Tan Trao City is located at Tan Trao Commune, Son Duong, Tuyen Quang, serving as an ideal stopover when traveling in Tuyen Quang. A cultural and hot-spring resort connecting Tan Trao Historical Site and Na Hang Lake. The property offers 4-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://mia.vn/media/uploads/blog-du-lich/thac-ban-ba-04-1699834746.jpeg', 1),
(54, 'Hotel', N'Melia Vinpearl Tay Ninh', 5, N'90 Le Duan, Ward 3, Tay Ninh City', '02763728888', NULL, 75.00, 185.00, N'Tay Ninh''s tallest 5-star hotel featuring direct views toward Ba Den Mountain.', N'Melia Vinpearl Tay Ninh is located at 90 Le Duan, Ward 3, Tay Ninh City, serving as an ideal stopover when traveling in Tay Ninh. Tay Ninh''s tallest 5-star hotel featuring direct views toward Ba Den Mountain. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'http://surl.li/zaoqyj', 1),
(55, 'Resort', N'Coco Riverside Lodge', 3, N'Trung Nghia, Vung Liem, Vinh Long', '02703970233', NULL, 55.00, 130.00, N'An eco-lodge along the Mang Thit River steeped in Vinh Long''s riverine orchard culture.', N'Coco Riverside Lodge is located at Trung Nghia, Vung Liem, Vinh Long, serving as an ideal stopover when traveling in Vinh Long. An eco-lodge along the Mang Thit River steeped in Vinh Long''s riverine orchard culture. The property offers 3-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSo8bVAfvIhdi7Rohc1LwF3awMwhDQ6U-yUKw&s', 1),
(56, 'Resort', N'Flamingo Dai Lai Resort', 5, N'Ngoc Thanh, Phuc Yen City, Vinh Phuc', '02113888686', NULL, 120.00, 340.00, N'A pine-forest eco-resort beside Dai Lai Lake, just 45 minutes from Hanoi.', N'Flamingo Dai Lai Resort is located at Ngoc Thanh, Phuc Yen City, Vinh Phuc, serving as an ideal stopover when traveling in Vinh Phuc. A pine-forest eco-resort beside Dai Lai Lake, just 45 minutes from Hanoi. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRprv_3BsUfM_Bu9DQrCo3VUSDatb5a73--PQ&s', 1),
(56, 'Resort', N'Venus Hotel Tam Dao', 4, N'Zone 1, Tam Dao Town, Vinh Phuc', '02113824888', NULL, 75.00, 185.00, N'A European-style boutique hotel nestled in the misty mountain town of Tam Dao.', N'Venus Hotel Tam Dao is located at Zone 1, Tam Dao Town, Vinh Phuc, serving as an ideal stopover when traveling in Vinh Phuc. A European-style boutique hotel nestled in the misty mountain town of Tam Dao. The property offers 4-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRprv_3BsUfM_Bu9DQrCo3VUSDatb5a73--PQ&s', 1),
(57, 'Resort', N'Garrya Mu Cang Chai Resort', 5, N'Pung Luong, Mu Cang Chai, Yen Bai', '02163878999', NULL, 165.00, 390.00, N'A 5-star resort showcasing unique bamboo architecture amidst Mu Cang Chai''s terraced rice fields.', N'Garrya Mu Cang Chai Resort is located at Pung Luong, Mu Cang Chai, Yen Bai, serving as an ideal stopover when traveling in Yen Bai. A 5-star resort showcasing unique bamboo architecture amidst Mu Cang Chai''s terraced rice fields. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRK66m6GnUSJ7OdjdD2BIgcEkNxillIq3zJeg&s', 1),
(58, 'Hotel', N'Muong Thanh Grand Dien Bien Phu Hotel', 4, N'514 Vo Nguyen Giap, Him Lam, Dien Bien Phu City', '02153810043', NULL, 52.00, 130.00, N'A 4-star hotel in central Dien Bien Phu near A1 Hill and the Victory Museum.', N'Muong Thanh Grand Dien Bien Phu Hotel is located at 514 Vo Nguyen Giap, Him Lam, Dien Bien Phu City, serving as an ideal stopover when traveling in Dien Bien. A 4-star hotel in central Dien Bien Phu near A1 Hill and the Victory Museum. The property offers 4-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://dienbientv.vn/dataimages/201907/original/images2790806_29.jpg', 1),
(59, 'Resort', N'InterContinental Danang Sun Peninsula Resort', 5, N'Bai Bac, Son Tra Peninsula, Da Nang City', '02363938888', NULL, 480.00, 1350.00, N'A world-class 5-star luxury resort secluded on the Son Tra Peninsula.', N'InterContinental Danang Sun Peninsula Resort is located at Bai Bac, Son Tra Peninsula, Da Nang City, serving as an ideal stopover when traveling in Da Nang. A world-class 5-star luxury resort secluded on the Son Tra Peninsula. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTM6kdP5kHtS7vvCKTyaUeiWlHxo7LRW9HAeg&s', 1),
(59, 'Hotel', N'Novotel Danang Premier Han River', 5, N'36 Bach Dang, Hai Chau, Da Nang City', '02363929999', NULL, 115.00, 290.00, N'A 5-star riverside hotel along the Han River overlooking the Dragon Bridge.', N'Novotel Danang Premier Han River is located at 36 Bach Dang, Hai Chau, Da Nang City, serving as an ideal stopover when traveling in Da Nang. A 5-star riverside hotel along the Han River overlooking the Dragon Bridge. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTM6kdP5kHtS7vvCKTyaUeiWlHxo7LRW9HAeg&s', 1),
(59, 'Resort', N'Furama Resort Danang', 5, N'103-105 Vo Nguyen Giap, Ngu Hanh Son, Da Nang City', '02363847888', NULL, 165.00, 420.00, N'A renowned culinary and heritage beach resort on Da Nang''s My Khe Beach.', N'Furama Resort Danang is located at 103-105 Vo Nguyen Giap, Ngu Hanh Son, Da Nang City, serving as an ideal stopover when traveling in Da Nang. A renowned culinary and heritage beach resort on Da Nang''s My Khe Beach. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTM6kdP5kHtS7vvCKTyaUeiWlHxo7LRW9HAeg&s', 1),
(60, 'Resort', N'Lak Tented Camp', 4, N'Yang Tao, Lak District, Dak Lak', '02626255552', NULL, 110.00, 240.00, N'A luxury glamping tented camp beside poetic Lak Lake near Buon Ma Thuot.', N'Lak Tented Camp is located at Yang Tao, Lak District, Dak Lak, serving as an ideal stopover when traveling in Dak Lak. A luxury glamping tented camp beside poetic Lak Lake near Buon Ma Thuot. The property offers 4-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://cdn.tgdd.vn/Files/2023/09/28/1549550/du-lich-buon-don-dak-lak-7-dia-diem-khong-the-bo-lo-202309282152153920.jpg', 1),
(60, 'Hotel', N'Muong Thanh Luxury Buon Ma Thuot Hotel', 5, N'81 Nguyen Tat Thanh, Tan An, Buon Ma Thuot City, Dak Lak', '02623961555', NULL, 60.00, 150.00, N'A 5-star hotel right in the heart of Buon Ma Thuot, Vietnam''s coffee capital.', N'Muong Thanh Luxury Buon Ma Thuot Hotel is located at 81 Nguyen Tat Thanh, Tan An, Buon Ma Thuot City, Dak Lak, serving as an ideal stopover when traveling in Dak Lak. A 5-star hotel right in the heart of Buon Ma Thuot, Vietnam''s coffee capital. The property offers 5-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://cdn.tgdd.vn/Files/2023/09/28/1549550/du-lich-buon-don-dak-lak-7-dia-diem-khong-the-bo-lo-202309282152153920.jpg', 1),
(61, 'Resort', N'Ta Dung Topview Homestay & Resort', 3, N'Dak Som, Dak Glong District, Dak Nong', '02613606888', NULL, 48.00, 115.00, N'A cloud-hunting lodge overlooking Ta Dung Lake, known as the ''Ha Long Bay of the Central Highlands''.', N'Ta Dung Topview Homestay & Resort is located at Dak Som, Dak Glong District, Dak Nong, serving as an ideal stopover when traveling in Dak Nong. A cloud-hunting lodge overlooking Ta Dung Lake, known as the ''Ha Long Bay of the Central Highlands''. The property offers 3-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://vcdn1-dulich.vnecdn.net/2023/09/18/thac-lieng-nung-ha-the-bao-169-4064-1297-1695029127.jpg?w=1200&h=0&q=100&dpr=1&fit=crop&s=PEGSVxss36taUtg2gGqjxA', 1),
(62, 'Resort', N'Cat Tien Jungle Lodge', 4, N'Hamlet 4, Nam Cat Tien Commune, Tan Phu, Dong Nai', '02513664888', NULL, 85.00, 195.00, N'An eco-lodge situated right on the edge of Cat Tien National Park.', N'Cat Tien Jungle Lodge is located at Hamlet 4, Nam Cat Tien Commune, Tan Phu, Dong Nai, serving as an ideal stopover when traveling in Dong Nai. An eco-lodge situated right on the edge of Cat Tien National Park. The property offers 4-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://cattiennationalpark.com.vn/wp-content/uploads/2023/03/word-image-6772-3-768x512.jpeg', 1),
(63, 'Hotel', N'Sao Mai Hotel Cao Lanh', 3, N'178 Nguyen Hue, Ward 2, Cao Lanh City, Dong Thap', '02773873666', NULL, 38.00, 90.00, N'A central hotel in Cao Lanh convenient for visiting Sa Dec Flower Village and Tram Chim National Park.', N'Sao Mai Hotel Cao Lanh is located at 178 Nguyen Hue, Ward 2, Cao Lanh City, Dong Thap, serving as an ideal stopover when traveling in Dong Thap. A central hotel in Cao Lanh convenient for visiting Sa Dec Flower Village and Tram Chim National Park. The property offers 3-star standard rooms/services along with a professional staff.', N'High-speed Wi-Fi, Breakfast buffet, 24/7 Reception, Tour & shuttle booking service, Free parking, Swimming pool, Restaurant, Gym & Spa', N'Check-in from 14:00 | Check-out before 12:00. Free cancellation up to 48 hours in advance.', 'https://tainguyenvamoitruong.vn/images/news/lg-danh-gia-tac-dong-cua-nguoi-dan-den-khu-vuc-vuon-quoc-gia-tram-chim-tai-xa-phu-tho-phu-duc-huyen-tam-nong-tinh-dong-thap_566.jpg', 1);
GO

-- 6. HOTEL ROOM TYPES / RESTAURANT TABLES DATA (ServiceItems)
INSERT INTO ServiceItems (provider_id, item_name, description, capacity, base_price, total_quantity, image_url, is_active) VALUES
(1, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 85.00, 18, 'https://s.net.vn/PSFP', 1),
(1, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 142.75, 8, 'https://s.net.vn/PSFP', 1),
(2, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 95.00, 18, 'https://s.net.vn/PSFP', 1),
(2, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 158.25, 8, 'https://s.net.vn/PSFP', 1),
(3, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 145.00, 18, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQK5hQDfkci2z3IWc-qBxtVU6KPcIMwYRc7lQ&s', 1),
(3, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 296.25, 8, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQK5hQDfkci2z3IWc-qBxtVU6KPcIMwYRc7lQ&s', 1),
(4, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 110.00, 18, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQK5hQDfkci2z3IWc-qBxtVU6KPcIMwYRc7lQ&s', 1),
(4, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 209.00, 8, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQK5hQDfkci2z3IWc-qBxtVU6KPcIMwYRc7lQ&s', 1),
(5, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 550.00, 18, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQK5hQDfkci2z3IWc-qBxtVU6KPcIMwYRc7lQ&s', 1),
(5, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 907.50, 8, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQK5hQDfkci2z3IWc-qBxtVU6KPcIMwYRc7lQ&s', 1),
(6, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 55.00, 18, 'https://bizweb.dktcdn.net/100/405/413/articles/ngoi-chua-tay-tang-thu-dau-mot-binh-duong.jpg?v=1695654021547', 1),
(6, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 96.25, 8, 'https://bizweb.dktcdn.net/100/405/413/articles/ngoi-chua-tay-tang-thu-dau-mot-binh-duong.jpg?v=1695654021547', 1),
(7, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 220.00, 18, 'https://bizweb.dktcdn.net/100/405/413/articles/ngoi-chua-tay-tang-thu-dau-mot-binh-duong.jpg?v=1695654021547', 1),
(7, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 363.00, 8, 'https://bizweb.dktcdn.net/100/405/413/articles/ngoi-chua-tay-tang-thu-dau-mot-binh-duong.jpg?v=1695654021547', 1),
(8, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 35.00, 18, 'https://media.baobinhphuoc.com.vn/upload/news/3_2021/b5_12320005032021.jpg', 1),
(8, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 59.75, 8, 'https://media.baobinhphuoc.com.vn/upload/news/3_2021/b5_12320005032021.jpg', 1),
(9, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 160.00, 18, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRxa7SzvqYuT8ZjhCcm7N3DyjfMyTL3BdJUuw&s', 1),
(9, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 319.50, 8, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRxa7SzvqYuT8ZjhCcm7N3DyjfMyTL3BdJUuw&s', 1),
(10, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 115.00, 18, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRxa7SzvqYuT8ZjhCcm7N3DyjfMyTL3BdJUuw&s', 1),
(10, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 227.75, 8, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRxa7SzvqYuT8ZjhCcm7N3DyjfMyTL3BdJUuw&s', 1),
(11, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 135.00, 18, 'https://quynhontourist.com/wp-content/uploads/2019/01/kinh-nghiem-du-lich-quy-nhon-1-ngay-quy-nhon-tourist.jpg', 1),
(11, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 269.75, 8, 'https://quynhontourist.com/wp-content/uploads/2019/01/kinh-nghiem-du-lich-quy-nhon-1-ngay-quy-nhon-tourist.jpg', 1),
(12, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 75.00, 18, 'https://quynhontourist.com/wp-content/uploads/2019/01/kinh-nghiem-du-lich-quy-nhon-1-ngay-quy-nhon-tourist.jpg', 1),
(12, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 141.00, 8, 'https://quynhontourist.com/wp-content/uploads/2019/01/kinh-nghiem-du-lich-quy-nhon-1-ngay-quy-nhon-tourist.jpg', 1),
(13, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 40.00, 18, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR3TOKOlNtvhExvWc2nlN8dZ6yeyH9KKd1kPw&s', 1),
(13, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 70.25, 8, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR3TOKOlNtvhExvWc2nlN8dZ6yeyH9KKd1kPw&s', 1),
(14, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 50.00, 18, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRS1BhO9oORxURb02dkvJIwVfm1Fy4TQFzJdg&s', 1),
(14, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 88.50, 8, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRS1BhO9oORxURb02dkvJIwVfm1Fy4TQFzJdg&s', 1),
(15, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 42.00, 18, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQrQ6YAFJJdX2oBI1bRf6xLlQoBezJNbvWUyw&s', 1),
(15, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 71.15, 8, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQrQ6YAFJJdX2oBI1bRf6xLlQoBezJNbvWUyw&s', 1),
(16, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 65.00, 18, 'https://owa.bestprice.vn/images/destinations/uploads/chua-phat-tich-600fc98393ec1.jpg', 1),
(16, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 117.25, 8, 'https://owa.bestprice.vn/images/destinations/uploads/chua-phat-tich-600fc98393ec1.jpg', 1),
(17, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 65.00, 18, 'https://gaohouse.vn/wp-content/uploads/2023/07/khu_du_lich_con_phung_de3cc60e04844e7da58abea32a4ddecd_grande.jpg', 1),
(17, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 111.75, 8, 'https://gaohouse.vn/wp-content/uploads/2023/07/khu_du_lich_con_phung_de3cc60e04844e7da58abea32a4ddecd_grande.jpg', 1),
(18, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 60.00, 18, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR8q5L6WXqDFFhtORzBnJg_oAuNoZL_HOk12A&s', 1),
(18, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 106.75, 8, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR8q5L6WXqDFFhtORzBnJg_oAuNoZL_HOk12A&s', 1),
(19, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 65.00, 18, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR8q5L6WXqDFFhtORzBnJg_oAuNoZL_HOk12A&s', 1),
(19, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 114.50, 8, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR8q5L6WXqDFFhtORzBnJg_oAuNoZL_HOk12A&s', 1),
(20, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 60.00, 18, 'https://diemdenantoan.sgtiepthi.vn/wp-content/uploads/2023/08/muicamau-9.jpg', 1),
(20, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 109.50, 8, 'https://diemdenantoan.sgtiepthi.vn/wp-content/uploads/2023/08/muicamau-9.jpg', 1),
(21, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 240.00, 18, 'https://vemekong.com/wp-content/uploads/2021/04/can-tho-bridge-vietnam-7a-1024x576.jpg', 1),
(21, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 427.00, 8, 'https://vemekong.com/wp-content/uploads/2021/04/can-tho-bridge-vietnam-7a-1024x576.jpg', 1),
(22, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 95.00, 18, 'https://vemekong.com/wp-content/uploads/2021/04/can-tho-bridge-vietnam-7a-1024x576.jpg', 1),
(22, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 174.75, 8, 'https://vemekong.com/wp-content/uploads/2021/04/can-tho-bridge-vietnam-7a-1024x576.jpg', 1),
(23, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 50.00, 18, 'https://sakos.vn/wp-content/uploads/2024/08/1-18.jpg', 1),
(23, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 91.25, 8, 'https://sakos.vn/wp-content/uploads/2024/08/1-18.jpg', 1),
(24, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 320.00, 18, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSigfgZFV4EvIXqI5SCa9MfMv9bGaePC9_0VQ&s', 1),
(24, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 501.50, 8, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSigfgZFV4EvIXqI5SCa9MfMv9bGaePC9_0VQ&s', 1),
(25, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 85.00, 18, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSigfgZFV4EvIXqI5SCa9MfMv9bGaePC9_0VQ&s', 1),
(25, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 145.50, 8, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSigfgZFV4EvIXqI5SCa9MfMv9bGaePC9_0VQ&s', 1);
GO
INSERT INTO ServiceItems (provider_id, item_name, description, capacity, base_price, total_quantity, image_url, is_active) VALUES
(26, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 75.00, 18, 'https://www.kynghidongduong.vn/images/product/img2/du-lich-chua-tam-chuc-kynghidongduong-004.jpg', 1),
(26, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 132.75, 8, 'https://www.kynghidongduong.vn/images/product/img2/du-lich-chua-tam-chuc-kynghidongduong-004.jpg', 1),
(27, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 280.00, 18, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRMHx0pkR_hUf4DaJq8ywbEqYONg2J014vbnw&s', 1),
(27, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 538.50, 8, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRMHx0pkR_hUf4DaJq8ywbEqYONg2J014vbnw&s', 1),
(28, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 175.00, 18, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRMHx0pkR_hUf4DaJq8ywbEqYONg2J014vbnw&s', 1),
(28, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 309.75, 8, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRMHx0pkR_hUf4DaJq8ywbEqYONg2J014vbnw&s', 1),
(29, N'Standard Local Specialty Table (2-4 Guests)', N'5-course regional specialty set menu served with herbal tea', 4, 15.00, 15, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRMHx0pkR_hUf4DaJq8ywbEqYONg2J014vbnw&s', 1),
(29, N'VIP Family & Group Dining Room (8-10 Guests)', N'Luxurious private space with a premium 8-course seafood/specialty menu', 10, 45.00, 6, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRMHx0pkR_hUf4DaJq8ywbEqYONg2J014vbnw&s', 1),
(30, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 70.00, 18, 'https://lh5.googleusercontent.com/proxy/sF7ugItIUxhPD4gRthgCfsONGinLrN4hEqo_HzazT8C3WqdNtM-xAkxSX-huljbHsrCQLUpdXEgl5zs6Ne7fTaq__2Y', 1),
(30, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 127.75, 8, 'https://lh5.googleusercontent.com/proxy/sF7ugItIUxhPD4gRthgCfsONGinLrN4hEqo_HzazT8C3WqdNtM-xAkxSX-huljbHsrCQLUpdXEgl5zs6Ne7fTaq__2Y', 1),
(31, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 110.00, 18, 'https://lh5.googleusercontent.com/proxy/sF7ugItIUxhPD4gRthgCfsONGinLrN4hEqo_HzazT8C3WqdNtM-xAkxSX-huljbHsrCQLUpdXEgl5zs6Ne7fTaq__2Y', 1),
(31, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 209.00, 8, 'https://lh5.googleusercontent.com/proxy/sF7ugItIUxhPD4gRthgCfsONGinLrN4hEqo_HzazT8C3WqdNtM-xAkxSX-huljbHsrCQLUpdXEgl5zs6Ne7fTaq__2Y', 1),
(32, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 95.00, 18, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQYz1fmShZLDoqjX0N9o-8uDiP5fvlaUGP4Ow&s', 1),
(32, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 163.75, 8, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQYz1fmShZLDoqjX0N9o-8uDiP5fvlaUGP4Ow&s', 1),
(33, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 105.00, 18, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQYz1fmShZLDoqjX0N9o-8uDiP5fvlaUGP4Ow&s', 1),
(33, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 184.75, 8, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQYz1fmShZLDoqjX0N9o-8uDiP5fvlaUGP4Ow&s', 1),
(34, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 38.00, 18, 'https://media.thanhtra.com.vn/public/data/images/0/2022/02/19/travan/pho%CC%82%CC%81-hie%CC%82%CC%81n-1.jpeg', 1),
(34, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 63.85, 8, 'https://media.thanhtra.com.vn/public/data/images/0/2022/02/19/travan/pho%CC%82%CC%81-hie%CC%82%CC%81n-1.jpeg', 1),
(35, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 55.00, 18, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRpzhFtGutS_W02Fr-0hiSq89Y7JzA_vKdnSA&s', 1),
(35, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 99.00, 8, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRpzhFtGutS_W02Fr-0hiSq89Y7JzA_vKdnSA&s', 1),
(36, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 125.00, 18, 'https://vietrapro.com/wp-content/uploads/2017/05/bai-bien-do-son-hai-phong.jpg', 1),
(36, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 243.25, 8, 'https://vietrapro.com/wp-content/uploads/2017/05/bai-bien-do-son-hai-phong.jpg', 1),
(37, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 85.00, 18, 'https://vietrapro.com/wp-content/uploads/2017/05/bai-bien-do-son-hai-phong.jpg', 1),
(37, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 153.75, 8, 'https://vietrapro.com/wp-content/uploads/2017/05/bai-bien-do-son-hai-phong.jpg', 1),
(38, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 38.00, 18, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRCuDRxQuW4UyoIJKAcItE_ahWHE3_moYpOXg&s', 1),
(38, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 66.60, 8, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRCuDRxQuW4UyoIJKAcItE_ahWHE3_moYpOXg&s', 1),
(39, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 150.00, 18, 'https://www.uncovervietnam.com/wp-content/uploads/2021/06/bai-dai-beach-cam-ranh-vietnam.jpg', 1),
(39, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 298.50, 8, 'https://www.uncovervietnam.com/wp-content/uploads/2021/06/bai-dai-beach-cam-ranh-vietnam.jpg', 1),
(40, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 165.00, 18, 'https://www.uncovervietnam.com/wp-content/uploads/2021/06/bai-dai-beach-cam-ranh-vietnam.jpg', 1),
(40, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 321.75, 8, 'https://www.uncovervietnam.com/wp-content/uploads/2021/06/bai-dai-beach-cam-ranh-vietnam.jpg', 1),
(41, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 135.00, 18, 'https://www.uncovervietnam.com/wp-content/uploads/2021/06/bai-dai-beach-cam-ranh-vietnam.jpg', 1),
(41, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 253.25, 8, 'https://www.uncovervietnam.com/wp-content/uploads/2021/06/bai-dai-beach-cam-ranh-vietnam.jpg', 1),
(42, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 320.00, 18, 'https://vietnam.travel/sites/default/files/inline-images/du-lich-phu-quoc-thang-10-.jpeg', 1),
(42, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 611.50, 8, 'https://vietnam.travel/sites/default/files/inline-images/du-lich-phu-quoc-thang-10-.jpeg', 1),
(43, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 140.00, 18, 'https://vietnam.travel/sites/default/files/inline-images/du-lich-phu-quoc-thang-10-.jpeg', 1),
(43, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 272.00, 8, 'https://vietnam.travel/sites/default/files/inline-images/du-lich-phu-quoc-thang-10-.jpeg', 1),
(44, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 55.00, 18, 'https://vietnam.travel/sites/default/files/inline-images/du-lich-phu-quoc-thang-10-.jpeg', 1),
(44, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 96.25, 8, 'https://vietnam.travel/sites/default/files/inline-images/du-lich-phu-quoc-thang-10-.jpeg', 1),
(45, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 38.00, 18, 'https://tse1.mm.bing.net/th?id=OIP.RzH7A5ksQ9692U5WrfW10gHaFu&pid=Api&P=0&h=220', 1),
(45, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 66.60, 8, 'https://tse1.mm.bing.net/th?id=OIP.RzH7A5ksQ9692U5WrfW10gHaFu&pid=Api&P=0&h=220', 1),
(46, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 55.00, 18, 'https://www.kynghidongduong.vn/userfiles/images/Vietnam/Sapa/deo-o-quy-ho-sapa-kynghidongduong.vn%20(02).jpg', 1),
(46, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 99.00, 8, 'https://www.kynghidongduong.vn/userfiles/images/Vietnam/Sapa/deo-o-quy-ho-sapa-kynghidongduong.vn%20(02).jpg', 1),
(47, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 45.00, 18, 'https://disantrangan.vn/wp-content/uploads/2021/05/lang_noi_tan_lap_18-1600x1066.jpg', 1),
(47, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 80.75, 8, 'https://disantrangan.vn/wp-content/uploads/2021/05/lang_noi_tan_lap_18-1600x1066.jpg', 1),
(48, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 185.00, 18, 'https://limtravel.vn/wp-content/uploads/2020/10/tour-leo-nui-fansipan-3-1.jpg', 1),
(48, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 347.25, 8, 'https://limtravel.vn/wp-content/uploads/2020/10/tour-leo-nui-fansipan-3-1.jpg', 1),
(49, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 240.00, 18, 'https://limtravel.vn/wp-content/uploads/2020/10/tour-leo-nui-fansipan-3-1.jpg', 1),
(49, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 394.00, 8, 'https://limtravel.vn/wp-content/uploads/2020/10/tour-leo-nui-fansipan-3-1.jpg', 1),
(50, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 175.00, 18, 'https://tse3.mm.bing.net/th?id=OIP.chmIO_bl-TWTEivpGFWdCAHaFj&pid=Api&P=0&h=220', 1),
(50, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 326.25, 8, 'https://tse3.mm.bing.net/th?id=OIP.chmIO_bl-TWTEivpGFWdCAHaFj&pid=Api&P=0&h=220', 1);
GO
INSERT INTO ServiceItems (provider_id, item_name, description, capacity, base_price, total_quantity, image_url, is_active) VALUES
(51, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 155.00, 18, 'https://tse3.mm.bing.net/th?id=OIP.chmIO_bl-TWTEivpGFWdCAHaFj&pid=Api&P=0&h=220', 1),
(51, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 284.25, 8, 'https://tse3.mm.bing.net/th?id=OIP.chmIO_bl-TWTEivpGFWdCAHaFj&pid=Api&P=0&h=220', 1),
(52, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 60.00, 18, 'https://cdn.vntrip.vn/cam-nang/wp-content/uploads/2017/03/Tam-Thanh.jpg', 1),
(52, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 106.75, 8, 'https://cdn.vntrip.vn/cam-nang/wp-content/uploads/2017/03/Tam-Thanh.jpg', 1),
(53, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 50.00, 18, 'https://photo-cms-vovworld.zadn.vn/w500/Uploaded/vovworld/yzfsm/2020_01_10/kpvn014_AXJU.jpg', 1),
(53, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 91.25, 8, 'https://photo-cms-vovworld.zadn.vn/w500/Uploaded/vovworld/yzfsm/2020_01_10/kpvn014_AXJU.jpg', 1),
(54, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 105.00, 18, 'https://tse3.mm.bing.net/th?id=OIP.3gHvKfVcK1kovpdqLo2OtwAAAA&pid=Api&P=0&h=220', 1),
(54, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 195.75, 8, 'https://tse3.mm.bing.net/th?id=OIP.3gHvKfVcK1kovpdqLo2OtwAAAA&pid=Api&P=0&h=220', 1),
(55, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 65.00, 18, 'https://tse3.mm.bing.net/th?id=OIP.3gHvKfVcK1kovpdqLo2OtwAAAA&pid=Api&P=0&h=220', 1),
(55, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 117.25, 8, 'https://tse3.mm.bing.net/th?id=OIP.3gHvKfVcK1kovpdqLo2OtwAAAA&pid=Api&P=0&h=220', 1),
(56, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 115.00, 18, 'https://dulichninhbinh.com.vn/mypicture/images/2020/10/Trang-An-2.jpg', 1),
(56, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 205.75, 8, 'https://dulichninhbinh.com.vn/mypicture/images/2020/10/Trang-An-2.jpg', 1),
(57, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 145.00, 18, 'https://dulichninhbinh.com.vn/mypicture/images/2020/10/Trang-An-2.jpg', 1),
(57, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 241.25, 8, 'https://dulichninhbinh.com.vn/mypicture/images/2020/10/Trang-An-2.jpg', 1),
(58, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 750.00, 18, 'https://tse1.mm.bing.net/th?id=OIP.1gJ08quIQVapIDmYLV1GRgHaE7&pid=Api&P=0&h=220', 1),
(58, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 1327.50, 8, 'https://tse1.mm.bing.net/th?id=OIP.1gJ08quIQVapIDmYLV1GRgHaE7&pid=Api&P=0&h=220', 1),
(59, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 65.00, 18, 'https://tse1.mm.bing.net/th?id=OIP.1gJ08quIQVapIDmYLV1GRgHaE7&pid=Api&P=0&h=220', 1),
(59, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 117.25, 8, 'https://tse1.mm.bing.net/th?id=OIP.1gJ08quIQVapIDmYLV1GRgHaE7&pid=Api&P=0&h=220', 1),
(60, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 95.00, 18, 'https://tse4.mm.bing.net/th?id=OIP.14_huh2INyBfjWTu11d8hAHaDX&pid=Api&P=0&h=220', 1),
(60, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 174.75, 8, 'https://tse4.mm.bing.net/th?id=OIP.14_huh2INyBfjWTu11d8hAHaDX&pid=Api&P=0&h=220', 1),
(61, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 60.00, 18, 'https://tse4.mm.bing.net/th?id=OIP.14_huh2INyBfjWTu11d8hAHaDX&pid=Api&P=0&h=220', 1),
(61, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 106.75, 8, 'https://tse4.mm.bing.net/th?id=OIP.14_huh2INyBfjWTu11d8hAHaDX&pid=Api&P=0&h=220', 1),
(62, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 380.00, 18, 'https://tse4.mm.bing.net/th?id=OIP.wBFmyTIu6USelBkHI5SOBQHaE7&pid=Api&P=0&h=220', 1),
(62, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 693.50, 8, 'https://tse4.mm.bing.net/th?id=OIP.wBFmyTIu6USelBkHI5SOBQHaE7&pid=Api&P=0&h=220', 1),
(63, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 60.00, 18, 'https://tse4.mm.bing.net/th?id=OIP.wBFmyTIu6USelBkHI5SOBQHaE7&pid=Api&P=0&h=220', 1),
(63, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 109.50, 8, 'https://tse4.mm.bing.net/th?id=OIP.wBFmyTIu6USelBkHI5SOBQHaE7&pid=Api&P=0&h=220', 1),
(64, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 95.00, 18, 'https://tse4.mm.bing.net/th?id=OIP.JdKfzuou2kznDok9wau7EQHaD8&pid=Api&P=0&h=220', 1),
(64, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 180.25, 8, 'https://tse4.mm.bing.net/th?id=OIP.JdKfzuou2kznDok9wau7EQHaD8&pid=Api&P=0&h=220', 1),
(65, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 75.00, 18, 'https://tse4.mm.bing.net/th?id=OIP.JdKfzuou2kznDok9wau7EQHaD8&pid=Api&P=0&h=220', 1),
(65, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 132.75, 8, 'https://tse4.mm.bing.net/th?id=OIP.JdKfzuou2kznDok9wau7EQHaD8&pid=Api&P=0&h=220', 1),
(66, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 650.00, 18, 'http://surl.li/tocerf', 1),
(66, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 1172.50, 8, 'http://surl.li/tocerf', 1),
(67, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 180.00, 18, 'http://surl.li/tocerf', 1),
(67, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 312.00, 8, 'http://surl.li/tocerf', 1),
(68, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 48.00, 18, 'http://surl.li/xvbmjs', 1),
(68, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 84.85, 8, 'http://surl.li/xvbmjs', 1),
(69, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 135.00, 18, 'http://surl.li/oadeki', 1),
(69, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 258.75, 8, 'http://surl.li/oadeki', 1),
(70, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 75.00, 18, 'http://surl.li/oadeki', 1),
(70, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 141.00, 8, 'http://surl.li/oadeki', 1),
(71, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 48.00, 18, 'http://surl.li/mebyuu', 1),
(71, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 84.85, 8, 'http://surl.li/mebyuu', 1),
(72, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 35.00, 18, 'http://surl.li/sgckjk', 1),
(72, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 62.50, 8, 'http://surl.li/sgckjk', 1),
(73, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 110.00, 18, 'http://surl.li/dzxuss', 1),
(73, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 192.50, 8, 'http://surl.li/dzxuss', 1),
(74, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 290.00, 18, 'http://surl.li/xyzzzd', 1),
(74, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 559.50, 8, 'http://surl.li/xyzzzd', 1),
(75, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 145.00, 18, 'http://surl.li/xyzzzd', 1),
(75, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 263.25, 8, 'http://surl.li/xyzzzd', 1);
GO
INSERT INTO ServiceItems (provider_id, item_name, description, capacity, base_price, total_quantity, image_url, is_active) VALUES
(76, N'Standard Local Specialty Table (2-4 Guests)', N'5-course regional specialty set menu served with herbal tea', 4, 18.00, 15, 'http://surl.li/xyzzzd', 1),
(76, N'VIP Family & Group Dining Room (8-10 Guests)', N'Luxurious private space with a premium 8-course seafood/specialty menu', 10, 55.00, 6, 'http://surl.li/xyzzzd', 1),
(77, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 115.00, 18, 'http://surl.li/fpkeqm', 1),
(77, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 222.25, 8, 'http://surl.li/fpkeqm', 1),
(78, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 85.00, 18, 'http://surl.li/fpkeqm', 1),
(78, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 145.50, 8, 'http://surl.li/fpkeqm', 1),
(79, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 45.00, 18, 'http://surl.li/ivqjww', 1),
(79, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 80.75, 8, 'http://surl.li/ivqjww', 1),
(80, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 48.00, 18, 'http://surl.li/uizspq', 1),
(80, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 87.60, 8, 'http://surl.li/uizspq', 1),
(81, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 420.00, 18, 'http://surl.li/hwchra', 1),
(81, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 794.00, 8, 'http://surl.li/hwchra', 1),
(82, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 195.00, 18, 'http://surl.li/hwchra', 1),
(82, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 340.75, 8, 'http://surl.li/hwchra', 1),
(83, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 75.00, 18, 'http://surl.li/rvmwpj', 1),
(83, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 130.00, 8, 'http://surl.li/rvmwpj', 1),
(84, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 35.00, 18, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRDwAYvrczPEgIMA3BxZk7FuuDVdr_85Y0Sbg&s', 1),
(84, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 59.75, 8, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRDwAYvrczPEgIMA3BxZk7FuuDVdr_85Y0Sbg&s', 1),
(85, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 75.00, 18, 'https://mia.vn/media/uploads/blog-du-lich/thac-ban-ba-04-1699834746.jpeg', 1),
(85, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 132.75, 8, 'https://mia.vn/media/uploads/blog-du-lich/thac-ban-ba-04-1699834746.jpeg', 1),
(86, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 75.00, 18, 'http://surl.li/zaoqyj', 1),
(86, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 135.50, 8, 'http://surl.li/zaoqyj', 1),
(87, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 55.00, 18, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSo8bVAfvIhdi7Rohc1LwF3awMwhDQ6U-yUKw&s', 1),
(87, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 96.25, 8, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSo8bVAfvIhdi7Rohc1LwF3awMwhDQ6U-yUKw&s', 1),
(88, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 120.00, 18, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRprv_3BsUfM_Bu9DQrCo3VUSDatb5a73--PQ&s', 1),
(88, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 241.00, 8, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRprv_3BsUfM_Bu9DQrCo3VUSDatb5a73--PQ&s', 1),
(89, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 75.00, 18, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRprv_3BsUfM_Bu9DQrCo3VUSDatb5a73--PQ&s', 1),
(89, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 135.50, 8, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRprv_3BsUfM_Bu9DQrCo3VUSDatb5a73--PQ&s', 1),
(90, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 165.00, 18, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRK66m6GnUSJ7OdjdD2BIgcEkNxillIq3zJeg&s', 1),
(90, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 288.75, 8, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRK66m6GnUSJ7OdjdD2BIgcEkNxillIq3zJeg&s', 1),
(91, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 52.00, 18, 'https://dienbientv.vn/dataimages/201907/original/images2790806_29.jpg', 1),
(91, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 94.90, 8, 'https://dienbientv.vn/dataimages/201907/original/images2790806_29.jpg', 1),
(92, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 480.00, 18, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTM6kdP5kHtS7vvCKTyaUeiWlHxo7LRW9HAeg&s', 1),
(92, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 958.50, 8, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTM6kdP5kHtS7vvCKTyaUeiWlHxo7LRW9HAeg&s', 1),
(93, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 115.00, 18, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTM6kdP5kHtS7vvCKTyaUeiWlHxo7LRW9HAeg&s', 1),
(93, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 211.25, 8, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTM6kdP5kHtS7vvCKTyaUeiWlHxo7LRW9HAeg&s', 1),
(94, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 165.00, 18, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTM6kdP5kHtS7vvCKTyaUeiWlHxo7LRW9HAeg&s', 1),
(94, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 305.25, 8, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTM6kdP5kHtS7vvCKTyaUeiWlHxo7LRW9HAeg&s', 1),
(95, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 110.00, 18, 'https://cdn.tgdd.vn/Files/2023/09/28/1549550/du-lich-buon-don-dak-lak-7-dia-diem-khong-the-bo-lo-202309282152153920.jpg', 1),
(95, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 181.50, 8, 'https://cdn.tgdd.vn/Files/2023/09/28/1549550/du-lich-buon-don-dak-lak-7-dia-diem-khong-the-bo-lo-202309282152153920.jpg', 1),
(96, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 60.00, 18, 'https://cdn.tgdd.vn/Files/2023/09/28/1549550/du-lich-buon-don-dak-lak-7-dia-diem-khong-the-bo-lo-202309282152153920.jpg', 1),
(96, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 109.50, 8, 'https://cdn.tgdd.vn/Files/2023/09/28/1549550/du-lich-buon-don-dak-lak-7-dia-diem-khong-the-bo-lo-202309282152153920.jpg', 1),
(97, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 48.00, 18, 'https://vcdn1-dulich.vnecdn.net/2023/09/18/thac-lieng-nung-ha-the-bao-169-4064-1297-1695029127.jpg?w=1200&h=0&q=100&dpr=1&fit=crop&s=PEGSVxss36taUtg2gGqjxA', 1),
(97, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 84.85, 8, 'https://vcdn1-dulich.vnecdn.net/2023/09/18/thac-lieng-nung-ha-the-bao-169-4064-1297-1695029127.jpg?w=1200&h=0&q=100&dpr=1&fit=crop&s=PEGSVxss36taUtg2gGqjxA', 1),
(98, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 85.00, 18, 'https://cattiennationalpark.com.vn/wp-content/uploads/2023/03/word-image-6772-3-768x512.jpeg', 1),
(98, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 145.50, 8, 'https://cattiennationalpark.com.vn/wp-content/uploads/2023/03/word-image-6772-3-768x512.jpeg', 1),
(99, N'Deluxe Double / Twin Room', N'32m2 area, 1 large double bed or 2 single beds, airy window, breakfast included', 2, 38.00, 18, 'https://tainguyenvamoitruong.vn/images/news/lg-danh-gia-tac-dong-cua-nguoi-dan-den-khu-vuc-vuon-quoc-gia-tram-chim-tai-xa-phu-tho-phu-duc-huyen-tam-nong-tinh-dong-thap_566.jpg', 1),
(99, N'Executive Suite Family', N'58m2 area, scenic balcony, separate living area, breakfast buffet included for 4 guests', 4, 66.60, 8, 'https://tainguyenvamoitruong.vn/images/news/lg-danh-gia-tac-dong-cua-nguoi-dan-den-khu-vuc-vuon-quoc-gia-tram-chim-tai-xa-phu-tho-phu-duc-huyen-tam-nong-tinh-dong-thap_566.jpg', 1);
GO


-- 7. TRANSPORT FLEET DATA (Vehicles)
INSERT INTO Vehicles (vehicle_name, vehicle_type, license_plate, total_seats, amenities, description, thumbnail_url, is_active) VALUES
(N'DCar VIP Limousine 9-Seater', 'Limousine', '29B-888.01', 9, N'Boeing massage seats, 5G Wi-Fi, USB charging ports, Bottled water & cold towels', N'Business-class limousine line specializing in short and medium routes with door-to-door pickup.', NULL, 1),
(N'Solati Limousine 11-Seater', 'Limousine', '51B-777.02', 11, N'Spacious passenger cabin, 135-degree reclining premium leather seats, LED TV, Free Wi-Fi', N'Ideal for families and travelers seeking comfortable intercity journeys.', NULL, 1),
(N'Double Cabin Sleeper Bus 22-Room', 'SleeperBus', '29B-999.03', 22, N'Private cabins with curtains, Personal entertainment screens, Reading lights, Premium bedding', N'Specializing in overnight long-distance intercity routes such as Hanoi - Sa Pa, Ha Giang, and Da Nang.', NULL, 1),
(N'Luxury Sleeper Bus 34-Berth', 'SleeperBus', '51B-666.04', 34, N'Soft leather berths, Two-way air conditioning, Complimentary drinking water & cold towels', N'High-quality sleeper bus line connecting Ho Chi Minh City to the Mekong Delta and Central Highlands.', NULL, 1),
(N'Hyundai Universe 29-Seater', 'TouristCar', '43B-555.05', 29, N'Smooth air-suspension system, Tour guide microphone, Large luggage compartment', N'Dedicated tour coach serving 2D1N and 3D2N all-inclusive package groups.', NULL, 1),
(N'Thaco Bluesky 45-Seater', 'TouristCar', '30F-444.06', 45, N'Spacious interior, High-capacity air conditioning, Premium fabric reclining seats', N'Full-size tourist coach serving large groups on multi-route sightseeing tours.', NULL, 1);
GO

-- 8. 62 INTERCITY TRANSPORT ROUTES COVERING ALL 63 PROVINCES (TransportRoutes)
INSERT INTO TransportRoutes (departure_location_id, destination_location_id, distance_km, estimated_duration, route_description) VALUES
(18, 23, 120.00, N'1 hr 45 min', N'Hanoi - Hai Phong Expressway (NH5B)'),
(18, 42, 165.00, N'2 hr 15 min', N'Hanoi - Hai Phong - Ha Long - Van Don Expressway'),
(18, 30, 315.00, N'5 hr 00 min', N'Noi Bai - Lao Cai Expressway (CT05) to Sa Pa'),
(18, 35, 95.00, N'1 hr 30 min', N'Phap Van - Cau Gie - Ninh Binh Expressway'),
(18, 16, 300.00, N'6 hr 30 min', N'Noi Bai - Lao Cai Expressway - National Highway 2 to Ha Giang'),
(18, 45, 190.00, N'4 hr 30 min', N'Thang Long Boulevard - National Highway 6 to Moc Chau, Son La'),
(18, 12, 280.00, N'6 hr 00 min', N'Hanoi - Thai Nguyen - Bac Kan - Cao Bang Expressway'),
(18, 9, 165.00, N'3 hr 30 min', N'Hanoi - Thai Nguyen - Cho Moi Expressway - Ba Be Lake'),
(18, 58, 450.00, N'9 hr 30 min', N'National Highway 6 via Hoa Binh - Son La - Pha Din Pass'),
(18, 28, 420.00, N'8 hr 30 min', N'Noi Bai - Lao Cai Expressway - O Quy Ho Pass - Lai Chau'),
(18, 57, 260.00, N'5 hr 30 min', N'Noi Bai - Lao Cai Expressway - National Highway 32 to Mu Cang Chai'),
(18, 20, 135.00, N'3 hr 00 min', N'Thang Long Boulevard - National Highway 6 to Mai Chau'),
(18, 56, 75.00, N'1 hr 30 min', N'Noi Bai - Lao Cai Expressway - National Highway 2B to Tam Dao'),
(18, 32, 155.00, N'2 hr 30 min', N'Hanoi - Bac Giang - Lang Son Expressway'),
(18, 8, 55.00, N'1 hr 00 min', N'Hanoi - Bac Giang Expressway (CT01)'),
(18, 10, 35.00, N'45 min', N'New National Highway 1A Hanoi - Bac Ninh'),
(18, 49, 80.00, N'1 hr 20 min', N'Hanoi - Thai Nguyen Expressway (CT07)'),
(18, 53, 145.00, N'2 hr 30 min', N'Noi Bai - Lao Cai Expressway - Tuyen Quang'),
(18, 37, 90.00, N'1 hr 30 min', N'Noi Bai - Lao Cai Expressway to Viet Tri / Thanh Thuy'),
(18, 22, 60.00, N'1 hr 00 min', N'Hanoi - Hai Phong Expressway'),
(18, 21, 45.00, N'55 min', N'Hanoi - Hung Yen Interprovincial Road'),
(18, 17, 60.00, N'1 hr 00 min', N'Phap Van - Cau Gie Expressway'),
(18, 33, 90.00, N'1 hr 30 min', N'Phap Van - Cau Gie - Cao Bo Expressway'),
(18, 48, 110.00, N'1 hr 50 min', N'Phap Van Expressway - National Highway 10 to Thai Binh'),
(18, 47, 160.00, N'2 hr 30 min', N'Phap Van - Mai Son Expressway - National Highway 45'),
(18, 34, 300.00, N'4 hr 45 min', N'Eastern North-South Expressway (Nghi Son - Dien Chau)'),
(18, 19, 350.00, N'5 hr 30 min', N'North-South Expressway (Dien Chau - Bai Vot)'),
(18, 39, 490.00, N'8 hr 30 min', N'National Highway 1A / North-South Expressway to Dong Hoi - Phong Nha'),
(59, 50, 95.00, N'2 hr 00 min', N'Hai Van Road Tunnel - La Son - Tuy Loan Expressway'),
(59, 40, 30.00, N'45 min', N'Truong Sa - Lac Long Quan Coastal Road to Hoi An'),
(59, 43, 175.00, N'3 hr 15 min', N'Cam Lo - La Son Expressway to Dong Ha'),
(59, 41, 135.00, N'2 hr 00 min', N'Da Nang - Quang Ngai Expressway (CT01)'),
(59, 6, 320.00, N'5 hr 30 min', N'Central Coastal National Highway 1A to Quy Nhon'),
(59, 38, 420.00, N'7 hr 30 min', N'National Highway 1A via Cu Mong Pass to Tuy Hoa'),
(59, 25, 530.00, N'9 hr 00 min', N'National Highway 1A via Ca Pass to Nha Trang'),
(59, 27, 290.00, N'6 hr 00 min', N'Ho Chi Minh Trail (NH14) via Lo Xo Pass'),
(59, 15, 340.00, N'6 hr 45 min', N'Ho Chi Minh Trail to Pleiku, Gia Lai'),
(59, 60, 520.00, N'9 hr 30 min', N'Ho Chi Minh Trail to Buon Ma Thuot'),
(46, 2, 105.00, N'2 hr 00 min', N'HCMC - Long Thanh - Dau Giay Expressway - NH51'),
(46, 31, 305.00, N'6 hr 00 min', N'Dau Giay - Lien Khuong Expressway to Da Lat'),
(46, 5, 185.00, N'2 hr 45 min', N'Dau Giay - Phan Thiet Expressway to Mui Ne'),
(46, 36, 330.00, N'5 hr 15 min', N'Phan Thiet - Vinh Hao Expressway to Phan Rang'),
(46, 25, 430.00, N'7 hr 00 min', N'Vinh Hao - Cam Lam - Nha Trang Expressway'),
(46, 60, 350.00, N'7 hr 30 min', N'National Highway 14 via Binh Phuoc - Dak Nong to Buon Ma Thuot'),
(46, 61, 250.00, N'5 hr 30 min', N'National Highway 14 to Gia Nghia - Ta Dung Lake'),
(46, 4, 120.00, N'2 hr 30 min', N'National Highway 13 - National Highway 14 to Dong Xoai'),
(46, 3, 35.00, N'50 min', N'National Highway 13 / Binh Duong Boulevard'),
(46, 62, 45.00, N'1 hr 00 min', N'HCMC - Long Thanh Expressway - National Highway 20 to Cat Tien'),
(46, 54, 95.00, N'2 hr 00 min', N'National Highway 22 to Ba Den Mountain - Cao Dai Holy See Tay Ninh'),
(46, 29, 50.00, N'1 hr 10 min', N'HCMC - Trung Luong Expressway to Tan An / Tan Lap');
GO
INSERT INTO TransportRoutes (departure_location_id, destination_location_id, distance_km, estimated_duration, route_description) VALUES
(46, 51, 70.00, N'1 hr 30 min', N'HCMC - Trung Luong Expressway to My Tho / Cai Be'),
(46, 11, 85.00, N'1 hr 45 min', N'Trung Luong Expressway - Rach Mieu Bridge to Ben Tre'),
(46, 55, 135.00, N'2 hr 30 min', N'Trung Luong - My Thuan Expressway to Vinh Long'),
(46, 14, 170.00, N'3 hr 00 min', N'Trung Luong - My Thuan - Can Tho Expressway'),
(46, 63, 145.00, N'2 hr 45 min', N'Trung Luong Expressway - National Highway 30 to Sa Dec / Cao Lanh'),
(46, 1, 235.00, N'4 hr 45 min', N'Lo Te - Rach Soi Expressway to Long Xuyen - Chau Doc'),
(46, 26, 370.00, N'7 hr 15 min', N'Lo Te - Rach Soi - Ha Tien Expressway connecting to Phu Quoc'),
(46, 24, 195.00, N'3 hr 30 min', N'Can Tho - Vi Thanh Expressway, Hau Giang'),
(46, 44, 230.00, N'4 hr 15 min', N'National Highway 1A via Can Tho to Soc Trang'),
(46, 52, 130.00, N'2 hr 45 min', N'National Highway 60 via Ben Tre - Co Chien Bridge to Tra Vinh'),
(46, 7, 280.00, N'5 hr 15 min', N'National Highway 1A to Bac Lieu City'),
(46, 13, 340.00, N'6 hr 30 min', N'National Highway 1A / Quan Lo - Phung Hiep Road to Ca Mau');
GO

-- 9. 124 DAILY SCHEDULED TRIPS (Schedules)
INSERT INTO Schedules (route_id, vehicle_id, departure_date, departure_time, arrival_time, pickup_point, dropoff_point, ticket_price, available_seats, status) VALUES
(1, 1, DATEADD(DAY, 2, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Nuoc Ngam / My Dinh Bus Station, Hanoi', N'Thuong Ly Bus Station / Hai Phong City Center', 14.00, 9, N'Available'),
(1, 2, DATEADD(DAY, 2, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Nuoc Ngam / My Dinh Bus Station, Hanoi', N'Thuong Ly Bus Station / Hai Phong City Center', 16.00, 11, N'Available'),
(2, 1, DATEADD(DAY, 3, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'16 Hang Chinh Office / My Dinh, Hanoi', N'Bai Chay Bus Station / Sun World Ha Long', 18.00, 9, N'Available'),
(2, 2, DATEADD(DAY, 3, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'16 Hang Chinh Office / My Dinh, Hanoi', N'Bai Chay Bus Station / Sun World Ha Long', 20.00, 11, N'Available'),
(3, 3, DATEADD(DAY, 4, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'My Dinh Bus Station / Noi Bai Airport', N'Sa Pa Town Center, Lao Cai', 22.00, 22, N'Available'),
(3, 3, DATEADD(DAY, 4, CAST(GETDATE() AS DATE)), '21:00:00', NULL, N'My Dinh Bus Station / Noi Bai Airport', N'Sa Pa Town Center, Lao Cai', 24.00, 22, N'Available'),
(4, 1, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Central Circus / Giap Bat Bus Station, Hanoi', N'Trang An / Tam Coc Boat Pier, Ninh Binh', 12.00, 9, N'Available'),
(4, 2, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Central Circus / Giap Bat Bus Station, Hanoi', N'Trang An / Tam Coc Boat Pier, Ninh Binh', 14.00, 11, N'Available'),
(5, 3, DATEADD(DAY, 6, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'My Dinh Bus Station, Hanoi', N'Ha Giang Central Bus Station', 20.00, 22, N'Available'),
(5, 3, DATEADD(DAY, 6, CAST(GETDATE() AS DATE)), '21:00:00', NULL, N'My Dinh Bus Station, Hanoi', N'Ha Giang Central Bus Station', 22.00, 22, N'Available'),
(6, 1, DATEADD(DAY, 7, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'National Convention Center, Hanoi', N'Moc Chau Farm Town, Son La', 16.00, 9, N'Available'),
(6, 2, DATEADD(DAY, 7, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'National Convention Center, Hanoi', N'Moc Chau Farm Town, Son La', 18.00, 11, N'Available'),
(7, 3, DATEADD(DAY, 8, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'My Dinh Bus Station, Hanoi', N'Cao Bang City Center / Ban Gioc Waterfall', 21.00, 22, N'Available'),
(7, 3, DATEADD(DAY, 8, CAST(GETDATE() AS DATE)), '21:00:00', NULL, N'My Dinh Bus Station, Hanoi', N'Cao Bang City Center / Ban Gioc Waterfall', 23.00, 22, N'Available'),
(8, 1, DATEADD(DAY, 2, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'My Dinh Bus Station, Hanoi', N'Ba Be Lake Tourist Area, Bac Kan', 15.00, 9, N'Available'),
(8, 2, DATEADD(DAY, 2, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'My Dinh Bus Station, Hanoi', N'Ba Be Lake Tourist Area, Bac Kan', 17.00, 11, N'Available'),
(9, 3, DATEADD(DAY, 3, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'My Dinh Bus Station, Hanoi', N'Dien Bien Phu Bus Station', 28.00, 22, N'Available'),
(9, 3, DATEADD(DAY, 3, CAST(GETDATE() AS DATE)), '21:00:00', NULL, N'My Dinh Bus Station, Hanoi', N'Dien Bien Phu Bus Station', 30.00, 22, N'Available'),
(10, 3, DATEADD(DAY, 4, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'My Dinh Bus Station, Hanoi', N'Lai Chau Passenger Bus Station', 26.00, 22, N'Available'),
(10, 3, DATEADD(DAY, 4, CAST(GETDATE() AS DATE)), '21:00:00', NULL, N'My Dinh Bus Station, Hanoi', N'Lai Chau Passenger Bus Station', 28.00, 22, N'Available'),
(11, 2, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'My Dinh Bus Station, Hanoi', N'Mu Cang Chai Center, Yen Bai', 19.00, 11, N'Available'),
(11, 3, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), '21:00:00', NULL, N'My Dinh Bus Station, Hanoi', N'Mu Cang Chai Center, Yen Bai', 21.00, 22, N'Available'),
(12, 1, DATEADD(DAY, 6, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Hanoi Opera House', N'Lac Village, Mai Chau, Hoa Binh', 14.00, 9, N'Available'),
(12, 2, DATEADD(DAY, 6, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Hanoi Opera House', N'Lac Village, Mai Chau, Hoa Binh', 16.00, 11, N'Available'),
(13, 1, DATEADD(DAY, 7, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'No. 1 Hoang Quoc Viet, Hanoi', N'Tam Dao Town Square, Vinh Phuc', 11.00, 9, N'Available'),
(13, 2, DATEADD(DAY, 7, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'No. 1 Hoang Quoc Viet, Hanoi', N'Tam Dao Town Square, Vinh Phuc', 13.00, 11, N'Available'),
(14, 1, DATEADD(DAY, 8, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Gia Lam Bus Station, Hanoi', N'Lang Son City Center / Huu Nghi Border Gate', 14.00, 9, N'Available'),
(14, 2, DATEADD(DAY, 8, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Gia Lam Bus Station, Hanoi', N'Lang Son City Center / Huu Nghi Border Gate', 16.00, 11, N'Available'),
(15, 1, DATEADD(DAY, 2, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Gia Lam Bus Station, Hanoi', N'3/2 Square, Bac Giang City', 9.00, 9, N'Available'),
(15, 2, DATEADD(DAY, 2, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Gia Lam Bus Station, Hanoi', N'3/2 Square, Bac Giang City', 11.00, 11, N'Available'),
(16, 1, DATEADD(DAY, 3, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Gia Lam Bus Station, Hanoi', N'Nga 6 Intersection, Bac Ninh City', 8.00, 9, N'Available'),
(16, 2, DATEADD(DAY, 3, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Gia Lam Bus Station, Hanoi', N'Nga 6 Intersection, Bac Ninh City', 10.00, 11, N'Available'),
(17, 1, DATEADD(DAY, 4, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'My Dinh Bus Station, Hanoi', N'Thai Nguyen Central Bus Station', 10.00, 9, N'Available'),
(17, 2, DATEADD(DAY, 4, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'My Dinh Bus Station, Hanoi', N'Thai Nguyen Central Bus Station', 12.00, 11, N'Available'),
(18, 1, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'My Dinh Bus Station, Hanoi', N'Tuyen Quang City Center', 13.00, 9, N'Available'),
(18, 2, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'My Dinh Bus Station, Hanoi', N'Tuyen Quang City Center', 15.00, 11, N'Available'),
(19, 1, DATEADD(DAY, 6, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'My Dinh Bus Station, Hanoi', N'Hung Kings Temple Historical Site / Thanh Thuy, Phu Tho', 11.00, 9, N'Available'),
(19, 2, DATEADD(DAY, 6, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'My Dinh Bus Station, Hanoi', N'Hung Kings Temple Historical Site / Thanh Thuy, Phu Tho', 13.00, 11, N'Available'),
(20, 1, DATEADD(DAY, 7, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Giap Bat Bus Station, Hanoi', N'Hai Duong City Center', 9.00, 9, N'Available'),
(20, 2, DATEADD(DAY, 7, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Giap Bat Bus Station, Hanoi', N'Hai Duong City Center', 11.00, 11, N'Available'),
(21, 1, DATEADD(DAY, 8, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Giap Bat Bus Station, Hanoi', N'Pho Hien Historical Site, Hung Yen City', 8.00, 9, N'Available'),
(21, 2, DATEADD(DAY, 8, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Giap Bat Bus Station, Hanoi', N'Pho Hien Historical Site, Hung Yen City', 10.00, 11, N'Available'),
(22, 1, DATEADD(DAY, 2, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Giap Bat Bus Station, Hanoi', N'Tam Chuc Pagoda / Phu Ly City, Ha Nam', 9.00, 9, N'Available'),
(22, 2, DATEADD(DAY, 2, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Giap Bat Bus Station, Hanoi', N'Tam Chuc Pagoda / Phu Ly City, Ha Nam', 11.00, 11, N'Available'),
(23, 1, DATEADD(DAY, 3, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Giap Bat Bus Station, Hanoi', N'Nam Dinh City Center', 10.00, 9, N'Available'),
(23, 2, DATEADD(DAY, 3, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Giap Bat Bus Station, Hanoi', N'Nam Dinh City Center', 12.00, 11, N'Available'),
(24, 1, DATEADD(DAY, 4, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Giap Bat Bus Station, Hanoi', N'Thai Binh Bus Station', 11.00, 9, N'Available'),
(24, 2, DATEADD(DAY, 4, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Giap Bat Bus Station, Hanoi', N'Thai Binh Bus Station', 13.00, 11, N'Available'),
(25, 1, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Nuoc Ngam Bus Station, Hanoi', N'Thanh Hoa City / Sam Son Beach', 14.00, 9, N'Available'),
(25, 2, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Nuoc Ngam Bus Station, Hanoi', N'Thanh Hoa City / Sam Son Beach', 16.00, 11, N'Available');
GO
INSERT INTO Schedules (route_id, vehicle_id, departure_date, departure_time, arrival_time, pickup_point, dropoff_point, ticket_price, available_seats, status) VALUES
(26, 3, DATEADD(DAY, 6, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Nuoc Ngam Bus Station, Hanoi', N'Vinh City / Cua Lo Beach, Nghe An', 20.00, 22, N'Available'),
(26, 3, DATEADD(DAY, 6, CAST(GETDATE() AS DATE)), '21:00:00', NULL, N'Nuoc Ngam Bus Station, Hanoi', N'Vinh City / Cua Lo Beach, Nghe An', 22.00, 22, N'Available'),
(27, 3, DATEADD(DAY, 7, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Nuoc Ngam Bus Station, Hanoi', N'Ha Tinh City Center', 22.00, 22, N'Available'),
(27, 3, DATEADD(DAY, 7, CAST(GETDATE() AS DATE)), '21:00:00', NULL, N'Nuoc Ngam Bus Station, Hanoi', N'Ha Tinh City Center', 24.00, 22, N'Available'),
(28, 3, DATEADD(DAY, 8, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Nuoc Ngam Bus Station, Hanoi', N'Dong Hoi City / Phong Nha, Quang Binh', 28.00, 22, N'Available'),
(28, 3, DATEADD(DAY, 8, CAST(GETDATE() AS DATE)), '21:00:00', NULL, N'Nuoc Ngam Bus Station, Hanoi', N'Dong Hoi City / Phong Nha, Quang Binh', 30.00, 22, N'Available'),
(29, 1, DATEADD(DAY, 2, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Da Nang International Airport', N'Hue City Center (Toa Kham Boat Pier)', 12.00, 9, N'Available'),
(29, 2, DATEADD(DAY, 2, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Da Nang International Airport', N'Hue City Center (Toa Kham Boat Pier)', 14.00, 11, N'Available'),
(30, 1, DATEADD(DAY, 3, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Da Nang International Airport', N'Hoi An Ancient Town, Quang Nam', 10.00, 9, N'Available'),
(30, 2, DATEADD(DAY, 3, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Da Nang International Airport', N'Hoi An Ancient Town, Quang Nam', 12.00, 11, N'Available'),
(31, 2, DATEADD(DAY, 4, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Da Nang Central Bus Station', N'Dong Ha City, Quang Tri', 15.00, 11, N'Available'),
(31, 2, DATEADD(DAY, 4, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Da Nang Central Bus Station', N'Dong Ha City, Quang Tri', 17.00, 11, N'Available'),
(32, 1, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Da Nang Central Bus Station', N'Quang Ngai City Center / Sa Ky Port', 13.00, 9, N'Available'),
(32, 2, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Da Nang Central Bus Station', N'Quang Ngai City Center / Sa Ky Port', 15.00, 11, N'Available'),
(33, 3, DATEADD(DAY, 6, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Da Nang Central Bus Station', N'Quy Nhon City Center, Binh Dinh', 21.00, 22, N'Available'),
(33, 3, DATEADD(DAY, 6, CAST(GETDATE() AS DATE)), '21:00:00', NULL, N'Da Nang Central Bus Station', N'Quy Nhon City Center, Binh Dinh', 23.00, 22, N'Available'),
(34, 3, DATEADD(DAY, 7, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Da Nang Central Bus Station', N'Tuy Hoa City Center, Phu Yen', 25.00, 22, N'Available'),
(34, 3, DATEADD(DAY, 7, CAST(GETDATE() AS DATE)), '21:00:00', NULL, N'Da Nang Central Bus Station', N'Tuy Hoa City Center, Phu Yen', 27.00, 22, N'Available'),
(35, 3, DATEADD(DAY, 8, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Da Nang Central Bus Station', N'Nha Trang City Center, Khanh Hoa', 30.00, 22, N'Available'),
(35, 3, DATEADD(DAY, 8, CAST(GETDATE() AS DATE)), '21:00:00', NULL, N'Da Nang Central Bus Station', N'Nha Trang City Center, Khanh Hoa', 32.00, 22, N'Available'),
(36, 3, DATEADD(DAY, 2, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Da Nang Central Bus Station', N'Kon Tum City Center', 20.00, 22, N'Available'),
(36, 3, DATEADD(DAY, 2, CAST(GETDATE() AS DATE)), '21:00:00', NULL, N'Da Nang Central Bus Station', N'Kon Tum City Center', 22.00, 22, N'Available'),
(37, 3, DATEADD(DAY, 3, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Da Nang Central Bus Station', N'Pleiku City Center, Gia Lai', 22.00, 22, N'Available'),
(37, 3, DATEADD(DAY, 3, CAST(GETDATE() AS DATE)), '21:00:00', NULL, N'Da Nang Central Bus Station', N'Pleiku City Center, Gia Lai', 24.00, 22, N'Available'),
(38, 3, DATEADD(DAY, 4, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Da Nang Central Bus Station', N'Buon Ma Thuot City Center, Dak Lak', 29.00, 22, N'Available'),
(38, 3, DATEADD(DAY, 4, CAST(GETDATE() AS DATE)), '21:00:00', NULL, N'Da Nang Central Bus Station', N'Buon Ma Thuot City Center, Dak Lak', 31.00, 22, N'Available'),
(39, 1, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Tan Son Nhat Airport / District 1, HCMC', N'Vung Tau Back Beach / Ho Tram', 14.00, 9, N'Available'),
(39, 2, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Tan Son Nhat Airport / District 1, HCMC', N'Vung Tau Back Beach / Ho Tram', 16.00, 11, N'Available'),
(40, 3, DATEADD(DAY, 6, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'District 1 Office / New Mien Dong Bus Station', N'Da Lat City Center, Lam Dong', 22.00, 22, N'Available'),
(40, 3, DATEADD(DAY, 6, CAST(GETDATE() AS DATE)), '21:00:00', NULL, N'District 1 Office / New Mien Dong Bus Station', N'Da Lat City Center, Lam Dong', 24.00, 22, N'Available'),
(41, 1, DATEADD(DAY, 7, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'District 1, Ho Chi Minh City', N'Mui Ne, Phan Thiet City, Binh Thuan', 16.00, 9, N'Available'),
(41, 2, DATEADD(DAY, 7, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'District 1, Ho Chi Minh City', N'Mui Ne, Phan Thiet City, Binh Thuan', 18.00, 11, N'Available'),
(42, 3, DATEADD(DAY, 8, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'New Mien Dong Bus Station, HCMC', N'Phan Rang - Thap Cham City / Vinh Hy', 22.00, 22, N'Available'),
(42, 3, DATEADD(DAY, 8, CAST(GETDATE() AS DATE)), '21:00:00', NULL, N'New Mien Dong Bus Station, HCMC', N'Phan Rang - Thap Cham City / Vinh Hy', 24.00, 22, N'Available'),
(43, 3, DATEADD(DAY, 2, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'New Mien Dong Bus Station, HCMC', N'Nha Trang City Center, Khanh Hoa', 26.00, 22, N'Available'),
(43, 3, DATEADD(DAY, 2, CAST(GETDATE() AS DATE)), '21:00:00', NULL, N'New Mien Dong Bus Station, HCMC', N'Nha Trang City Center, Khanh Hoa', 28.00, 22, N'Available'),
(44, 3, DATEADD(DAY, 3, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Mien Dong Bus Station, HCMC', N'Buon Ma Thuot City Center, Dak Lak', 23.00, 22, N'Available'),
(44, 3, DATEADD(DAY, 3, CAST(GETDATE() AS DATE)), '21:00:00', NULL, N'Mien Dong Bus Station, HCMC', N'Buon Ma Thuot City Center, Dak Lak', 25.00, 22, N'Available'),
(45, 2, DATEADD(DAY, 4, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Mien Dong Bus Station, HCMC', N'Gia Nghia City, Dak Nong', 19.00, 11, N'Available'),
(45, 3, DATEADD(DAY, 4, CAST(GETDATE() AS DATE)), '21:00:00', NULL, N'Mien Dong Bus Station, HCMC', N'Gia Nghia City, Dak Nong', 21.00, 22, N'Available'),
(46, 2, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Mien Dong Bus Station, HCMC', N'Dong Xoai City, Binh Phuoc', 12.00, 11, N'Available'),
(46, 2, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Mien Dong Bus Station, HCMC', N'Dong Xoai City, Binh Phuoc', 14.00, 11, N'Available'),
(47, 1, DATEADD(DAY, 6, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'District 1, Ho Chi Minh City', N'Thu Dau Mot City / Dai Nam Tourist Area, Binh Duong', 8.00, 9, N'Available'),
(47, 2, DATEADD(DAY, 6, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'District 1, Ho Chi Minh City', N'Thu Dau Mot City / Dai Nam Tourist Area, Binh Duong', 10.00, 11, N'Available'),
(48, 1, DATEADD(DAY, 7, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'District 1, Ho Chi Minh City', N'Bien Hoa City / Cat Tien National Park, Dong Nai', 10.00, 9, N'Available'),
(48, 2, DATEADD(DAY, 7, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'District 1, Ho Chi Minh City', N'Bien Hoa City / Cat Tien National Park, Dong Nai', 12.00, 11, N'Available'),
(49, 1, DATEADD(DAY, 8, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'23/9 Park District 1, HCMC', N'Ba Den Mountain Tourist Area, Tay Ninh City', 12.00, 9, N'Available'),
(49, 2, DATEADD(DAY, 8, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'23/9 Park District 1, HCMC', N'Ba Den Mountain Tourist Area, Tay Ninh City', 14.00, 11, N'Available'),
(50, 2, DATEADD(DAY, 2, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Mien Tay Bus Station, HCMC', N'Tan An City / Tan Lap Floating Village, Long An', 9.00, 11, N'Available'),
(50, 2, DATEADD(DAY, 2, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Mien Tay Bus Station, HCMC', N'Tan An City / Tan Lap Floating Village, Long An', 11.00, 11, N'Available');
GO
INSERT INTO Schedules (route_id, vehicle_id, departure_date, departure_time, arrival_time, pickup_point, dropoff_point, ticket_price, available_seats, status) VALUES
(51, 1, DATEADD(DAY, 3, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Mien Tay Bus Station, HCMC', N'My Tho City / Cai Be, Tien Giang', 11.00, 9, N'Available'),
(51, 2, DATEADD(DAY, 3, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Mien Tay Bus Station, HCMC', N'My Tho City / Cai Be, Tien Giang', 13.00, 11, N'Available'),
(52, 1, DATEADD(DAY, 4, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Mien Tay Bus Station, HCMC', N'Ben Tre City Center / Con Phung Islet', 12.00, 9, N'Available'),
(52, 2, DATEADD(DAY, 4, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Mien Tay Bus Station, HCMC', N'Ben Tre City Center / Con Phung Islet', 14.00, 11, N'Available'),
(53, 2, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Mien Tay Bus Station, HCMC', N'Vinh Long City / An Binh Islet', 14.00, 11, N'Available'),
(53, 2, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Mien Tay Bus Station, HCMC', N'Vinh Long City / An Binh Islet', 16.00, 11, N'Available'),
(54, 1, DATEADD(DAY, 6, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Mien Tay Bus Station, HCMC', N'Ninh Kieu Wharf / Can Tho Central Bus Station', 16.00, 9, N'Available'),
(54, 2, DATEADD(DAY, 6, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Mien Tay Bus Station, HCMC', N'Ninh Kieu Wharf / Can Tho Central Bus Station', 18.00, 11, N'Available'),
(55, 2, DATEADD(DAY, 7, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Mien Tay Bus Station, HCMC', N'Sa Dec Flower Village / Cao Lanh City, Dong Thap', 14.00, 11, N'Available'),
(55, 2, DATEADD(DAY, 7, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Mien Tay Bus Station, HCMC', N'Sa Dec Flower Village / Cao Lanh City, Dong Thap', 16.00, 11, N'Available'),
(56, 3, DATEADD(DAY, 8, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Mien Tay Bus Station, HCMC', N'Chau Doc City / Cam Mountain, An Giang', 18.00, 22, N'Available'),
(56, 2, DATEADD(DAY, 8, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Mien Tay Bus Station, HCMC', N'Chau Doc City / Cam Mountain, An Giang', 20.00, 11, N'Available'),
(57, 3, DATEADD(DAY, 2, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Mien Tay Bus Station, HCMC', N'Rach Gia / Ha Tien Ferry Terminal - Phu Quoc', 26.00, 22, N'Available'),
(57, 3, DATEADD(DAY, 2, CAST(GETDATE() AS DATE)), '21:00:00', NULL, N'Mien Tay Bus Station, HCMC', N'Rach Gia / Ha Tien Ferry Terminal - Phu Quoc', 28.00, 22, N'Available'),
(58, 2, DATEADD(DAY, 3, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Mien Tay Bus Station, HCMC', N'Vi Thanh City, Hau Giang', 16.00, 11, N'Available'),
(58, 2, DATEADD(DAY, 3, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Mien Tay Bus Station, HCMC', N'Vi Thanh City, Hau Giang', 18.00, 11, N'Available'),
(59, 2, DATEADD(DAY, 4, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Mien Tay Bus Station, HCMC', N'Soc Trang City Center', 17.00, 11, N'Available'),
(59, 2, DATEADD(DAY, 4, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Mien Tay Bus Station, HCMC', N'Soc Trang City Center', 19.00, 11, N'Available'),
(60, 2, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Mien Tay Bus Station, HCMC', N'Tra Vinh City Center', 14.00, 11, N'Available'),
(60, 2, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), '14:30:00', NULL, N'Mien Tay Bus Station, HCMC', N'Tra Vinh City Center', 16.00, 11, N'Available'),
(61, 3, DATEADD(DAY, 6, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Mien Tay Bus Station, HCMC', N'Bac Lieu City Center', 19.00, 22, N'Available'),
(61, 3, DATEADD(DAY, 6, CAST(GETDATE() AS DATE)), '21:00:00', NULL, N'Mien Tay Bus Station, HCMC', N'Bac Lieu City Center', 21.00, 22, N'Available'),
(62, 3, DATEADD(DAY, 7, CAST(GETDATE() AS DATE)), '07:30:00', NULL, N'Mien Tay Bus Station, HCMC', N'Ca Mau Bus Station / Dat Mui', 22.00, 22, N'Available'),
(62, 3, DATEADD(DAY, 7, CAST(GETDATE() AS DATE)), '21:00:00', NULL, N'Mien Tay Bus Station, HCMC', N'Ca Mau Bus Station / Dat Mui', 24.00, 22, N'Available');
GO

-- 10. 10 ALL-INCLUSIVE TOUR PACKAGES (TourPackages)
INSERT INTO TourPackages (tour_code, tour_name, departure_location_id, destination_location_id, duration_days, duration_nights, duration_label, short_intro, overview_description, included_services, excluded_services, tour_policy, standard_price, thumbnail_url, is_featured, is_active) VALUES
('TOUR-QN-2N1D', N'Ha Long Bay - Bai Chay - Thien Cung Cave 2D1N Tour (From Hanoi)', 18, 42, 2, 1, N'2D1N', N'A journey to explore the UNESCO World Natural Heritage site of Ha Long Bay, visit Thien Cung Cave, Cua Van Floating Fishing Village, and enjoy Ha Long Park.', N'An all-inclusive 2-day, 1-night tour departing from central Hanoi via the Hai Phong - Ha Long Expressway. Guests enjoy a bay sightseeing cruise, a 5-star hotel stay in Bai Chay, and fresh seafood.', N'- Round-trip VIP Limousine transfer Hanoi - Ha Long
- 01 night stay at Vinpearl Resort & Spa Ha Long 5*
- Sightseeing tickets for Ha Long Bay, Thien Cung Cave & bamboo boat at Cua Van Fishing Village
- 01 buffet breakfast + 03 Ha Long seafood main meals
- Tour guide throughout the trip & travel insurance', N'- Sun World Ha Long Park admission tickets outside the itinerary
- Personal beverages during meals and single room surcharge', N'- Children under 5 years old: Free of charge
- Children aged 5-9: 75% of tour price
- Cancellation 5 days prior to departure: 100% refund.', 159.00, 'http://surl.li/oadeki', 1, 1),
('TOUR-LC-3N2D', N'Sa Pa - Fansipan Peak - O Quy Ho Heaven Gate 3D2N Tour (From Hanoi)', 18, 30, 3, 2, N'3D2N', N'Conquer Fansipan, the Roof of Indochina at 3,147m, hunt clouds at O Quy Ho Heaven Gate, and explore Love Waterfall amidst the Hoang Lien Son mountains.', N'A 3-day, 2-night tour departing from Hanoi by luxury double-cabin sleeper bus, featuring accommodation at a 5-star hotel in the heart of Sa Pa town.', N'- Round-trip Double Cabin Sleeper Bus Hanoi - Sa Pa
- 02 nights stay at Hotel de la Coupole - MGallery Sapa 5*
- Sightseeing transfers to O Quy Ho Pass and Love Waterfall
- 02 buffet breakfasts + 05 Northwest specialty main meals', N'- Round-trip Fansipan cable car ticket ($35/guest)
- Personal expenses outside the itinerary', N'- Free departure date change up to 7 days in advance.', 215.00, 'https://limtravel.vn/wp-content/uploads/2020/10/tour-leo-nui-fansipan-3-1.jpg', 1, 1),
('TOUR-NB-2N1D', N'Ninh Binh - Trang An - Tam Coc - Hoa Lu Ancient Capital 2D1N Tour (From Hanoi)', 18, 35, 2, 1, N'2D1N', N'Explore the Trang An Scenic Landscape Complex, take a scenic boat trip in Tam Coc, and visit the thousand-year-old Hoa Lu Ancient Capital.', N'A relaxing 2-day, 1-night escape from the city, staying at the 5-star Emeralda Resort Ninh Binh set in a tranquil Northern countryside atmosphere.', N'- Round-trip VIP Limousine transfer Hanoi - Ninh Binh
- 01 night stay at Emeralda Resort Ninh Binh 5*
- Boat tickets for Trang An, Tam Coc & entrance ticket to Hoa Lu Ancient Capital
- 01 buffet breakfast + 03 local specialty meals (mountain goat & crispy rice)', N'- Personal beverages and self-paid bicycle rental', N'- 100% refund if canceled at least 4 days before departure.', 139.00, 'https://dulichninhbinh.com.vn/mypicture/images/2020/10/Trang-An-2.jpg', 1, 1),
('TOUR-DN-3N2D', N'Da Nang - Ba Na Hills - Marble Mountains - My Khe Beach 3D2N Tour (From Hanoi)', 18, 59, 3, 2, N'3D2N', N'Experience the vibrant colors of Da Nang: check in at the Golden Bridge on Ba Na Hills, explore Marble Mountains, swim at My Khe Beach, and watch Dragon Bridge breathe fire.', N'Our best-selling Central Vietnam tour featuring a 2-night stay at the 5-star Furama Resort Danang right on My Khe Beach with full 29-seater coach transfers.', N'- 02 nights stay at InterContinental Danang Sun Peninsula Resort 5* on the Son Tra Peninsula
- New-model Hyundai Universe 29-seater coach throughout the itinerary
- Round-trip Ba Na Hills cable car ticket & Marble Mountains entrance ticket
- 02 buffet breakfasts + 04 Central Vietnam specialty main meals', N'- Round-trip flight tickets Hanoi - Da Nang
- Personal expenses outside the itinerary', N'- Children under 5: Free; aged 5-9: 75% of tour price.', 249.00, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTM6kdP5kHtS7vvCKTyaUeiWlHxo7LRW9HAeg&s', 1, 1),
('TOUR-HUE-3N2D', N'Hue Imperial City - Thien Mu Pagoda - Khai Dinh Tomb 3D2N Tour (From Da Nang)', 59, 50, 3, 2, N'3D2N', N'A heritage journey to the Ancient Capital of Hue: visit the Imperial Citadel, Thien Mu Pagoda by the Perfume River, and admire Khai Dinh and Minh Mang Tombs.', N'Conveniently departing from Da Nang via Hai Van Pass, staying at the 5-star heritage hotel Azerai La Residence Hue along the Perfume River.', N'- Round-trip Limousine transfer Da Nang - Hue
- 02 nights stay at Banyan Tree Lang Co 5*
- Entrance tickets to Hue Imperial Citadel, Khai Dinh Tomb, and Minh Mang Tomb
- Dragon boat cruise with traditional Hue folk singing on the Perfume River', N'- Personal expenses and beverages outside the set menu', N'- Free cancellation up to 5 days prior to departure.', 199.00, 'http://surl.li/hwchra', 1, 1),
('TOUR-KH-3N2D', N'Nha Trang - VinWonders Hon Tre - Bai Dai Cam Ranh 3D2N Tour (From HCMC)', 46, 25, 3, 2, N'3D2N', N'Enjoy the coastal paradise of Nha Trang: full-day fun at VinWonders Hon Tre, swimming at Bai Dai Cam Ranh, and visiting Po Nagar Cham Towers.', N'A premium 3-day, 2-night beach and island tour departing from Ho Chi Minh City, staying at the 5-star InterContinental Nha Trang on Tran Phu beachfront.', N'- Round-trip luxury sleeper bus HCMC - Nha Trang
- 02 nights stay at Vinpearl Resort Nha Trang 5*
- All-inclusive VinWonders Nha Trang admission & cross-sea cable car ticket
- Entrance tickets to Po Nagar Cham Towers & Ba Ho Stream', N'- Self-paid scuba diving expenses', N'- Free rescheduling supported up to 5 days in advance.', 235.00, 'https://www.uncovervietnam.com/wp-content/uploads/2021/06/bai-dai-beach-cam-ranh-vietnam.jpg', 1, 1),
('TOUR-LD-3N2D', N'Da Lat City of Flowers - Xuan Huong Lake - Truc Lam Zen Monastery 3D2N Tour (From HCMC)', 46, 31, 3, 2, N'3D2N', N'Enjoy the cool highland climate of Da Lat: stroll around Xuan Huong Lake, visit Truc Lam Zen Monastery, Bao Dai Palace, Elephant Waterfall, and Da Lat Night Market.', N'A romantic 3-day, 2-night getaway departing from Ho Chi Minh City, staying at the 5-star historic French villa complex Ana Mandara Villas Dalat.', N'- Round-trip luxury sleeper bus HCMC - Da Lat
- 02 nights stay at Dalat Palace Heritage Hotel 5*
- 29-seater tourist coach for all scheduled sightseeing stops
- 02 buffet breakfasts + 04 local specialty meals (fresh vegetables & basil chicken hotpot)', N'- Self-paid cloud-hunting cafe expenses', N'- 100% refund if canceled at least 5 days before departure.', 185.00, 'https://tse3.mm.bing.net/th?id=OIP.chmIO_bl-TWTEivpGFWdCAHaFj&pid=Api&P=0&h=220', 1, 1),
('TOUR-KG-3N2D', N'Phu Quoc Pearl Island - Mui Nai Beach - U Minh Thuong Forest 3D2N Tour (From HCMC)', 46, 26, 3, 2, N'3D2N', N'Discover all of Kien Giang from luxurious Phu Quoc Pearl Island to the unspoiled beauty of Mui Nai Beach and U Minh Thuong National Park.', N'A luxury 3-day, 2-night resort tour staying at Vinpearl Resort & Spa Phu Quoc 5*, including round-trip high-speed ferry and full transfers.', N'- Luxury sleeper bus + Round-trip high-speed ferry tickets to Phu Quoc Island
- 02 nights stay at JW Marriott Phu Quoc Emerald Bay Resort 5*
- Guided tours of Phu Quoc Island, Mui Nai Beach & U Minh Thuong National Park
- 02 buffet breakfasts + 05 fresh seafood main meals', N'- Hon Thom Cable Car & VinWonders tickets outside the itinerary', N'- Free cancellation up to 7 days prior to departure.', 269.00, 'https://vietnam.travel/sites/default/files/inline-images/du-lich-phu-quoc-thang-10-.jpeg', 1, 1),
('TOUR-VT-2N1D', N'Ho Tram Resort - Vung Tau Back Beach - Dinh Mountain 2D1N Tour (From HCMC)', 46, 2, 2, 1, N'2D1N', N'A luxury weekend escape just 2 hours from HCMC: swim at Ho Tram Beach, trek Dinh Mountain, and stroll along Vung Tau Back Beach.', N'An ideal 2D1N short getaway for families, staying at the 5-star The Grand Ho Tram Strip Resort with door-to-door Limousine transfers.', N'- Round-trip 9-seater VIP Limousine transfer HCMC - Ho Tram
- 01 night stay at The Grand Ho Tram Strip Resort 5*
- Sightseeing at Dinh Mountain & Vung Tau Back Beach
- 01 buffet breakfast + 03 seafood main meals', N'- Spa and golf course fees at the resort', N'- Free cancellation up to 3 days prior to departure.', 149.00, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQK5hQDfkci2z3IWc-qBxtVU6KPcIMwYRc7lQ&s', 0, 1),
('TOUR-CT-2N1D', N'Mekong Delta Waterways - Cai Rang Floating Market - Con Son Islet 2D1N Tour (From HCMC)', 46, 14, 2, 1, N'2D1N', N'Experience the riverine orchard culture of Can Tho: take an early boat to Cai Rang Floating Market, explore Con Son Islet, Ong De Eco-Village, and Can Tho Bridge.', N'An authentic 2-day, 1-night Mekong Delta journey staying at the 5-star Sheraton Can Tho right in the heart of Ninh Kieu Wharf.', N'- Round-trip 11-seater Limousine transfer HCMC - Can Tho
- 01 night stay at Azerai Can Tho Resort 5*
- Boat excursion to Cai Rang Floating Market, Con Son Islet & Ong De Eco-Village
- 01 buffet breakfast + 03 Mekong Delta specialty main meals', N'- Self-paid orchard fruit purchases', N'- Free cancellation up to 3 days prior to departure.', 129.00, 'https://vemekong.com/wp-content/uploads/2021/04/can-tho-bridge-vietnam-7a-1024x576.jpg', 0, 1);
GO

-- 11. DAILY TOUR ITINERARIES DATA (TourItineraries)
INSERT INTO TourItineraries (tour_id, day_number, title, description, meals_included) VALUES
(1, 1, N'Day 1: Hanoi - Ha Long Bay - Thien Cung Cave - Cua Van Fishing Village', N'Morning: VIP Limousine picks up guests in Hanoi and departs for Ha Long.
Noon: Board the cruise for lunch, explore Thien Cung Cave, and row a bamboo boat at Cua Van Floating Fishing Village.
Evening: Check in at the 5-star hotel, enjoy dinner, and stroll along Bai Chay Beach.', N'Lunch, Dinner'),
(1, 2, N'Day 2: Ha Long Park - Seafood Market - Return to Hanoi', N'Morning: Buffet breakfast at the hotel, free time to swim at Bai Chay Beach or enjoy Ha Long Park.
Noon: Check out, savor a local Ha Long squid cake lunch, and transfer back to Hanoi.', N'Breakfast, Lunch'),
(2, 1, N'Day 1: Hanoi - Sa Pa Town - Stone Church', N'Morning: Double-cabin sleeper bus picks up the group in Hanoi via the Noi Bai - Lao Cai Expressway.
Afternoon: Arrive in Sa Pa, check in at the hotel, and stroll around the town center.
Evening: Enjoy signature Sa Pa salmon hotpot.', N'Lunch, Dinner'),
(2, 2, N'Day 2: Conquer Fansipan Peak - O Quy Ho Heaven Gate', N'Morning: Depart for the cable car station to conquer Fansipan Peak at 3,147m.
Afternoon: Visit O Quy Ho Heaven Gate and Love Waterfall.', N'Breakfast, Lunch, Dinner'),
(2, 3, N'Day 3: Highland Market - Specialty Shopping - Return to Hanoi', N'Morning: Buffet breakfast, shop for ethnic brocade textiles and highland agricultural products.
Noon: Check out, have lunch, and board the bus back to Hanoi.', N'Breakfast, Lunch'),
(3, 1, N'Day 1: Hanoi - Hoa Lu Ancient Capital - Trang An Scenic Complex', N'Morning: Depart from Hanoi to Ninh Binh, visiting the temples of Kings Dinh and Le at Hoa Lu Ancient Capital.
Afternoon: Take a sampan boat tour through the water caves of Trang An.', N'Lunch, Dinner'),
(3, 2, N'Day 2: Tam Coc - Cuc Phuong National Park - Hanoi', N'Morning: Cruise along the Ngo Dong River admiring the karsts and rice fields of Tam Coc.
Afternoon: Explore the primeval forest of Cuc Phuong National Park before returning to Hanoi.', N'Breakfast, Lunch'),
(4, 1, N'Day 1: Da Nang Arrival - Marble Mountains - My Khe Beach - Dragon Bridge', N'Morning: Airport/station pickup in Da Nang and resort check-in.
Afternoon: Explore Marble Mountains and swim at My Khe Beach.
Evening: Seafood dinner, stroll along Love Bridge, and admire Dragon Bridge.', N'Lunch, Dinner'),
(4, 2, N'Day 2: Full-Day Discovery of Ba Na Hills - Golden Bridge', N'Morning: Buffet breakfast, depart for Ba Na Hills, check in at the Golden Bridge and French Village.
Noon: Buffet lunch atop Ba Na Hills.
Afternoon: Enjoy indoor rides and games at Fantasy Park.', N'Breakfast, Lunch, Dinner'),
(4, 3, N'Day 3: Da Nang Specialty Shopping - Departure', N'Morning: Free beach leisure and shopping for Central Vietnam specialties.
Noon: Check out, enjoy lunch, and transfer to Da Nang Airport/Train Station.', N'Breakfast, Lunch'),
(5, 1, N'Day 1: Da Nang - Lang Co Bay - Thien Mu Pagoda - Trang Tien Bridge', N'Morning: Pick up in Da Nang and depart for Hue via Hai Van Pass.
Afternoon: Visit Thien Mu Pagoda, stroll across Trang Tien Bridge, and enjoy Hue folk songs on the Perfume River.', N'Lunch, Dinner'),
(5, 2, N'Day 2: Hue Imperial Citadel - Khai Dinh Tomb - Minh Mang Tomb', N'Morning: Explore the grand Hue Imperial Citadel.
Afternoon: Admire the exquisite architecture of Khai Dinh Tomb and Minh Mang Tomb.', N'Breakfast, Lunch, Dinner'),
(5, 3, N'Day 3: Dong Ba Market - Return to Da Nang', N'Morning: Buffet breakfast, shop for local specialties such as sesame candy and sour shrimp paste.
Noon: Check out and transfer back to Da Nang.', N'Breakfast, Lunch'),
(6, 1, N'Day 1: HCMC - Bai Dai Cam Ranh - Po Nagar Cham Towers', N'Morning: Arrive in Nha Trang and swim at Bai Dai Beach in Cam Ranh.
Afternoon: Check in at the 5-star hotel and visit Po Nagar Cham Towers.', N'Lunch, Dinner'),
(6, 2, N'Day 2: VinWonders Nha Trang Entertainment Paradise', N'Full day of excitement at VinWonders theme park on Hon Tre Island, including the spectacular Tata Show.', N'Breakfast, Lunch, Dinner'),
(6, 3, N'Day 3: Ba Ho Waterfalls - Bird''s Nest Shopping - Return to HCMC', N'Morning: Trek and explore Ba Ho Waterfalls.
Noon: Check out, have lunch, and depart back to Ho Chi Minh City.', N'Breakfast, Lunch'),
(7, 1, N'Day 1: HCMC - Xuan Huong Lake - Da Lat Night Market', N'Morning: Depart from Ho Chi Minh City for Da Lat.
Afternoon: Check in at the resort and take a relaxing walk around Xuan Huong Lake.
Evening: Sample street food delights at Da Lat Night Market.', N'Lunch, Dinner'),
(7, 2, N'Day 2: Truc Lam Zen Monastery - Bao Dai Palace - Elephant Waterfall', N'Morning: Visit serene Truc Lam Zen Monastery and historic Bao Dai Summer Palace.
Afternoon: Explore the majestic Elephant Waterfall in Nam Ban.', N'Breakfast, Lunch, Dinner'),
(7, 3, N'Day 3: Da Lat Flower Gardens - Return to HCMC', N'Morning: Breakfast at the resort and shop for local strawberry jam and preserves.
Noon: Check out and depart back to Ho Chi Minh City.', N'Breakfast, Lunch'),
(8, 1, N'Day 1: HCMC - Phu Quoc Island - Sunset Viewing', N'Morning: Transfer to Phu Quoc Pearl Island and check in at the 5-star beachfront resort.
Afternoon: Swim at Bai Dai Beach and watch the island sunset.', N'Lunch, Dinner'),
(8, 2, N'Day 2: South Phu Quoc Discovery - Ham Ninh Fishing Village', N'Morning: Visit a pearl farm and relax at white-sand Sao Beach.
Afternoon: Savor fresh Ham Ninh flower crab and enjoy free leisure time.', N'Breakfast, Lunch, Dinner'),
(8, 3, N'Day 3: Mui Nai Beach - U Minh Thuong National Park - Return to HCMC', N'Morning: Check out, take the ferry to the mainland to visit Mui Nai Beach and boat through U Minh Thuong National Park.
Afternoon: Board the coach back to Ho Chi Minh City.', N'Breakfast, Lunch'),
(9, 1, N'Day 1: HCMC - Dinh Mountain - Ho Tram Resort', N'Morning: VIP Limousine picks up guests in District 1 for Ba Ria and a light trek on Dinh Mountain.
Afternoon: Check in at The Grand Ho Tram Strip Resort 5* and swim at Ho Tram Beach.', N'Lunch, Dinner'),
(9, 2, N'Day 2: Vung Tau Back Beach - Return to HCMC', N'Morning: Buffet breakfast and free access to the resort swimming pools.
Noon: Check out, stop at Vung Tau Back Beach for a seafood lunch, and return to HCMC.', N'Breakfast, Lunch'),
(10, 1, N'Day 1: HCMC - Ong De Eco-Tourism Village - Can Tho Bridge', N'Morning: Depart from Ho Chi Minh City to Can Tho.
Afternoon: Enjoy activities at Ong De Eco-Village, check in at Can Tho Bridge, and stroll along Ninh Kieu Wharf.', N'Lunch, Dinner'),
(10, 2, N'Day 2: Cai Rang Floating Market - Con Son Islet - Return to HCMC', N'Morning: 05:30 boat excursion to Cai Rang Floating Market, enjoying noodle soup breakfast on the river.
Noon: Visit floating fish farms on Con Son Islet, make traditional folk cakes, and return to HCMC.', N'Breakfast, Lunch');
GO

-- 12. TOURIST SPOTS INCLUDED IN EACH TOUR (TourSpots)
INSERT INTO TourSpots (tour_id, spot_id, visit_day, note) VALUES
(1, 86, 1, N'Visit Ha Long Bay per Day 1 itinerary'),
(1, 87, 1, N'Visit Bai Chay Beach per Day 1 itinerary'),
(1, 88, 2, N'Visit Sun World Ha Long Park per Day 2 itinerary'),
(1, 89, 2, N'Visit Cua Van Floating Fishing Village per Day 2 itinerary'),
(2, 31, 1, N'Visit Fansipan Peak per Day 1 itinerary'),
(2, 32, 1, N'Visit O Quy Ho Heaven Gate per Day 1 itinerary'),
(2, 33, 2, N'Visit Bac Ha Sunday Market per Day 2 itinerary'),
(2, 34, 2, N'Visit Love Waterfall per Day 2 itinerary'),
(3, 51, 1, N'Visit Trang An Scenic Landscape Complex per Day 1 itinerary'),
(3, 52, 1, N'Visit Tam Coc per Day 1 itinerary'),
(3, 53, 2, N'Visit Hoa Lu Ancient Capital per Day 2 itinerary'),
(3, 54, 2, N'Visit Cuc Phuong National Park per Day 2 itinerary'),
(4, 211, 1, N'Visit Ba Na Hills per Day 1 itinerary'),
(4, 212, 1, N'Visit Dragon Bridge per Day 1 itinerary'),
(4, 213, 2, N'Visit Marble Mountains per Day 2 itinerary'),
(4, 214, 2, N'Visit My Khe Beach per Day 2 itinerary'),
(5, 126, 1, N'Visit Hue Imperial Citadel per Day 1 itinerary'),
(5, 127, 1, N'Visit Thien Mu Pagoda per Day 1 itinerary'),
(5, 128, 2, N'Visit Tomb of Emperor Khai Dinh per Day 2 itinerary'),
(5, 129, 2, N'Visit Tomb of Emperor Minh Mang per Day 2 itinerary'),
(6, 1, 1, N'Visit Bai Dai Beach Cam Ranh per Day 1 itinerary'),
(6, 2, 1, N'Visit Po Nagar Cham Towers per Day 1 itinerary'),
(6, 3, 2, N'Visit Dien Khanh Ancient Citadel per Day 2 itinerary'),
(6, 4, 2, N'Visit VinWonders Nha Trang per Day 2 itinerary'),
(7, 21, 1, N'Visit Xuan Huong Lake per Day 1 itinerary'),
(7, 22, 1, N'Visit Truc Lam Zen Monastery per Day 1 itinerary'),
(7, 23, 2, N'Visit Da Lat Night Market per Day 2 itinerary'),
(7, 24, 2, N'Visit Bao Dai Summer Palace per Day 2 itinerary'),
(8, 6, 1, N'Visit Phu Quoc Island per Day 1 itinerary'),
(8, 7, 1, N'Visit Mui Nai Beach per Day 1 itinerary'),
(8, 8, 2, N'Visit Lang Cat Pagoda per Day 2 itinerary'),
(8, 9, 2, N'Visit U Minh Thuong National Park per Day 2 itinerary'),
(9, 146, 1, N'Visit Dinh Mountain Vung Tau per Day 1 itinerary'),
(9, 147, 1, N'Visit Back Beach (Bai Sau) per Day 1 itinerary'),
(9, 148, 2, N'Visit Ho Tram Beach per Day 2 itinerary'),
(9, 149, 2, N'Visit Suoi O Beach per Day 2 itinerary'),
(10, 201, 1, N'Visit Cai Rang Floating Market per Day 1 itinerary'),
(10, 202, 1, N'Visit Can Tho Bridge per Day 1 itinerary'),
(10, 203, 2, N'Visit Ong De Eco-Tourism Village per Day 2 itinerary'),
(10, 204, 2, N'Visit Ong Pagoda per Day 2 itinerary');
GO

-- 13. INCLUDED HOTELS & TRANSPORT IN TOURS (TourIncludedServices)
INSERT INTO TourIncludedServices (tour_id, service_role, provider_id, vehicle_id, note) VALUES
(1, 'ACCOMMODATION', 69, NULL, N'Includes 01 night standard stay at Vinpearl Resort & Spa Ha Long'),
(1, 'TRANSPORT', NULL, 1, N'Includes DCar VIP Limousine 9-Seater transfer throughout the itinerary'),
(2, 'ACCOMMODATION', 48, NULL, N'Includes 02 nights standard stay at Hotel de la Coupole - MGallery Sapa'),
(2, 'TRANSPORT', NULL, 3, N'Includes Double Cabin Sleeper Bus 22-Room transfer throughout the itinerary'),
(3, 'ACCOMMODATION', 56, NULL, N'Includes 01 night standard stay at Emeralda Resort Ninh Binh'),
(3, 'TRANSPORT', NULL, 1, N'Includes DCar VIP Limousine 9-Seater transfer throughout the itinerary'),
(4, 'ACCOMMODATION', 92, NULL, N'Includes 02 nights standard stay at InterContinental Danang Sun Peninsula Resort'),
(4, 'TRANSPORT', NULL, 5, N'Includes Hyundai Universe 29-Seater coach transfer throughout the itinerary'),
(5, 'ACCOMMODATION', 81, NULL, N'Includes 02 nights standard stay at Banyan Tree Lang Co'),
(5, 'TRANSPORT', NULL, 1, N'Includes DCar VIP Limousine 9-Seater transfer throughout the itinerary'),
(6, 'ACCOMMODATION', 39, NULL, N'Includes 02 nights standard stay at Vinpearl Resort Nha Trang'),
(6, 'TRANSPORT', NULL, 4, N'Includes Luxury Sleeper Bus 34-Berth transfer throughout the itinerary'),
(7, 'ACCOMMODATION', 50, NULL, N'Includes 02 nights standard stay at Dalat Palace Heritage Hotel'),
(7, 'TRANSPORT', NULL, 5, N'Includes Hyundai Universe 29-Seater coach transfer throughout the itinerary'),
(8, 'ACCOMMODATION', 42, NULL, N'Includes 02 nights standard stay at JW Marriott Phu Quoc Emerald Bay Resort'),
(8, 'TRANSPORT', NULL, 4, N'Includes Luxury Sleeper Bus 34-Berth transfer throughout the itinerary'),
(9, 'ACCOMMODATION', 3, NULL, N'Includes 01 night standard stay at The Grand Ho Tram Strip Resort'),
(9, 'TRANSPORT', NULL, 1, N'Includes DCar VIP Limousine 9-Seater transfer throughout the itinerary'),
(10, 'ACCOMMODATION', 21, NULL, N'Includes 01 night standard stay at Azerai Can Tho Resort'),
(10, 'TRANSPORT', NULL, 2, N'Includes Solati Limousine 11-Seater transfer throughout the itinerary');
GO

-- 14. TOUR DEPARTURES & AVAILABLE SLOTS DATA (TourDepartures)
INSERT INTO TourDepartures (tour_id, departure_date, return_date, max_slots, booked_slots, price_override, status) VALUES
(1, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), DATEADD(DAY, 6, CAST(GETDATE() AS DATE)), 12, 0, NULL, N'Available'),
(1, DATEADD(DAY, 12, CAST(GETDATE() AS DATE)), DATEADD(DAY, 13, CAST(GETDATE() AS DATE)), 12, 0, NULL, N'Available'),
(2, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), DATEADD(DAY, 7, CAST(GETDATE() AS DATE)), 25, 0, NULL, N'Available'),
(2, DATEADD(DAY, 12, CAST(GETDATE() AS DATE)), DATEADD(DAY, 14, CAST(GETDATE() AS DATE)), 25, 0, NULL, N'Available'),
(3, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), DATEADD(DAY, 6, CAST(GETDATE() AS DATE)), 12, 0, NULL, N'Available'),
(3, DATEADD(DAY, 12, CAST(GETDATE() AS DATE)), DATEADD(DAY, 13, CAST(GETDATE() AS DATE)), 12, 0, NULL, N'Available'),
(4, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), DATEADD(DAY, 7, CAST(GETDATE() AS DATE)), 25, 0, NULL, N'Available'),
(4, DATEADD(DAY, 12, CAST(GETDATE() AS DATE)), DATEADD(DAY, 14, CAST(GETDATE() AS DATE)), 25, 0, NULL, N'Available'),
(5, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), DATEADD(DAY, 7, CAST(GETDATE() AS DATE)), 12, 0, NULL, N'Available'),
(5, DATEADD(DAY, 12, CAST(GETDATE() AS DATE)), DATEADD(DAY, 14, CAST(GETDATE() AS DATE)), 12, 0, NULL, N'Available'),
(6, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), DATEADD(DAY, 7, CAST(GETDATE() AS DATE)), 25, 0, NULL, N'Available'),
(6, DATEADD(DAY, 12, CAST(GETDATE() AS DATE)), DATEADD(DAY, 14, CAST(GETDATE() AS DATE)), 25, 0, NULL, N'Available'),
(7, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), DATEADD(DAY, 7, CAST(GETDATE() AS DATE)), 25, 0, NULL, N'Available'),
(7, DATEADD(DAY, 12, CAST(GETDATE() AS DATE)), DATEADD(DAY, 14, CAST(GETDATE() AS DATE)), 25, 0, NULL, N'Available'),
(8, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), DATEADD(DAY, 7, CAST(GETDATE() AS DATE)), 25, 0, NULL, N'Available'),
(8, DATEADD(DAY, 12, CAST(GETDATE() AS DATE)), DATEADD(DAY, 14, CAST(GETDATE() AS DATE)), 25, 0, NULL, N'Available'),
(9, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), DATEADD(DAY, 6, CAST(GETDATE() AS DATE)), 12, 0, NULL, N'Available'),
(9, DATEADD(DAY, 12, CAST(GETDATE() AS DATE)), DATEADD(DAY, 13, CAST(GETDATE() AS DATE)), 12, 0, NULL, N'Available'),
(10, DATEADD(DAY, 5, CAST(GETDATE() AS DATE)), DATEADD(DAY, 6, CAST(GETDATE() AS DATE)), 12, 0, NULL, N'Available'),
(10, DATEADD(DAY, 12, CAST(GETDATE() AS DATE)), DATEADD(DAY, 13, CAST(GETDATE() AS DATE)), 12, 0, NULL, N'Available');
GO

-- 15. LIMITED-SLOT & TIME-BOUND PROMOTIONS DATA (Promotions & PromotionTargets)
INSERT INTO Promotions (promo_code, title, description, discount_type, discount_value, start_date, end_date, max_usage_slots, used_slots, is_active) VALUES
('HALONG20', N'Ha Long Bay 2D1N Flash Sale - 20% Off for First 5 Bookings', N'Valid for the first 5 guests booking the Ha Long Bay 2D1N Tour. Once 5 slots are filled or the promo expires, the price automatically reverts to $159.00.', 'PERCENT', 20.00, DATEADD(DAY, -1, GETDATE()), DATEADD(DAY, 7, GETDATE()), 5, 1, 1),
('DANANG30', N'Da Nang 3D2N Golden Deal - Direct $30.00 Off (Limited to 8 Slots)', N'Get an instant $30.00/guest discount for the first 8 early-bird bookings on the Da Nang 3D2N Tour.', 'FIXED_AMOUNT', 30.00, DATEADD(DAY, -1, GETDATE()), DATEADD(DAY, 10, GETDATE()), 8, 2, 1),
('PHUQUOC15', N'Hello Summer Phu Quoc Pearl Island 3D2N - 15% Off (Limited to 6 Slots)', N'Limited offer for the first 6 slots booked on the Phu Quoc 3D2N Tour.', 'PERCENT', 15.00, DATEADD(DAY, -1, GETDATE()), DATEADD(DAY, 14, GETDATE()), 6, 0, 1);
GO

INSERT INTO PromotionTargets (promotion_id, target_type, target_entity_id) VALUES
(1, 'TOUR', 1),
(2, 'TOUR', 4),
(3, 'TOUR', 8);
GO

-- 16. DETAILED MEDIA GALLERIES DATA (MediaGalleries)
INSERT INTO MediaGalleries (entity_type, entity_id, image_url, caption, sort_order) VALUES
('TOUR', 1, 'http://surl.li/oadeki', N'Ha Long Bay', 1),
('TOUR', 1, 'http://surl.li/saniob', N'Bai Chay Beach', 2),
('TOUR', 1, 'http://surl.li/kdadyl', N'Sun World Ha Long Park', 3),
('TOUR', 2, 'https://limtravel.vn/wp-content/uploads/2020/10/tour-leo-nui-fansipan-3-1.jpg', N'Fansipan Peak', 1),
('TOUR', 2, 'https://media.techcity.cloud/vietnam.vn/2023/09/cong-troi-o-quy-ho-sapa_26-09-2022_175234433.jpg', N'O Quy Ho Heaven Gate', 2),
('TOUR', 2, 'https://tse1.mm.bing.net/th?id=OIP.4K8zaZgInJkSkftXRLz_-wHaFA&pid=Api&P=0&h=220', N'Bac Ha Sunday Market', 3),
('TOUR', 3, 'https://dulichninhbinh.com.vn/mypicture/images/2020/10/Trang-An-2.jpg', N'Trang An Scenic Landscape Complex', 1),
('TOUR', 3, 'https://tse2.mm.bing.net/th?id=OIP.e1wQWQ7OBNItnMauRi6uwgHaEo&pid=Api&P=0&h=220', N'Tam Coc', 2),
('TOUR', 3, 'https://tse3.mm.bing.net/th?id=OIP.HKYPnw54Dsgh0XZTqKPKyQHaE7&pid=Api&P=0&h=220', N'Hoa Lu Ancient Capital', 3),
('TOUR', 4, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTM6kdP5kHtS7vvCKTyaUeiWlHxo7LRW9HAeg&s', N'Ba Na Hills', 1),
('TOUR', 4, 'https://furamavietnam.com/wp-content/uploads/2024/11/Furama-Resort-Danang-Sightseeing-Dragon-Brigde-2-1024x576.jpg', N'Dragon Bridge', 2),
('TOUR', 4, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQdTi2qoTGuFODJZyhn7dgJ6Oh5zpv8qNKciQ&s', N'Marble Mountains', 3),
('TOUR', 5, 'http://surl.li/hwchra', N'Hue Imperial Citadel', 1),
('TOUR', 5, 'http://surl.li/erxdid', N'Thien Mu Pagoda', 2),
('TOUR', 5, 'http://surl.li/wavyrq', N'Tomb of Emperor Khai Dinh', 3),
('TOUR', 6, 'https://www.uncovervietnam.com/wp-content/uploads/2021/06/bai-dai-beach-cam-ranh-vietnam.jpg', N'Bai Dai Beach Cam Ranh', 1),
('TOUR', 6, 'https://tse4.mm.bing.net/th?id=OIP.OHY4mpZ7m_uKpGiC1e9D8wHaF7&pid=Api&P=0&h=220', N'Po Nagar Cham Towers', 2),
( 'TOUR', 6, 'https://tse2.mm.bing.net/th?id=OIP.BzA87w8zdYgM0o41HtKQCQHaFj&pid=Api&P=0&h=220', N'Dien Khanh Ancient Citadel', 3),
('TOUR', 7, 'https://tse3.mm.bing.net/th?id=OIP.chmIO_bl-TWTEivpGFWdCAHaFj&pid=Api&P=0&h=220', N'Xuan Huong Lake', 1),
('TOUR', 7, 'https://tse1.mm.bing.net/th?id=OIP.0pUp5Fpj3xerMHL6wzKj_QHaFj&pid=Api&P=0&h=220', N'Truc Lam Zen Monastery', 2),
('TOUR', 7, 'https://tse3.mm.bing.net/th?id=OIP.nBiR1UiYs6NlbrXhm_FL5wHaE6&pid=Api&P=0&h=220', N'Da Lat Night Market', 3),
('TOUR', 8, 'https://vietnam.travel/sites/default/files/inline-images/du-lich-phu-quoc-thang-10-.jpeg', N'Phu Quoc Island', 1),
('TOUR', 8, 'https://tse1.mm.bing.net/th?id=OIP.Ya_axd_TszOeEk3QppjKMwHaFj&pid=Api&P=0&h=220', N'Mui Nai Beach', 2),
('TOUR', 8, 'https://tse4.mm.bing.net/th?id=OIP.8FZLE40kihfcd4nTAkjEZQHaFj&pid=Api&P=0&h=220', N'Lang Cat Pagoda', 3),
('TOUR', 9, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQK5hQDfkci2z3IWc-qBxtVU6KPcIMwYRc7lQ&s', N'Dinh Mountain Vung Tau', 1),
('TOUR', 9, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ7KnCQZ8kVAgofoujsywHu0xyF-NBMyfHidA&s', N'Back Beach (Bai Sau)', 2),
('TOUR', 9, 'https://vcdn1-dulich.vnecdn.net/2024/09/19/cau-Ho-Tram-5872-1726743933.jpg?w=460&h=0&q=100&dpr=2&fit=crop&s=ga2oqi-VuSpZfMneC_YG6Q', N'Ho Tram Beach', 3),
('TOUR', 10, 'https://vemekong.com/wp-content/uploads/2021/04/can-tho-bridge-vietnam-7a-1024x576.jpg', N'Cai Rang Floating Market', 1),
('TOUR', 10, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSxyvBpY5_eaRCVeve7UNtEdal3b-tXmfIj6g&s', N'Can Tho Bridge', 2),
('TOUR', 10, 'https://thamhiemmekong.com/wp-content/uploads/2019/05/Ch%C3%B9a_%C3%94ng_C%E1%BA%A7n_Th%C6%A1.jpg', N'Ong De Eco-Tourism Village', 3);
GO

-- 17. SAMPLE FEEDBACKS & CONTACTS DATA (Feedbacks & Contacts)
INSERT INTO Feedbacks (user_id, target_type, target_id, full_name, email, rating, title, content, is_approved) VALUES
(2, 'TOUR', 4, N'Nguyen Gia Han', 'hanne@example.com', 5, N'Wonderful 3D2N Da Nang Trip', N'Well-paced itinerary, gorgeous beachfront resort, and an enthusiastic, attentive tour guide.', 1),
(3, 'TOUR', 1, N'Nguyen Minh Anh', 'minhanhnguyen@example.com', 5, N'Very professional Limousine service and Ha Long cruise', N'Punctual pickup in Hanoi, delicious fresh seafood, truly great value for money.', 1),
(4, 'SPOT', 31, N'Tran Hoang Nam', 'hoangnamtran@example.com', 5, N'Stunning cloud hunting on Fansipan Peak', N'Majestic scenery, and the cable car makes it very convenient for the whole family.', 1);
GO

INSERT INTO Contacts (full_name, email, phone, subject, message, is_responded) VALUES
(N'Vu Thanh Thao', 'thanhthaovu@example.com', '0913111005', N'Group tour inquiry for 15 people to Phu Quoc', N'My family and company are planning a 3D2N trip to Phu Quoc next month. Could Karnel please send us a group discount quote?', 0);
GO
