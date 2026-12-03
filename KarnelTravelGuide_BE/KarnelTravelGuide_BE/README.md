### thêm tài khoản paypal, database và gmail
database tự tạo tên đăng nhập và mật khẩu
file `appsettings.json` chỉ là khung mẫu, cần lấy tài khoản paypal và email thật r điền trog file `appsettings.Development.json`
tạo file .env để chứa mật khẩu của database, docker sẽ tự lấy mật khẩu của database từ file .env

### Chạy docker
dùng lệnh`docker compose up -d` để tạo, nếu đã có thì dùng lệnh `docker compose down -v` rồi tạo lại 

### cài api key cho chat AI
mở gg AI studio tạo key api
mở terminal trỏ vào thư mục con nơi chứ file .csproj
mở nuget cài `Google.GenAI`
cài xog thì chạy 2 lệnh `dotnet user-secrets init`, ` dotnet user-secrets set "Gemini:ApiKey" "DÁN_KEY_AIza_CỦA_BẠN_VÀO_ĐÂY" `
kiểm tra xem đã có key api của gg AI studio `dotnet user-secrets list`

## Các gói Backend (`KarnelTravelGuide_BE`)

| Gói NuGet | Phiên bản | Chức năng |
| `Microsoft.EntityFrameworkCore` | `10.0.14` | ORM thao tác cơ sở dữ liệu |
| `Microsoft.EntityFrameworkCore.SqlServer` | `10.0.14` | Driver kết nối SQL Server |
| `Microsoft.EntityFrameworkCore.Relational` | `10.0.14` | Hỗ trợ truy vấn quan hệ EF Core |
| `Microsoft.EntityFrameworkCore.Abstractions` | `10.0.14` | Abstractions cho EF Core |
| `Microsoft.EntityFrameworkCore.Tools` | `10.0.14` | Công cụ CLI cho EF Core |
| `Microsoft.AspNetCore.Authentication.JwtBearer` | `10.0.14` | Xác thực người dùng bằng JWT Bearer Token |
| `Microsoft.AspNetCore.OpenApi` | `10.0.14` | Sinh tài liệu OpenAPI |
| `Swashbuckle.AspNetCore` | `10.2.3` | Swagger API UI (`/swagger`) |
| `Swashbuckle.AspNetCore.Swagger` | `10.2.3` | Core Swagger |
| `Swashbuckle.AspNetCore.SwaggerGen` | `10.2.3` | Swagger Generator |
| `Swashbuckle.AspNetCore.SwaggerUI` | `10.2.3` | Giao diện test API Swagger UI |
| `AutoMapper` | `17.0.0` | Ánh xạ Entity ↔ DTO |
| `FirebaseAdmin` | `3.7.1` | Tích hợp Firebase (Push notification / FCM) |
| `Google.GenAI` | `2.2.0` | SDK chính thức kết nối Gemini AI (Gợi ý, Tìm kiếm thông minh & Function Calling Chatbot) |

###  Xác thực & Tài khoản (Auth API)
`/api/auth`
| `POST` | `/api/auth/register` | Công khai | Đăng ký tài khoản người dùng mới (`role = 'User'`). Kiểm tra trùng lặp email và username
| `POST` | `/api/auth/login` | Công khai | Đăng nhập hệ thống bằng username hoặc email. Hỗ trợ cơ chế tự động nâng cấp hash mật khẩu cho các tài khoản seed data, trả về JWT Access Token thời hạn 7 ngày
| `GET` | `/api/auth/me` | User / Admin | Lấy thông tin cá nhân của tài khoản đang đăng nhập thông qua JWT token (User ID, Username, Email, Họ tên, Quyền hạn, Device Token). 
| `PUT` | `/api/auth/profile` | User / Admin | Cập nhật thông tin hồ sơ người dùng (họ và tên, số điện thoại liên lạc, địa chỉ nơi ở, device token cho push notification). 
| `PUT` | `/api/auth/change-password` | User / Admin | Thay đổi mật khẩu tài khoản. Yêu cầu nhập mật khẩu cũ và xác thực mật khẩu mới hợp lệ. 
| `GET` | `/api/auth/users` | Admin | Lấy danh sách toàn bộ tài khoản trong hệ thống có phân trang (`page`, `pageSize`) và hỗ trợ tìm kiếm theo từ khóa.

### Điểm Đến & Tỉnh Thành (Locations API)
`/api/locations`
| `GET` | `/api/locations` | Công khai | Lấy danh sách toàn bộ 63 tỉnh thành Việt Nam. Hỗ trợ lọc theo vùng miền (`Miền Bắc`, `Miền Trung`, `Miền Nam`). 
| `GET` | `/api/locations/{id}` | Công khai | Lấy thông tin chi tiết một tỉnh/thành phố theo ID (tên tỉnh, vùng miền, ảnh thumbnail, mô tả khái quát). 
| `POST` | `/api/locations` | Admin | Thêm mới một tỉnh/thành phố vào danh mục hệ thống.
| `PUT` | `/api/locations/{id}` | Admin | Cập nhật thông tin điểm đến (tên, vùng miền, ảnh đại diện, bài giới thiệu). 
| `DELETE` | `/api/locations/{id}` | Admin | Xóa tỉnh/thành phố khỏi hệ thống (kiểm tra ràng buộc khóa ngoại trước khi xóa).

### Loại Hình Du Lịch (Category Types API)
`/api/category-types`
| `GET` | `/api/category-types` | Công khai | Lấy danh sách 5 loại hình du lịch cốt lõi (Du lịch biển đảo, Văn hóa lịch sử, Nghỉ dưỡng cao cấp, Sinh thái tự nhiên, Ẩm thực & Trải nghiệm). |
| `GET` | `/api/category-types/{id}` | Công khai | Lấy chi tiết thông tin loại hình du lịch theo ID. |
| `POST` | `/api/category-types` | Admin | Tạo mới một loại hình du lịch. |
| `PUT` | `/api/category-types/{id}` | Admin | Chỉnh sửa tên hoặc mô tả của loại hình du lịch. |
| `DELETE` | `/api/category-types/{id}` |Admin | Xóa loại hình du lịch khỏi hệ thống. |

### Điểm Tham Quan Du Lịch (Tourist Spots API)
`/api/touristspots`
| `GET` | `/api/touristspots` | Công khai | Lấy danh sách 315 điểm du lịch. Hỗ trợ phân trang, tìm kiếm từ khóa theo tên (`keyword`), lọc theo tỉnh thành (`locationId`) hoặc loại hình (`categoryId`). 
| `GET` | `/api/touristspots/featured` | Công khai | Lấy danh sách các điểm tham quan nổi bật được tuyển chọn (`is_featured = 1`) hiển thị tại trang chủ. 
| `GET` | `/api/touristspots/{id}` | Công khai | Xem toàn bộ bài viết hướng dẫn chi tiết về danh lam thắng cảnh, tóm tắt ngắn, giờ mở cửa, giá vé tham khảo, địa chỉ và ảnh đại diện. 
| `POST` | `/api/touristspots` | Admin | Thêm mới một điểm du lịch tham quan vào cơ sở dữ liệu. 
| `PUT` | `/api/touristspots/{id}` | Admin | Cập nhật thông tin bài viết, giá vé, giờ mở cửa của điểm du lịch. 
| `DELETE` | `/api/touristspots/{id}` | Admin | Xóa điểm du lịch khỏi hệ thống. 

### Khách Sạn, Resort & Nhà Hàng (Service Providers API)
`/api/serviceproviders`
| `GET` | `/api/serviceproviders` | Công khai | Lấy danh sách 99 cơ sở lưu trú và ẩm thực. Phân trang, lọc theo tỉnh thành (`locationId`), loại hình (`HOTEL`, `RESORT`, `RESTAURANT`), xếp hạng sao (`starRating`). 
| `GET` | `/api/serviceproviders/{id}` | Công khai | Xem chi tiết khách sạn/nhà hàng: chính sách check-in/out, tiện nghi (Wifi, hồ bơi,...), khoảng giá USD và danh sách các hạng phòng (Service Items). 
| `GET` | `/api/serviceproviders/{id}/available-rooms` | Công khai | **Kiểm tra phòng trống thực tế**: Gọi Stored Procedure `sp_GetAvailableRooms` tính toán số phòng còn lại trong khoảng ngày `checkIn` đến `checkOut` sau khi đã trừ các đơn đang giữ chỗ và đã thanh toán. 
| `POST` | `/api/serviceproviders` | Admin | Đăng ký đối tác khách sạn / resort / nhà hàng mới vào hệ thống. 
| `PUT` | `/api/serviceproviders/{id}` | Admin | Cập nhật thông tin, tiện ích, chính sách của nhà cung cấp dịch vụ. 
| `DELETE` | `/api/serviceproviders/{id}` | Admin | Tạm ngưng hoạt động hoặc xóa nhà cung cấp dịch vụ. 
| `POST` | `/api/serviceproviders/{id}/items` | Admin | Thêm hạng phòng mới hoặc gói ẩm thực (ServiceItem) với sức chứa, số lượng phòng và giá bán.
| `PUT` | `/api/serviceproviders/items/{itemId}` | Admin | Chỉnh sửa giá phòng, số lượng phòng hoặc mô tả hạng phòng. 
| `DELETE` | `/api/serviceproviders/items/{itemId}` | Admin | Xóa hạng phòng / dịch vụ con. 

### Đội Xe Vận Chuyển (Vehicles API)
`/api/vehicles`
| `GET` | `/api/vehicles` | Công khai | Lấy danh sách các phương tiện du lịch trong hệ thống (Xe Limousine 9-11 chỗ, Xe Universe 45 chỗ, Transit 16 chỗ,...). 
| `GET` | `/api/vehicles/{id}` | Công khai | Xem thông tin chi tiết một phương tiện: Biển số xe, số ghế, tiện nghi trên xe (cổng sạc, ghế bọc da massage, wifi). 
| `POST` | `/api/vehicles` | Admin | Thêm phương tiện mới vào đội xe vận chuyển du lịch. 
| `PUT` | `/api/vehicles/{id}` | Admin | Cập nhật tiện nghi, số ghế hoặc trạng thái hoạt động của xe. 
| `DELETE` | `/api/vehicles/{id}` | Admin | Xóa phương tiện khỏi đội xe. 

### Tuyến Đường & Chuyến Xe Liên Tỉnh (Transport API)
`/api/transport`
| `GET` | `/api/transport/routes` | Công khai | Lấy danh sách 62 tuyến vận chuyển liên tỉnh kết nối các vùng miền (khoảng cách km, thời gian di chuyển dự kiến). 
| `GET` | `/api/transport/schedules` | Công khai | Tìm kiếm chuyến xe mở bán theo ngày đi (`departureDate`), điểm xuất phát (`departureLocationId`) và điểm đến (`destinationLocationId`). 
| `GET` | `/api/transport/schedules/{id}` | Công khai | Lấy chi tiết chuyến xe: số ghế còn trống (`available_seats`), giờ xuất phát, giờ đến, điểm đón trả khách, giá vé USD. 
| `POST` | `/api/transport/routes` | Admin | Tạo mới tuyến vận chuyển kết nối giữa 2 tỉnh thành. 
| `POST` | `/api/transport/schedules` | Admin | Mở bán chuyến xe mới cho một tuyến đường với xe và lịch trình cụ thể. 
| `PUT` | `/api/transport/schedules/{id}` | Admin | Chỉnh sửa giá vé, giờ chạy hoặc trạng thái chuyến xe (`Còn chỗ`, `Hết chỗ`, `Hủy`). 
| `DELETE` | `/api/transport/schedules/{id}` | Admin | Hủy chuyến xe mở bán. |

### Gói Tour Trọn Gói (Tours API)
`/api/tours`
| `GET` | `/api/tours` | Công khai | Lấy danh sách 10 gói Tour trọn gói (2N1Đ, 3N2Đ,...). Hỗ trợ tìm kiếm, lọc theo điểm đến (`destinationLocationId`), khoảng giá. |
| `GET` | `/api/tours/effective-prices` | Công khai | **Bảng giá ưu đãi tự động**: Truy vấn View `vw_TourEffectivePrices` trả về giá bán thực tế (`effective_price`) đã áp dụng khuyến mãi Flash Sale hoặc tự động hoàn về giá chuẩn (`standard_price`) nếu hết suất hoặc hết hạn. 
| `GET` | `/api/tours/{id}` | Công khai | **Chi tiết toàn diện gói Tour**: Trả về Lịch trình từng ngày (`TourItineraries`), danh sách điểm du lịch ghé thăm (`TourSpots`), khách sạn & xe đã bao gồm (`TourIncludedServices`), các đợt khởi hành còn chỗ (`TourDepartures`) và album ảnh (`MediaGalleries`). 
| `POST` | `/api/tours` | Admin | Thiết lập gói Tour du lịch mới trọn gói. 
| `PUT` | `/api/tours/{id}` | Admin | Cập nhật nội dung, giá chuẩn hoặc mô tả gói Tour. 
| `DELETE` | `/api/tours/{id}` | Admin | Xóa gói Tour khỏi danh mục. 
| `POST` | `/api/tours/{id}/departures` | Admin | Mở đợt khởi hành mới cho Tour (ngày đi, ngày về, số chỗ mở bán). 
| `PUT` | `/api/tours/departures/{departureId}` | Admin | Điều chỉnh số suất hoặc trạng thái của đợt khởi hành. 

### Chương Trình Khuyến Mãi (Promotions API)
`/api/promotions`
| `GET` | `/api/promotions` | Công khai | Lấy danh sách các mã khuyến mãi đang có hiệu lực (Flash sale, giảm theo % hoặc giảm tiền cố định USD, giới hạn suất `max_usage_slots`). 
| `GET` | `/api/promotions/check` | Công khai | Kiểm tra tính hợp lệ của mã giảm giá khi áp dụng cho một Tour hoặc dịch vụ (`promoCode`, `targetType`, `targetEntityId`). 
| `POST` | `/api/promotions` | Admin | Tạo mới chiến dịch khuyến mãi với số suất giới hạn và thời gian bắt đầu/kết thúc. 
| `PUT` | `/api/promotions/{id}` | Admin | Chỉnh sửa thông tin khuyến mãi. 
| `DELETE` | `/api/promotions/{id}` | Admin | Vô hiệu hóa hoặc xóa mã khuyến mãi. 

### Đặt Chỗ & Giữ Suất (Bookings API)
`/api/bookings`
| `POST` | `/api/bookings` | User / Admin | **Tạo đơn đặt dịch vụ**: Đặt Tour, Khách sạn hoặc Vé xe. Hệ thống kiểm tra chỗ trống, tự động tạo mã Booking duy nhất (`BK-YYYYMMDD-XXXX`), áp dụng mã giảm giá nếu có, thiết lập trạng thái `Giữ chỗ` và tính hạn giữ chỗ 5 phút (`hold_expires_at = NOW + 5 phút`). Tự động trừ suất khả dụng. 
| `GET` | `/api/bookings/{id}` | User / Admin | Xem chi tiết đơn đặt chỗ: thông tin người đặt, chi tiết dịch vụ đi kèm, tổng tiền gốc, số tiền giảm, tổng thanh toán và thời gian giữ chỗ còn lại. 
| `GET` | `/api/bookings/my-bookings` | User / Admin | Xem toàn bộ lịch sử các đơn đặt tour, phòng khách sạn và vé xe của chính tài khoản đang đăng nhập. 
| `GET` | `/api/bookings` | Admin | Quản lý, tra cứu và lọc toàn bộ đơn đặt của tất cả người dùng trong hệ thống theo trạng thái (`Giữ chỗ`, `Đã thanh toán`, `Hủy`, `Hoàn thành`). 
| `PUT` | `/api/bookings/{id}/cancel` | User / Admin | Chủ động hủy đơn đặt chỗ. Hệ thống hoàn trả ngay lập tức số lượng vé/suất tour/phòng khách sạn về kho khả dụng. 

### Thanh Toán PayPal Quốc Tế (PayPal API)
`/api/paypal`
| `POST` | `/api/paypal/create-order` | User / Admin | **Tạo giao dịch PayPal Order (USD)**: Nhận `bookingId`, xác thực đơn hàng còn trong thời hạn 5 phút giữ chỗ. Gọi PayPal API v2 (`/v2/checkout/orders`) với `intent = "CAPTURE"`, lưu `paypal_order_id` vào CSDL và trả về đường dẫn phê duyệt (`approvalUrl`) để du khách chuyển tiếp đến giao diện PayPal. 
| `POST` | `/api/paypal/capture-order` | User / Admin | **Capture & Hoàn tất thanh toán**: Nhận `paypalOrderId` khi du khách đồng ý thanh toán trên PayPal. Gọi `/v2/checkout/orders/{id}/capture`. Sau khi tiền về tài khoản thương nhân, hệ thống kích hoạt Stored Procedure **`sp_ConfirmPaymentSuccess`** để: Chuyển Booking sang `Đã thanh toán`, tạo bản ghi `Payments`, ghi nhận doanh thu, tăng số suất khuyến mãi đã dùng và tự động đưa Email xác nhận vào hàng đợi `EmailLogs`. 

### Thông Báo Người Dùng (Notifications API)
`/api/notifications`
| `GET` | `/api/notifications` | User / Admin | Lấy danh sách các thông báo của người dùng (thông báo thanh toán thành công, thông báo hủy đơn, nhắc nhở trước ngày khởi hành). 
| `PUT` | `/api/notifications/{id}/read` | User / Admin | Đánh dấu một thông báo cụ thể là đã đọc (`is_read = 1`). 
| `PUT` | `/api/notifications/read-all` | User / Admin | Đánh dấu tất cả thông báo trong hộp thư của người dùng là đã đọc. 

### Đánh Giá & Nhận Xét (Feedbacks API)
`/api/feedbacks`
| `GET` | `/api/feedbacks` | Công khai | Lấy danh sách các đánh giá đã được duyệt (`is_approved = 1`) cho một mục tiêu (`targetType = 'TOUR' | 'SPOT' | 'PROVIDER'`, `targetId`). 
| `POST` | `/api/feedbacks` | User / Admin | Gửi đánh giá trải nghiệm thực tế (Điểm sao từ 1 đến 5, tiêu đề, nội dung nhận xét). 
| `PUT` | `/api/feedbacks/{id}/approve` | Admin | Phê duyệt hoặc ẩn đánh giá của khách hàng nhằm bảo đảm chất lượng nội dung cộng đồng. 

### Liên Hệ & Tư Vấn (Contacts API)
`/api/contacts`
| `POST` | `/api/contacts` | Công khai | Gửi yêu cầu tư vấn tour đoàn, liên hệ hợp tác hoặc góp ý dịch vụ (họ tên, email, số điện thoại, tiêu đề, lời nhắn). 
| `GET` | `/api/contacts` | Admin | Lấy danh sách toàn bộ các yêu cầu liên hệ từ khách hàng gửi về. 
| `PUT` | `/api/contacts/{id}/respond` | Admin | Cập nhật trạng thái đã liên hệ / phản hồi cho khách hàng (`is_responded = 1`). 

### Lưu Trữ Tệp Tin (File Storage API)
`/api/files`
| `POST` | `/api/files/upload` | User / Admin | Tải lên hình ảnh đại diện, ảnh bài viết (hỗ trợ JPG, JPEG, PNG, WEBP, GIF tối đa 10MB). Tệp được lưu trữ an toàn trong `wwwroot/uploads` và sinh đường dẫn URL tuyệt đối có thể truy cập qua trình duyệt. 

### Nhật Ký Hệ Thống (System Logs API)
`/api/system-logs`
| `GET` | `/api/system-logs` | Admin | Truy vấn lịch sử kiểm toán bảo mật (Audit Log): các hành động quan trọng (Đăng nhập, Tạo đơn, Thanh toán, Hủy vé), địa chỉ IP, User Agent và thời gian thực hiện. 

## CƠ CHẾ NGHIỆP VỤ TỰ ĐỘNG HÓA

Hệ thống tích hợp 2 tiến trình nền chạy ngầm độc lập thông qua `IHostedService` / `BackgroundService`:

### Xử Lý Hủy Đơn Giữ Chỗ Quá Hạn (`BookingExpirationWorker`)
-Tần suất quét: Mỗi 1 phút một lần.
-Nghiệp vụ:
  - Tự động tìm kiếm các đơn đặt (`Bookings`) có trạng thái `Giữ chỗ` và `hold_expires_at <= GETDATE()`.
  - Gọi Stored Procedure `sp_ReleaseExpiredBookings`.
  - Chuyển trạng thái đơn thành `Hủy` kèm lý do *"Hết thời hạn thanh toán (5 phút)"*.
  - Tự động cộng trả lại số chỗ đã giữ vào `available_slots` (đối với Tour), `available_seats` (đối với Chuyến xe) và giải phóng phòng khách sạn.

### Xử Lý Gửi Email & Nhắc Nhở Khởi Hành (`DepartureReminderWorker`)
-Tần suất quét:** Mỗi 30 phút một lần.
-Nghiệp vụ:
  - Kích hoạt Stored Procedure `sp_QueueDepartureReminderEmails`.
  - Quét toàn bộ các đơn đặt tour hoặc vé xe đã thanh toán thành công có ngày khởi hành vào **ngày mai** (`DATEADD(DAY, 1, TODAY)`).
  - Tự động tạo bản ghi thông báo trong bảng `Notifications` và đưa email hướng dẫn chuẩn bị hành lý vào hàng đợi `EmailLogs`.
  - Quét các email chưa gửi (`is_sent = 0`) trong bảng `EmailLogs` và dispatch qua dịch vụ SMTP.

### Chi Tiết Khối Lượng Dữ Liệu:
1.Tài khoản người dùng:
   -1 Quản trị viên (Admin):
     - Username: `admin`  
     - Email: `.......`  
     - Họ tên: `......`  
     - Mật khẩu đăng nhập: `Admin@123`
   -1 Người dùng ( User):  
     - Username: `.....`  
     - Email: `.......`  
     - Họ tên: `.........`  
     - Mật khẩu đăng nhập: `User@123` 
2. 63 Tỉnh/Thành phố (Locations): Đầy đủ 63 tỉnh thành từ Hà Nội, Quảng Ninh, Đà Nẵng, Khánh Hòa, TP. Hồ Chí Minh đến Cần Thơ, Kiên Giang,... được phân chia rõ ràng theo 3 miền.
3. 5 Loại hình du lịch (CategoryTypes): Du lịch biển đảo, Văn hóa lịch sử, Nghỉ dưỡng & Spa cao cấp, Khám phá sinh thái, Ẩm thực & Trải nghiệm địa phương.
4. 315 Điểm tham quan du lịch (TouristSpots): Toàn bộ 315 thắng cảnh trích xuất từ dữ liệu thực tế kèm mô tả chi tiết, hình ảnh, bài giới thiệu, giờ mở cửa và giá vé tham khảo.
5. 99 Khách sạn, Resort & Nhà hàng (ServiceProviders): Phân bổ đồng đều 63 tỉnh thành, tiêu chuẩn từ 3 đến 5 sao với đầy đủ thông tin tiện ích và chính sách.
6. 198 Hạng phòng khách sạn & Bàn tiệc (ServiceItems):** Cung cấp sức chứa, số lượng phòng cụ thể và đơn giá USD.
7. 6 Đội xe du lịch (Vehicles): Xe Limousine VIP, Universe 45 chỗ, Ford Transit 16 chỗ.
8. 62 Tuyến vận chuyển liên tỉnh (TransportRoutes): Phủ kín toàn bộ các tuyến huyết mạch trên toàn quốc.
9. 124 Chuyến xe mở bán theo ngày (Schedules): Đầy đủ thông tin giờ đi, giờ đến, điểm đón trả và giá vé USD.
10. 10 Gói Tour trọn gói (TourPackages): Đa dạng thời lượng (Hạ Long 2N1Đ, Sapa 3N2Đ, Ninh Bình 2N1Đ, Đà Nẵng 3N2Đ, Huế 2N1Đ, Nha Trang 3N2Đ, Đà Lạt 3N2Đ, Phú Quốc 3N2Đ, Vũng Tàu 2N1Đ, Cần Thơ 2N1Đ) kèm lịch trình chi tiết từng ngày, khách sạn và xe đi kèm.
11. Khuyến mãi Flash Sale (Promotions): Mã `HALONG20` (giảm 20% giới hạn 5 suất), `DANANG30` (giảm $30.00 giới hạn 8 suất), `PHUQUOC15` (giảm 15% giới hạn 6 suất).

## HƯỚNG DẪN CÀI ĐẶT & KHỞI CHẠY

### Yêu Cầu Môi Trường
-NET SDK 10.0.
-Microsoft SQL Server 2019/2022 hoặc Docker Desktop.
-Postman test api

### Giao Diện Swagger & Test API
Sau khi server khởi động thành công: Truy cập giao diện Swagger UI tương tác trực tiếp tại:`http://localhost:5161/swagger`

