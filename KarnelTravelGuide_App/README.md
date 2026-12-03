### cách chạy flutter dùng máy điện thoại 
- mỗi lần trước khi chạy mở terminal và chạy `adb reverse tcp:5161 tcp:5161` để nhận máy điện thoại(lưu ý cần cắm cap vào điện thoại và điện thoại để chế độ dành cho nhà phát triển, bật gỡ lỗi qua USB). Sau khi chạy xong chạy tiếp `adb reverse --list` để xem đã nhận chưa r run file main.dart. Mỗi lần tắt và run lại thì chạy lại lệnh `adb reverse tcp:5161 tcp:5161`
- nếu k dùng cách trên thì mở file api_constrants.dart đổi dòng return chỗ if thành `http://ĐỊA_CHỈ_WIFI_IP4_CỦA_MÁY_TÍNH_BẠN:5161/api` nếu điện thoại và máy tính cùng kết nối 1 wifi, `http://ĐỊA_CHỈ_WIFI_IP4_CỦA_ĐIỆN_THOẠI_BẠN:5161/api` nếu điện thoại dùng wifi qua mobile hostpot(bắt wifi qua laptop)
- nếu dùng qua máy ảo(android studio) thì bỏ qua 1 trong 2 bước trên
