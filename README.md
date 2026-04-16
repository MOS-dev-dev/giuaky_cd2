# News App - Đề thi thực hành giữa kỳ

Đây là source code của ứng dụng **News App** được xây dựng theo yêu cầu đề thi.
Cấu trúc dự án áp dụng Clean Architecture (cơ bản) và sử dụng thư viện `provider` để quản lý trạng thái.

## Cấu trúc thư mục

```text
news_app/
├── lib/
│   ├── models/
│   │   └── article.dart      (Model dữ liệu tin tức)
│   ├── services/
│   │   └── api_service.dart  (Giao tiếp gọi API)
│   ├── viewmodels/
│   │   └── news_provider.dart(Controller Provider, xử lý logic)
│   ├── views/
│   │   ├── home_screen.dart  (Giao diện danh sách)
│   │   ├── detail_screen.dart(Giao diện chi tiết)
│   │   └── favorites_screen.dart (Giao diện yêu thích)
│   └── main.dart             (Entry point của app)
├── pubspec.yaml              (Khai báo thư viện provider, http)
└── README.md
```

## Hướng dẫn chạy ứng dụng

Vì hiện tại thư mục này chỉ chứa các file nguồn (thư mục `lib` và `pubspec.yaml`), để chạy được ứng dụng bạn cần thực hiện theo các bước sau trong terminal / command prompt.

1. Khởi tạo lại các thư mục hệ thống của Flutter:
   ```bash
   flutter create .
   ```

2. Tải các dependencies về:
   ```bash
   flutter pub get
   ```

3. Chạy ứng dụng trên thiết bị (hoặc trình giả lập):
   ```bash
   flutter run
   ```

## Nếu dùng Android Studio hoặc VS Code
- Mở thư mục `news_app`.
- Hệ thống có thể báo lỗi thiếu file.
- Bạn mở Terminal trong IDE, gõ lệnh `flutter create .` và `flutter pub get`.
- Chọn thiết bị và nhấn Run (hoặc F5).
