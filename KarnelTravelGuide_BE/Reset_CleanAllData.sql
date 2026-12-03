-- ============================================================================
-- SCRIPT XÓA TOÀN BỘ DỮ LIỆU & RESET ID VỀ 0 (CLEAN ALL DATA)
-- CSDL: KarnelTravelGuideDB
-- Xóa sạch dữ liệu trong cả 25 bảng theo đúng thứ tự khóa ngoại
-- ============================================================================

USE KarnelTravelGuideDB;
GO

SET NOCOUNT ON;
GO

PRINT N'Bắt đầu dọn dẹp toàn bộ dữ liệu CSDL KarnelTravelGuideDB...';

-- 1. Tắt tạm thời kiểm tra ràng buộc khóa ngoại để xóa nhanh và an toàn
EXEC sp_msforeachtable 'ALTER TABLE ? NOCHECK CONSTRAINT ALL';
GO

-- 2. Xóa sạch dữ liệu trong từng bảng
DELETE FROM SystemLogs;
DELETE FROM EmailLogs;
DELETE FROM Notifications;
DELETE FROM Feedbacks;
DELETE FROM Contacts;
DELETE FROM MediaGalleries;
DELETE FROM Payments;
DELETE FROM BookingDetails;
DELETE FROM Bookings;
DELETE FROM PromotionTargets;
DELETE FROM Promotions;
DELETE FROM TourDepartures;
DELETE FROM TourIncludedServices;
DELETE FROM TourSpots;
DELETE FROM TourItineraries;
DELETE FROM TourPackages;
DELETE FROM Schedules;
DELETE FROM TransportRoutes;
DELETE FROM Vehicles;
DELETE FROM ServiceItems;
DELETE FROM ServiceProviders;
DELETE FROM TouristSpots;
DELETE FROM CategoryTypes;
DELETE FROM Locations;
DELETE FROM Users;
GO

-- 3. Reset các cột IDENTITY tự tăng về 0 (để khi nạp lại dữ liệu bắt đầu lại từ 1, 2, 3...)
DBCC CHECKIDENT ('Users', RESEED, 0);
DBCC CHECKIDENT ('Locations', RESEED, 0);
DBCC CHECKIDENT ('CategoryTypes', RESEED, 0);
DBCC CHECKIDENT ('TouristSpots', RESEED, 0);
DBCC CHECKIDENT ('ServiceProviders', RESEED, 0);
DBCC CHECKIDENT ('ServiceItems', RESEED, 0);
DBCC CHECKIDENT ('Vehicles', RESEED, 0);
DBCC CHECKIDENT ('TransportRoutes', RESEED, 0);
DBCC CHECKIDENT ('Schedules', RESEED, 0);
DBCC CHECKIDENT ('TourPackages', RESEED, 0);
DBCC CHECKIDENT ('TourItineraries', RESEED, 0);
DBCC CHECKIDENT ('TourDepartures', RESEED, 0);
DBCC CHECKIDENT ('Promotions', RESEED, 0);
DBCC CHECKIDENT ('PromotionTargets', RESEED, 0);
DBCC CHECKIDENT ('Bookings', RESEED, 0);
DBCC CHECKIDENT ('BookingDetails', RESEED, 0);
DBCC CHECKIDENT ('Payments', RESEED, 0);
DBCC CHECKIDENT ('EmailLogs', RESEED, 0);
DBCC CHECKIDENT ('Notifications', RESEED, 0);
DBCC CHECKIDENT ('Feedbacks', RESEED, 0);
DBCC CHECKIDENT ('Contacts', RESEED, 0);
DBCC CHECKIDENT ('MediaGalleries', RESEED, 0);
DBCC CHECKIDENT ('SystemLogs', RESEED, 0);
GO

-- 4. Bật lại kiểm tra ràng buộc khóa ngoại
EXEC sp_msforeachtable 'ALTER TABLE ? WITH CHECK CHECK CONSTRAINT ALL';
GO

PRINT N'Hoàn tất! Cơ sở dữ liệu KarnelTravelGuideDB hiện đang TRỐNG HOÀN TOÀN (0 bản ghi).';
PRINT N'Bạn có thể tự do nạp script dữ liệu mới vào mà không lo trùng lặp ID hay lỗi khóa ngoại.';
GO
