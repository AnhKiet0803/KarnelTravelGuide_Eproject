# 🌟 KARNEL TRAVEL GUIDE - BACKEND REST API SYSTEM

> **Hệ Thống Cẩm Nang Du Lịch, Đặt Tour Trọn Gói, Khách Sạn, Xe Liên Tỉnh & Thanh Toán PayPal Quốc Tế**  
> Xây dựng trên nền tảng **ASP.NET Core (.NET 10)** với kiến trúc phân tầng chuẩn mực (**Layered Clean Architecture**), tích hợp toàn bộ **63 Tỉnh/Thành phố**, **315 Điểm tham quan**, **99 Khách sạn & Resort**, **62 Tuyến vận chuyển liên tỉnh** và quy trình thanh toán **PayPal REST API v2**.

---

## 📑 MỤC LỤC
1. [Tổng Quan Dự Án](#1-tổng-quan-dự-án)
2. [Kiến Trúc Phân Tầng (Layered Architecture)](#2-kiến-trúc-phân-tầng-layered-architecture)
3. [Cấu Trúc Thư Mục Dự Án](#3-cấu-trúc-thư-mục-dự-án)
4. [Tài Liệu Chi Tiết Từng API Endpoint](#4-tài-liệu-chi-tiết-từng-api-endpoint)
   - [4.1. Xác thực & Tài khoản (Auth API)](#41-xác-thực--tài-khoản-auth-api)
   - [4.2. Điểm Đến & Tỉnh Thành (Locations API)](#42-điểm-đến--tỉnh-thành-locations-api)
   - [4.3. Loại Hình Du Lịch (Category Types API)](#43-loại-hình-du-lịch-category-types-api)
   - [4.4. Điểm Tham Quan Du Lịch (Tourist Spots API)](#44-điểm-tham-quan-du-lịch-tourist-spots-api)
   - [4.5. Khách Sạn, Resort & Nhà Hàng (Service Providers API)](#45-khách-sạn-resort--nhà-hàng-service-providers-api)
   - [4.6. Đội Xe Vận Chuyển (Vehicles API)](#46-đội-xe-vận-chuyển-vehicles-api)
   - [4.7. Tuyến Đường & Chuyến Xe Liên Tỉnh (Transport API)](#47-tuyến-đường--chuyến-xe-liên-tỉnh-transport-api)
   - [4.8. Gói Tour Trọn Gói (Tours API)](#48-gói-tour-trọn-gói-tours-api)
   - [4.9. Chương Trình Khuyến Mãi (Promotions API)](#49-chương-trình-khuyến-mãi-promotions-api)
   - [4.10. Đặt Chỗ & Giữ Suất (Bookings API)](#410-đặt-chỗ--giữ-suất-bookings-api)
   - [4.11. Thanh Toán PayPal Quốc Tế (PayPal API)](#411-thanh-toán-paypal-quốc-tế-paypal-api)
   - [4.12. Thông Báo Người Dùng (Notifications API)](#412-thông-báo-người-dùng-notifications-api)
   - [4.13. Đánh Giá & Nhận Xét (Feedbacks API)](#413-đánh-giá--nhận-xét-feedbacks-api)
   - [4.14. Liên Hệ & Tư Vấn (Contacts API)](#414-liên-hệ--tư-vấn-contacts-api)
   - [4.15. Lưu Trữ Tệp Tin (File Storage API)](#415-lưu-trữ-tệp-tin-file-storage-api)
   - [4.16. Nhật Ký Hệ Thống (System Logs API)](#416-nhật-ký-hệ-thống-system-logs-api)
5. [Cơ Chế Nghiệp Vụ Tự Động Hóa (Background Workers)](#5-cơ-chế-nghiệp-vụ-tự-động-hóa-background-workers)
6. [Tập Dữ Liệu Mẫu Toàn Diện (Seed Data)](#6-tập-dữ-liệu-mẫu-toàn-diện-seed-data)
7. [Hướng Dẫn Cài Đặt & Khởi Chạy](#7-hướng-dẫn-cài-đặt--khởi-chạy)

---

## 1. TỔNG QUAN DỰ ÁN

**Karnel Travel Guide Backend** là hệ sinh thái dịch vụ du lịch toàn diện tại Việt Nam, phục vụ du khách trong và ngoài nước với đơn vị tiền tệ chuẩn hóa **USD (`DECIMAL(10, 2)`)**.

### Các Tính Năng Nòng Cốt:
- **Cẩm nang 63 tỉnh thành & 315 thắng cảnh**: Khám phá danh lam thắng cảnh, văn hóa, ẩm thực, giờ mở cửa, giá vé.
- **Tour trọn gói thông minh**: Lịch trình chi tiết từng ngày, điểm tham quan liên kết, khách sạn và phương tiện di chuyển đi kèm.
- **Hệ thống giá động & Flash Sale**: View `vw_TourEffectivePrices` tự động tính giá ưu đãi theo thời gian thực và tự động hoàn về giá chuẩn khi hết suất khuyến mãi hoặc quá hạn.
- **Giữ chỗ tự động 5 phút (Hold Timer)**: Khi người dùng đặt tour/phòng/xe, hệ thống tạm giữ chỗ trong 5 phút. Nếu không hoàn tất thanh toán, `BookingExpirationWorker` chạy nền tự động hủy đơn và hoàn trả số lượng khả dụng.
- **Cổng thanh toán quốc tế PayPal REST API v2**: Tạo order, capture tiền thực tế, kích hoạt Stored Procedure `sp_ConfirmPaymentSuccess` để xác nhận thanh toán nguyên tử (atomic transaction).
- **Hàng đợi thông báo & Email tự động**: Gửi email hóa đơn ngay khi thanh toán; quét tự động trước 1 ngày khởi hành để gửi email nhắc nhở du khách qua `DepartureReminderWorker`.

---

## 2. KIẾN TRÚC PHÂN TẦNG (LAYERED ARCHITECTURE)

Dự án áp dụng mô hình **N-Tier Layered Architecture** (kế thừa tiêu chuẩn kiến trúc từ `T2507E` và `ITsupport`), đảm bảo tính độc lập giữa các tầng (**SoC - Separation of Concerns**), dễ bảo trì, mở rộng và kiểm thử:

```
+---------------------------------------------------------------------------------------+
|                                    CLIENT LAYER                                       |
|                  (Web Frontend React/Vue/Angular, Mobile App, Postman)                |
+-------------------------------------------+-------------------------------------------+
                                            | (HTTP / RESTful API / JSON / JWT)
                                            v
+---------------------------------------------------------------------------------------+
|                           PRESENTATION LAYER (Controllers)                            |
|  - Định tuyến (Routing), Model Binding & Validation                                   |
|  - Xác thực & Phân quyền [Authorize], [Authorize(Roles = "Admin")]                   |
|  - Chuẩn hóa định dạng phản hồi qua ApiResult<T> và PagedResult<T>                    |
+-------------------------------------------+-------------------------------------------+
                                            |
                                            v
+---------------------------------------------------------------------------------------+
|                         APPLICATION & BUSINESS SERVICE LAYER                          |
|  - Dịch vụ nghiệp vụ (AuthService, TourService, BookingService, PaypalService,...)   |
|  - Tích hợp bên thứ ba (PayPal REST API v2, SMTP Email, Firebase Messaging)          |
|  - Ánh xạ DTO <-> Entity thông qua AutoMapper (AutoMapperProfiles)                    |
|  - Xử lý tiến trình nền: BookingExpirationWorker (5 min hold), DepartureReminderWorker |
+-------------------------------------------+-------------------------------------------+
                                            |
                                            v
+---------------------------------------------------------------------------------------+
|                             DATA ACCESS / REPOSITORY LAYER                            |
|  - Mẫu thiết kế Repository Pattern (IBaseRepository<T>, UserRepository,...)         |
|  - Truy vấn tối ưu hóa (AsNoTracking, Include, Paged Queries)                         |
|  - Đóng gói logic Stored Procedure (sp_ConfirmPaymentSuccess, sp_GetAvailableRooms)   |
+-------------------------------------------+-------------------------------------------+
                                            |
                                            v
+---------------------------------------------------------------------------------------+
|                                  INFRASTRUCTURE LAYER                                 |
|  - Entity Framework Core 10 (KarnelTravelGuideDbContext)                              |
|  - Lưu trữ tệp tin cục bộ / Cloud Storage (IFileStorageProvider)                      |
|  - Microsoft SQL Server 2022 (25 Tables, 1 View, 4 Stored Procedures)                 |
+---------------------------------------------------------------------------------------+
```

### Luồng Dữ Liệu Chi Tiết:
1. **Client** gửi Request kèm JWT Bearer Token tại Header.
2. **Controller** tiếp nhận Request, kiểm tra tính hợp lệ (`ModelState`), trích xuất thông tin người dùng từ `ClaimsPrincipal` và chuyển giao sang **Service**.
3. **Service** thực hiện các quy tắc nghiệp vụ (tính giá tour, kiểm tra mã giảm giá, kiểm tra suất trống, liên lạc PayPal API).
4. **Repository** nhận chỉ thị từ Service, thực thi truy vấn LINQ hoặc gọi Stored Procedure qua **DbContext**.
5. **Database (SQL Server)** lưu trữ hoặc trả về dữ liệu.
6. Kết quả được **AutoMapper** chuyển đổi sang DTO tương ứng và bọc trong vỏ bọc chuẩn `ApiResult<T>` trước khi trả về Client.

---

## 3. CẤU TRÚC THƯ MỤC DỰ ÁN

```
d:\Karnel Travel Guide Project\KarnelTravelGuide_BE\KarnelTravelGuide_BE\
│
├── Controllers/                  # Tầng giao diện API (16 Controllers)
│   ├── AuthController.cs
│   ├── BookingsController.cs
│   ├── CategoryTypesController.cs
│   ├── ContactsController.cs
│   ├── FeedbacksController.cs
│   ├── FileStorageController.cs
│   ├── LocationsController.cs
│   ├── NotificationsController.cs
│   ├── PaypalController.cs
│   ├── PromotionsController.cs
│   ├── ServiceProvidersController.cs
│   ├── SystemLogsController.cs
│   ├── TouristSpotsController.cs
│   ├── ToursController.cs
│   ├── TransportController.cs
│   └── VehiclesController.cs
│
├── Services/                     # Tầng nghiệp vụ (Interfaces & Implementations)
│   ├── IAuthService.cs           -> Impl/AuthService.cs
│   ├── IBookingService.cs        -> Impl/BookingService.cs
│   ├── ICategoryTypeService.cs   -> Impl/CategoryTypeService.cs
│   ├── IContactService.cs        -> Impl/ContactService.cs
│   ├── IEmailService.cs          -> Impl/EmailService.cs
│   ├── IFeedbackService.cs       -> Impl/FeedbackService.cs
│   ├── IFileService.cs           -> Impl/FileService.cs
│   ├── ILocationService.cs       -> Impl/LocationService.cs
│   ├── INotificationService.cs   -> Impl/NotificationService.cs
│   ├── IPaypalService.cs         -> Impl/PaypalService.cs (PayPal REST API v2)
│   ├── IPromotionService.cs      -> Impl/PromotionService.cs
│   ├── IServiceProviderService.cs-> Impl/ServiceProviderService.cs
│   ├── ISystemLogService.cs      -> Impl/SystemLogService.cs
│   ├── ITokenService.cs          -> Impl/TokenService.cs (JWT Token Provider)
│   ├── ITourService.cs           -> Impl/TourService.cs
│   ├── ITransportService.cs      -> Impl/TransportService.cs
│   ├── ITouristSpotService.cs    -> Impl/TouristSpotService.cs
│   └── IVehicleService.cs        -> Impl/VehicleService.cs
│
├── Repositories/                 # Tầng truy xuất dữ liệu (Repository Pattern)
│   ├── IBaseRepository.cs        -> Impl/BaseRepository.cs
│   ├── IBookingRepository.cs     -> Impl/BookingRepository.cs
│   ├── ILocationRepository.cs    -> Impl/LocationRepository.cs
│   ├── ITourPackageRepository.cs -> Impl/TourPackageRepository.cs
│   ├── IUserRepository.cs        -> Impl/UserRepository.cs
│   └── ... (Toàn bộ 16 Repositories tương ứng)
│
├── Entities/                     # 25 Thực thể CSDL & 1 Entity View
│   ├── User.cs                   ├── TouristSpot.cs
│   ├── Location.cs               ├── ServiceProvider.cs
│   ├── CategoryType.cs           ├── ServiceItem.cs
│   ├── Vehicle.cs                ├── TransportRoute.cs
│   ├── Schedule.cs               ├── TourPackage.cs
│   ├── TourItinerary.cs          ├── TourSpot.cs
│   ├── TourIncludedService.cs    ├── TourDeparture.cs
│   ├── Promotion.cs              ├── PromotionTarget.cs
│   ├── Booking.cs                ├── BookingDetail.cs
│   ├── Payment.cs                ├── EmailLog.cs
│   ├── Notification.cs           ├── Feedback.cs
│   ├── Contact.cs                ├── MediaGallery.cs
│   ├── SystemLog.cs              └── TourEffectivePrice.cs (View)
│
├── DTOs/                         # Data Transfer Objects chuẩn hóa theo từng module
│   ├── Auth/                     ├── Booking/
│   ├── Common/                   ├── Location/
│   ├── Tour/                     ├── TouristSpot/
│   ├── ServiceProvider/          ├── Transport/
│   ├── Vehicle/                  ├── Promotion/
│   ├── Payment/                  ├── Notification/
│   ├── Feedback/                 ├── Contact/
│   └── Files/
│
├── Messaging/                    # Các tác vụ nền (Background Hosted Services)
│   ├── BookingExpirationWorker.cs (Tự động hủy đơn giữ chỗ quá 5 phút)
│   └── DepartureReminderWorker.cs (Quét & gửi Email nhắc nhở trước 1 ngày khởi hành)
│
├── Data/                         # EF Core DbContext & Seed Data
│   ├── KarnelTravelGuideDbContext.cs
│   └── DbSeeder.cs
│
├── Mappings/                     # Cấu hình ánh xạ AutoMapper
│   └── AutoMapperProfiles.cs
│
├── Storages/                     # Xử lý lưu trữ tệp (IFileStorageProvider)
│   ├── IFileStorageProvider.cs
│   └── LocalStorageProvider.cs
│
├── Models/                       # Mẫu phản hồi chuẩn API
│   ├── ApiResult.cs              (Chuẩn kết quả: isSuccess, code, message, data, errors)
│   └── PagedResult.cs            (Phân trang: items, totalCount, page, pageSize, totalPages)
│
├── init.sql                      # Kịch bản DDL 25 bảng, 1 View, 4 SPs & Full Seed Data
├── KarnelTravelGuide_SeedData.sql# Script nạp toàn bộ 63 tỉnh, 315 điểm, 99 khách sạn
├── docker-compose.yml            # Docker container chạy SQL Server 2022
├── KarnelTravelGuide_BE.http     # Kịch bản test HTTP Request đầy đủ
└── Program.cs                    # Cấu hình DI, Middleware, Swagger, JWT Bearer
```

---

## 4. TÀI LIỆU CHI TIẾT TỪNG API ENDPOINT

Tất cả các API đều trả về kết quả theo chuẩn **`ApiResult<T>`**:
```json
{
  "isSuccess": true,
  "code": "SUCCESS",
  "message": "Thông điệp phản hồi",
  "data": { ... },
  "errors": null,
  "timestamp": "2026-11-18T20:00:00Z"
}
```

---

### 4.1. Xác thực & Tài khoản (Auth API)
**Base Path:** `/api/auth`

| Phương thức | Đường dẫn | Phân quyền | Mô tả chi tiết chức năng |
| :--- | :--- | :--- | :--- |
| `POST` | `/api/auth/register` | Công khai | Đăng ký tài khoản người dùng mới (`role = 'User'`). Kiểm tra trùng lặp email và username, mã hóa mật khẩu theo chuẩn PBKDF2 của ASP.NET Core Identity. |
| `POST` | `/api/auth/login` | Công khai | Đăng nhập hệ thống bằng username hoặc email. Hỗ trợ cơ chế tự động nâng cấp hash mật khẩu cho các tài khoản seed data, trả về JWT Access Token thời hạn 7 ngày. |
| `GET` | `/api/auth/me` | User / Admin | Lấy thông tin cá nhân của tài khoản đang đăng nhập thông qua JWT token (User ID, Username, Email, Họ tên, Quyền hạn, Device Token). |
| `PUT` | `/api/auth/profile` | User / Admin | Cập nhật thông tin hồ sơ người dùng (họ và tên, số điện thoại liên lạc, địa chỉ nơi ở, device token cho push notification). |
| `PUT` | `/api/auth/change-password` | User / Admin | Thay đổi mật khẩu tài khoản. Yêu cầu nhập mật khẩu cũ và xác thực mật khẩu mới hợp lệ. |
| `GET` | `/api/auth/users` | **Admin** | Lấy danh sách toàn bộ tài khoản trong hệ thống có phân trang (`page`, `pageSize`) và hỗ trợ tìm kiếm theo từ khóa. |
| `PUT` | `/api/auth/users/{id}/status` | **Admin** | Khóa hoặc kích hoạt lại tài khoản người dùng (`is_active = 0` hoặc `1`). |

---

### 4.2. Điểm Đến & Tỉnh Thành (Locations API)
**Base Path:** `/api/locations`

| Phương thức | Đường dẫn | Phân quyền | Mô tả chi tiết chức năng |
| :--- | :--- | :--- | :--- |
| `GET` | `/api/locations` | Công khai | Lấy danh sách toàn bộ 63 tỉnh thành Việt Nam. Hỗ trợ lọc theo vùng miền (`Miền Bắc`, `Miền Trung`, `Miền Nam`). |
| `GET` | `/api/locations/{id}` | Công khai | Lấy thông tin chi tiết một tỉnh/thành phố theo ID (tên tỉnh, vùng miền, ảnh thumbnail, mô tả khái quát). |
| `POST` | `/api/locations` | **Admin** | Thêm mới một tỉnh/thành phố vào danh mục hệ thống. |
| `PUT` | `/api/locations/{id}` | **Admin** | Cập nhật thông tin điểm đến (tên, vùng miền, ảnh đại diện, bài giới thiệu). |
| `DELETE` | `/api/locations/{id}` | **Admin** | Xóa tỉnh/thành phố khỏi hệ thống (kiểm tra ràng buộc khóa ngoại trước khi xóa). |

---

### 4.3. Loại Hình Du Lịch (Category Types API)
**Base Path:** `/api/category-types`

| Phương thức | Đường dẫn | Phân quyền | Mô tả chi tiết chức năng |
| :--- | :--- | :--- | :--- |
| `GET` | `/api/category-types` | Công khai | Lấy danh sách 5 loại hình du lịch cốt lõi (Du lịch biển đảo, Văn hóa lịch sử, Nghỉ dưỡng cao cấp, Sinh thái tự nhiên, Ẩm thực & Trải nghiệm). |
| `GET` | `/api/category-types/{id}` | Công khai | Lấy chi tiết thông tin loại hình du lịch theo ID. |
| `POST` | `/api/category-types` | **Admin** | Tạo mới một loại hình du lịch. |
| `PUT` | `/api/category-types/{id}` | **Admin** | Chỉnh sửa tên hoặc mô tả của loại hình du lịch. |
| `DELETE` | `/api/category-types/{id}` | **Admin** | Xóa loại hình du lịch khỏi hệ thống. |

---

### 4.4. Điểm Tham Quan Du Lịch (Tourist Spots API)
**Base Path:** `/api/touristspots`

| Phương thức | Đường dẫn | Phân quyền | Mô tả chi tiết chức năng |
| :--- | :--- | :--- | :--- |
| `GET` | `/api/touristspots` | Công khai | Lấy danh sách 315 điểm du lịch. Hỗ trợ phân trang, tìm kiếm từ khóa theo tên (`keyword`), lọc theo tỉnh thành (`locationId`) hoặc loại hình (`categoryId`). |
| `GET` | `/api/touristspots/featured` | Công khai | Lấy danh sách các điểm tham quan nổi bật được tuyển chọn (`is_featured = 1`) hiển thị tại trang chủ. |
| `GET` | `/api/touristspots/{id}` | Công khai | Xem toàn bộ bài viết hướng dẫn chi tiết về danh lam thắng cảnh, tóm tắt ngắn, giờ mở cửa, giá vé tham khảo, địa chỉ và ảnh đại diện. |
| `POST` | `/api/touristspots` | **Admin** | Thêm mới một điểm du lịch tham quan vào cơ sở dữ liệu. |
| `PUT` | `/api/touristspots/{id}` | **Admin** | Cập nhật thông tin bài viết, giá vé, giờ mở cửa của điểm du lịch. |
| `DELETE` | `/api/touristspots/{id}` | **Admin** | Xóa điểm du lịch khỏi hệ thống. |

---

### 4.5. Khách Sạn, Resort & Nhà Hàng (Service Providers API)
**Base Path:** `/api/service-providers`

| Phương thức | Đường dẫn | Phân quyền | Mô tả chi tiết chức năng |
| :--- | :--- | :--- | :--- |
| `GET` | `/api/service-providers` | Công khai | Lấy danh sách 99 cơ sở lưu trú và ẩm thực. Phân trang, lọc theo tỉnh thành (`locationId`), loại hình (`HOTEL`, `RESORT`, `RESTAURANT`), xếp hạng sao (`starRating`). |
| `GET` | `/api/service-providers/{id}` | Công khai | Xem chi tiết khách sạn/nhà hàng: chính sách check-in/out, tiện nghi (Wifi, hồ bơi,...), khoảng giá USD và danh sách các hạng phòng (Service Items). |
| `GET` | `/api/service-providers/{id}/available-rooms` | Công khai | **Kiểm tra phòng trống thực tế**: Gọi Stored Procedure `sp_GetAvailableRooms` tính toán số phòng còn lại trong khoảng ngày `checkIn` đến `checkOut` sau khi đã trừ các đơn đang giữ chỗ và đã thanh toán. |
| `POST` | `/api/service-providers` | **Admin** | Đăng ký đối tác khách sạn / resort / nhà hàng mới vào hệ thống. |
| `PUT` | `/api/service-providers/{id}` | **Admin** | Cập nhật thông tin, tiện ích, chính sách của nhà cung cấp dịch vụ. |
| `DELETE` | `/api/service-providers/{id}` | **Admin** | Tạm ngưng hoạt động hoặc xóa nhà cung cấp dịch vụ. |
| `POST` | `/api/service-providers/{id}/items` | **Admin** | Thêm hạng phòng mới hoặc gói ẩm thực (ServiceItem) với sức chứa, số lượng phòng và giá bán USD. |
| `PUT` | `/api/service-providers/items/{itemId}` | **Admin** | Chỉnh sửa giá phòng, số lượng phòng hoặc mô tả hạng phòng. |
| `DELETE` | `/api/service-providers/items/{itemId}` | **Admin** | Xóa hạng phòng / dịch vụ con. |

---

### 4.6. Đội Xe Vận Chuyển (Vehicles API)
**Base Path:** `/api/vehicles`

| Phương thức | Đường dẫn | Phân quyền | Mô tả chi tiết chức năng |
| :--- | :--- | :--- | :--- |
| `GET` | `/api/vehicles` | Công khai | Lấy danh sách các phương tiện du lịch trong hệ thống (Xe Limousine 9-11 chỗ, Xe Universe 45 chỗ, Transit 16 chỗ,...). |
| `GET` | `/api/vehicles/{id}` | Công khai | Xem thông tin chi tiết một phương tiện: Biển số xe, số ghế, tiện nghi trên xe (cổng sạc, ghế bọc da massage, wifi). |
| `POST` | `/api/vehicles` | **Admin** | Thêm phương tiện mới vào đội xe vận chuyển du lịch. |
| `PUT` | `/api/vehicles/{id}` | **Admin** | Cập nhật tiện nghi, số ghế hoặc trạng thái hoạt động của xe. |
| `DELETE` | `/api/vehicles/{id}` | **Admin** | Xóa phương tiện khỏi đội xe. |

---

### 4.7. Tuyến Đường & Chuyến Xe Liên Tỉnh (Transport API)
**Base Path:** `/api/transport`

| Phương thức | Đường dẫn | Phân quyền | Mô tả chi tiết chức năng |
| :--- | :--- | :--- | :--- |
| `GET` | `/api/transport/routes` | Công khai | Lấy danh sách 62 tuyến vận chuyển liên tỉnh kết nối các vùng miền (khoảng cách km, thời gian di chuyển dự kiến). |
| `GET` | `/api/transport/schedules` | Công khai | Tìm kiếm chuyến xe mở bán theo ngày đi (`departureDate`), điểm xuất phát (`departureLocationId`) và điểm đến (`destinationLocationId`). |
| `GET` | `/api/transport/schedules/{id}` | Công khai | Lấy chi tiết chuyến xe: số ghế còn trống (`available_seats`), giờ xuất phát, giờ đến, điểm đón trả khách, giá vé USD. |
| `POST` | `/api/transport/routes` | **Admin** | Tạo mới tuyến vận chuyển kết nối giữa 2 tỉnh thành. |
| `POST` | `/api/transport/schedules` | **Admin** | Mở bán chuyến xe mới cho một tuyến đường với xe và lịch trình cụ thể. |
| `PUT` | `/api/transport/schedules/{id}` | **Admin** | Chỉnh sửa giá vé, giờ chạy hoặc trạng thái chuyến xe (`Còn chỗ`, `Hết chỗ`, `Hủy`). |
| `DELETE` | `/api/transport/schedules/{id}` | **Admin** | Hủy chuyến xe mở bán. |

---

### 4.8. Gói Tour Trọn Gói (Tours API)
**Base Path:** `/api/tours`

| Phương thức | Đường dẫn | Phân quyền | Mô tả chi tiết chức năng |
| :--- | :--- | :--- | :--- |
| `GET` | `/api/tours` | Công khai | Lấy danh sách 10 gói Tour trọn gói (2N1Đ, 3N2Đ,...). Hỗ trợ tìm kiếm, lọc theo điểm đến (`destinationLocationId`), khoảng giá. |
| `GET` | `/api/tours/effective-prices` | Công khai | **Bảng giá ưu đãi tự động**: Truy vấn View `vw_TourEffectivePrices` trả về giá bán thực tế (`effective_price`) đã áp dụng khuyến mãi Flash Sale hoặc tự động hoàn về giá chuẩn (`standard_price`) nếu hết suất hoặc hết hạn. |
| `GET` | `/api/tours/{id}` | Công khai | **Chi tiết toàn diện gói Tour**: Trả về Lịch trình từng ngày (`TourItineraries`), danh sách điểm du lịch ghé thăm (`TourSpots`), khách sạn & xe đã bao gồm (`TourIncludedServices`), các đợt khởi hành còn chỗ (`TourDepartures`) và album ảnh (`MediaGalleries`). |
| `POST` | `/api/tours` | **Admin** | Thiết lập gói Tour du lịch mới trọn gói. |
| `PUT` | `/api/tours/{id}` | **Admin** | Cập nhật nội dung, giá chuẩn hoặc mô tả gói Tour. |
| `DELETE` | `/api/tours/{id}` | **Admin** | Xóa gói Tour khỏi danh mục. |
| `POST` | `/api/tours/{id}/departures` | **Admin** | Mở đợt khởi hành mới cho Tour (ngày đi, ngày về, số chỗ mở bán). |
| `PUT` | `/api/tours/departures/{departureId}` | **Admin** | Điều chỉnh số suất hoặc trạng thái của đợt khởi hành. |

---

### 4.9. Chương Trình Khuyến Mãi (Promotions API)
**Base Path:** `/api/promotions`

| Phương thức | Đường dẫn | Phân quyền | Mô tả chi tiết chức năng |
| :--- | :--- | :--- | :--- |
| `GET` | `/api/promotions` | Công khai | Lấy danh sách các mã khuyến mãi đang có hiệu lực (Flash sale, giảm theo % hoặc giảm tiền cố định USD, giới hạn suất `max_usage_slots`). |
| `GET` | `/api/promotions/check` | Công khai | Kiểm tra tính hợp lệ của mã giảm giá khi áp dụng cho một Tour hoặc dịch vụ (`promoCode`, `targetType`, `targetEntityId`). |
| `POST` | `/api/promotions` | **Admin** | Tạo mới chiến dịch khuyến mãi với số suất giới hạn và thời gian bắt đầu/kết thúc. |
| `PUT` | `/api/promotions/{id}` | **Admin** | Chỉnh sửa thông tin khuyến mãi. |
| `DELETE` | `/api/promotions/{id}` | **Admin** | Vô hiệu hóa hoặc xóa mã khuyến mãi. |

---

### 4.10. Đặt Chỗ & Giữ Suất (Bookings API)
**Base Path:** `/api/bookings`

| Phương thức | Đường dẫn | Phân quyền | Mô tả chi tiết chức năng |
| :--- | :--- | :--- | :--- |
| `POST` | `/api/bookings` | User / Admin | **Tạo đơn đặt dịch vụ**: Đặt Tour, Khách sạn hoặc Vé xe. Hệ thống kiểm tra chỗ trống, tự động tạo mã Booking duy nhất (`BK-YYYYMMDD-XXXX`), áp dụng mã giảm giá nếu có, thiết lập trạng thái `Giữ chỗ` và tính hạn giữ chỗ 5 phút (`hold_expires_at = NOW + 5 phút`). Tự động trừ suất khả dụng. |
| `GET` | `/api/bookings/{id}` | User / Admin | Xem chi tiết đơn đặt chỗ: thông tin người đặt, chi tiết dịch vụ đi kèm, tổng tiền gốc, số tiền giảm, tổng thanh toán và thời gian giữ chỗ còn lại. |
| `GET` | `/api/bookings/my-bookings` | User / Admin | Xem toàn bộ lịch sử các đơn đặt tour, phòng khách sạn và vé xe của chính tài khoản đang đăng nhập. |
| `GET` | `/api/bookings` | **Admin** | Quản lý, tra cứu và lọc toàn bộ đơn đặt của tất cả người dùng trong hệ thống theo trạng thái (`Giữ chỗ`, `Đã thanh toán`, `Hủy`, `Hoàn thành`). |
| `PUT` | `/api/bookings/{id}/cancel` | User / Admin | Chủ động hủy đơn đặt chỗ. Hệ thống hoàn trả ngay lập tức số lượng vé/suất tour/phòng khách sạn về kho khả dụng. |

---

### 4.11. Thanh Toán PayPal Quốc Tế (PayPal API)
**Base Path:** `/api/paypal`

| Phương thức | Đường dẫn | Phân quyền | Mô tả chi tiết chức năng |
| :--- | :--- | :--- | :--- |
| `POST` | `/api/paypal/create-order` | User / Admin | **Tạo giao dịch PayPal Order (USD)**: Nhận `bookingId`, xác thực đơn hàng còn trong thời hạn 5 phút giữ chỗ. Gọi PayPal API v2 (`/v2/checkout/orders`) với `intent = "CAPTURE"`, lưu `paypal_order_id` vào CSDL và trả về đường dẫn phê duyệt (`approvalUrl`) để du khách chuyển tiếp đến giao diện PayPal. |
| `POST` | `/api/paypal/capture-order` | User / Admin | **Capture & Hoàn tất thanh toán**: Nhận `paypalOrderId` khi du khách đồng ý thanh toán trên PayPal. Gọi `/v2/checkout/orders/{id}/capture`. Sau khi tiền về tài khoản thương nhân, hệ thống kích hoạt Stored Procedure **`sp_ConfirmPaymentSuccess`** để: Chuyển Booking sang `Đã thanh toán`, tạo bản ghi `Payments`, ghi nhận doanh thu, tăng số suất khuyến mãi đã dùng và tự động đưa Email xác nhận vào hàng đợi `EmailLogs`. |

---

### 4.12. Thông Báo Người Dùng (Notifications API)
**Base Path:** `/api/notifications`

| Phương thức | Đường dẫn | Phân quyền | Mô tả chi tiết chức năng |
| :--- | :--- | :--- | :--- |
| `GET` | `/api/notifications` | User / Admin | Lấy danh sách các thông báo của người dùng (thông báo thanh toán thành công, thông báo hủy đơn, nhắc nhở trước ngày khởi hành). |
| `PUT` | `/api/notifications/{id}/read` | User / Admin | Đánh dấu một thông báo cụ thể là đã đọc (`is_read = 1`). |
| `PUT` | `/api/notifications/read-all` | User / Admin | Đánh dấu tất cả thông báo trong hộp thư của người dùng là đã đọc. |

---

### 4.13. Đánh Giá & Nhận Xét (Feedbacks API)
**Base Path:** `/api/feedbacks`

| Phương thức | Đường dẫn | Phân quyền | Mô tả chi tiết chức năng |
| :--- | :--- | :--- | :--- |
| `GET` | `/api/feedbacks` | Công khai | Lấy danh sách các đánh giá đã được duyệt (`is_approved = 1`) cho một mục tiêu (`targetType = 'TOUR' | 'SPOT' | 'PROVIDER'`, `targetId`). |
| `POST` | `/api/feedbacks` | User / Admin | Gửi đánh giá trải nghiệm thực tế (Điểm sao từ 1 đến 5, tiêu đề, nội dung nhận xét). |
| `PUT` | `/api/feedbacks/{id}/approve` | **Admin** | Phê duyệt hoặc ẩn đánh giá của khách hàng nhằm bảo đảm chất lượng nội dung cộng đồng. |

---

### 4.14. Liên Hệ & Tư Vấn (Contacts API)
**Base Path:** `/api/contacts`

| Phương thức | Đường dẫn | Phân quyền | Mô tả chi tiết chức năng |
| :--- | :--- | :--- | :--- |
| `POST` | `/api/contacts` | Công khai | Gửi yêu cầu tư vấn tour đoàn, liên hệ hợp tác hoặc góp ý dịch vụ (họ tên, email, số điện thoại, tiêu đề, lời nhắn). |
| `GET` | `/api/contacts` | **Admin** | Lấy danh sách toàn bộ các yêu cầu liên hệ từ khách hàng gửi về. |
| `PUT` | `/api/contacts/{id}/respond` | **Admin** | Cập nhật trạng thái đã liên hệ / phản hồi cho khách hàng (`is_responded = 1`). |

---

### 4.15. Lưu Trữ Tệp Tin (File Storage API)
**Base Path:** `/api/files`

| Phương thức | Đường dẫn | Phân quyền | Mô tả chi tiết chức năng |
| :--- | :--- | :--- | :--- |
| `POST` | `/api/files/upload` | User / Admin | Tải lên hình ảnh đại diện, ảnh bài viết (hỗ trợ JPG, JPEG, PNG, WEBP, GIF tối đa 10MB). Tệp được lưu trữ an toàn trong `wwwroot/uploads` và sinh đường dẫn URL tuyệt đối có thể truy cập qua trình duyệt. |

---

### 4.16. Nhật Ký Hệ Thống (System Logs API)
**Base Path:** `/api/system-logs`

| Phương thức | Đường dẫn | Phân quyền | Mô tả chi tiết chức năng |
| :--- | :--- | :--- | :--- |
| `GET` | `/api/system-logs` | **Admin** | Truy vấn lịch sử kiểm toán bảo mật (Audit Log): các hành động quan trọng (Đăng nhập, Tạo đơn, Thanh toán, Hủy vé), địa chỉ IP, User Agent và thời gian thực hiện. |

---

## 5. CƠ CHẾ NGHIỆP VỤ TỰ ĐỘNG HÓA (BACKGROUND WORKERS)

Hệ thống tích hợp 2 tiến trình nền chạy ngầm độc lập thông qua `IHostedService` / `BackgroundService`:

### 5.1. Bộ Xử Lý Hủy Đơn Giữ Chỗ Quá Hạn (`BookingExpirationWorker`)
- **Tần suất quét:** Mỗi 1 phút một lần.
- **Nghiệp vụ:**
  - Tự động tìm kiếm các đơn đặt (`Bookings`) có trạng thái `Giữ chỗ` và `hold_expires_at <= GETDATE()`.
  - Gọi Stored Procedure `sp_ReleaseExpiredBookings`.
  - Chuyển trạng thái đơn thành `Hủy` kèm lý do *"Hết thời hạn thanh toán (5 phút)"*.
  - Tự động cộng trả lại số chỗ đã giữ vào `available_slots` (đối với Tour), `available_seats` (đối với Chuyến xe) và giải phóng phòng khách sạn.

### 5.2. Bộ Xử Lý Gửi Email & Nhắc Nhở Khởi Hành (`DepartureReminderWorker`)
- **Tần suất quét:** Mỗi 30 phút một lần.
- **Nghiệp vụ:**
  - Kích hoạt Stored Procedure `sp_QueueDepartureReminderEmails`.
  - Quét toàn bộ các đơn đặt tour hoặc vé xe đã thanh toán thành công có ngày khởi hành vào **ngày mai** (`DATEADD(DAY, 1, TODAY)`).
  - Tự động tạo bản ghi thông báo trong bảng `Notifications` và đưa email hướng dẫn chuẩn bị hành lý vào hàng đợi `EmailLogs`.
  - Quét các email chưa gửi (`is_sent = 0`) trong bảng `EmailLogs` và dispatch qua dịch vụ SMTP.

---

## 6. TẬP DỮ LIỆU MẪU TOÀN DIỆN (SEED DATA)

Toàn bộ dữ liệu được lưu trữ trong 2 tệp script:
- `KarnelTravelGuide_SeedData.sql`: Script dữ liệu độc lập.
- `init.sql`: Script tổng hợp toàn diện (Schema DDL + 4 Stored Procedures + 1 View + Toàn bộ Seed Data).

### Chi Tiết Khối Lượng Dữ Liệu:
1. **22 Tài khoản người dùng (Users):**
   - **1 Quản trị viên tối cao (Admin):**  
     - Username: `admin_kiet`  
     - Email: `doananhkiet832002@gmail.com`  
     - Họ tên: `Đoàn Anh Kiệt`  
     - Mật khẩu đăng nhập: `Admin@123456`
   - **1 Người dùng chính (Primary User):**  
     - Username: `gohanadesu`  
     - Email: `gohanadesu12345@gmail.com`  
     - Họ tên: `Nguyễn Gia Hân`  
     - Mật khẩu đăng nhập: `User@123456`
   - **20 Thành viên thực tế khác:** `minhanh_ng`, `hoangnam_tr`, `thuha_le`, `quocbao_ph`, `thanhthao_vu`, `ducanh_ho`, `ngocmai_do`, `tuanminh_bui`, `khanhlinh_ng`, `vantrung_dg`, `phuongthao_ly`, `quanghuy_tr`, `baotram_vo`, `hainam_dinh`, `hongnhung_phan`, `anhkhoa_dang`, `myduyen_chau`, `giabao_lam`, `thuytrang_mai`, `hoangphuc_ta`.  
     *(Mật khẩu mặc định: `User@123456` hoặc tên tài khoản)*.
2. **63 Tỉnh/Thành phố (Locations):** Đầy đủ 63 tỉnh thành từ Hà Nội, Quảng Ninh, Đà Nẵng, Khánh Hòa, TP. Hồ Chí Minh đến Cần Thơ, Kiên Giang,... được phân chia rõ ràng theo 3 miền.
3. **5 Loại hình du lịch (CategoryTypes):** Du lịch biển đảo, Văn hóa lịch sử, Nghỉ dưỡng & Spa cao cấp, Khám phá sinh thái, Ẩm thực & Trải nghiệm địa phương.
4. **315 Điểm tham quan du lịch (TouristSpots):** Toàn bộ 315 thắng cảnh trích xuất từ dữ liệu thực tế kèm mô tả chi tiết, hình ảnh, bài giới thiệu, giờ mở cửa và giá vé tham khảo.
5. **99 Khách sạn, Resort & Nhà hàng (ServiceProviders):** Phân bổ đồng đều 63 tỉnh thành, tiêu chuẩn từ 3 đến 5 sao với đầy đủ thông tin tiện ích và chính sách.
6. **198 Hạng phòng khách sạn & Bàn tiệc (ServiceItems):** Cung cấp sức chứa, số lượng phòng cụ thể và đơn giá USD.
7. **6 Đội xe du lịch (Vehicles):** Xe Limousine VIP, Universe 45 chỗ, Ford Transit 16 chỗ.
8. **62 Tuyến vận chuyển liên tỉnh (TransportRoutes):** Phủ kín toàn bộ các tuyến huyết mạch trên toàn quốc.
9. **124 Chuyến xe mở bán theo ngày (Schedules):** Đầy đủ thông tin giờ đi, giờ đến, điểm đón trả và giá vé USD.
10. **10 Gói Tour trọn gói (TourPackages):** Đa dạng thời lượng (Hạ Long 2N1Đ, Sapa 3N2Đ, Ninh Bình 2N1Đ, Đà Nẵng 3N2Đ, Huế 2N1Đ, Nha Trang 3N2Đ, Đà Lạt 3N2Đ, Phú Quốc 3N2Đ, Vũng Tàu 2N1Đ, Cần Thơ 2N1Đ) kèm lịch trình chi tiết từng ngày, khách sạn và xe đi kèm.
11. **Khuyến mãi Flash Sale (Promotions):** Mã `HALONG20` (giảm 20% giới hạn 5 suất), `DANANG30` (giảm $30.00 giới hạn 8 suất), `PHUQUOC15` (giảm 15% giới hạn 6 suất).

---

## 7. HƯỚNG DẪN CÀI ĐẶT & KHỞI CHẠY

### 7.1. Yêu Cầu Môi Trường
- **.NET SDK 10.0** (hoặc mới hơn).
- **Microsoft SQL Server 2019/2022** hoặc **Docker Desktop**.
- **Postman** hoặc công cụ **REST Client** trong IDE.

### 7.2. Khởi Chạy Cơ Sở Dữ Liệu Bằng Docker (Cách Nhanh Nhất)
Dự án đã chuẩn bị sẵn tệp `docker-compose.yml`. Chỉ cần mở Terminal tại thư mục dự án và chạy:
```bash
docker compose up -d
```
Container sẽ tự động tải SQL Server 2022, khởi động và thực thi tệp `init.sql` để tạo CSDL `KarnelTravelGuideDB` cùng toàn bộ 25 bảng, Stored Procedures và Seed Data.

### 7.3. Cài Đặt Trực Tiếp Trên SQL Server Local (SSMS / Azure Data Studio)
1. Mở SQL Server Management Studio (SSMS).
2. Mở tệp `init.sql` (hoặc `KarnelTravelGuide_SeedData.sql` nếu đã có cấu trúc bảng).
3. Nhấn **Execute (F5)** để chạy toàn bộ kịch bản.

### 7.4. Cấu Hình Chuỗi Kết Nối (`appsettings.json`)
Kiểm tra cấu hình chuỗi kết nối trong tệp `appsettings.json`:
```json
{
  "ConnectionStrings": {
    "DefaultConnection": "Server=localhost,1433;Database=KarnelTravelGuideDB;User Id=sa;Password=SecurePassword2026!;TrustServerCertificate=True;MultipleActiveResultSets=True;"
  },
  "JwtSettings": {
    "Secret": "KarnelTravelGuide_Super_Secret_Key_For_Jwt_Token_2026_DotNet10_Production_Key_LongEnough",
    "Issuer": "KarnelTravelGuide",
    "Audience": "KarnelTravelGuideClient",
    "ExpiresInMinutes": 10080
  },
  "PaypalSettings": {
    "ClientId": "YOUR_PAYPAL_CLIENT_ID",
    "Secret": "YOUR_PAYPAL_SECRET",
    "Environment": "sandbox"
  }
}
```

### 7.5. Khởi Chạy Ứng Dụng Backend
Mở Terminal tại thư mục `KarnelTravelGuide_BE`:
```bash
dotnet restore
dotnet build
dotnet run
```

### 7.6. Trải Nghiệm Giao Diện Swagger & Test API
Sau khi server khởi động thành công:
- Truy cập giao diện Swagger UI tương tác trực tiếp tại:
  **`http://localhost:5161/swagger`**
- Hoặc mở tệp **`KarnelTravelGuide_BE.http`** trong Visual Studio / VS Code để gửi các request mẫu từ Đăng ký, Đăng nhập, Duyệt Tour, Đặt chỗ đến Thanh toán PayPal.

---

> **Bản quyền © 2026 Karnel Travel Guide Development Team. Đã đăng ký bản quyền.**
