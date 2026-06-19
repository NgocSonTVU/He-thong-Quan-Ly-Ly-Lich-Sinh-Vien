# Website động Quản lý lý lịch sinh viên

Dự án được viết bằng ASP.NET Core Web API, giao diện HTML/CSS/JavaScript và kết nối SQL Server.

## Cấu trúc chính

- `Controllers/AuthController.cs`: API đăng nhập demo.
- `Controllers/StudentsController.cs`: API danh sách sinh viên, xem hồ sơ, cập nhật hồ sơ.
- `Controllers/ProfileDetailsController.cs`: API thân nhân, học tập/kỷ luật, công tác.
- `wwwroot/login.html`: trang đăng nhập.
- `wwwroot/index.html`: trang tổng quan.
- `wwwroot/hoso.html`: trang xem/sửa hồ sơ sinh viên gồm 5 tab.
- `database/Setup_QuanLy_LLSV.sql`: file tạo CSDL và dữ liệu mẫu.

## Cách chạy trên Visual Studio

1. Mở SQL Server Management Studio.
2. Chạy file `database/Setup_QuanLy_LLSV.sql` để tạo CSDL `QuanLy_LLSV`.
3. Mở file `QuanLyLLSV_DynamicWeb.csproj` bằng Visual Studio.
4. Mở `appsettings.json`, kiểm tra chuỗi kết nối:

```json
"DefaultConnection": "Server=localhost;Database=QuanLy_LLSV;Trusted_Connection=True;TrustServerCertificate=True;"
```

Nếu máy bạn dùng SQL Server Express thì đổi thành:

```json
"DefaultConnection": "Server=localhost\\SQLEXPRESS;Database=QuanLy_LLSV;Trusted_Connection=True;TrustServerCertificate=True;"
```

5. Bấm `Ctrl + F5` hoặc nút Run.
6. Trang mở đầu là `login.html`.

## Tài khoản demo

- Username: nhập tùy ý, ví dụ `admin`.
- Password: `123456`.
- Vai trò: Sinh viên / Giảng viên / Quản trị viên.

## API chính

- `POST /api/auth/login`
- `GET /api/students`
- `GET /api/students/{maSV}`
- `PUT /api/students/{maSV}`
- `GET /api/students/{maSV}/relatives`
- `GET /api/students/{maSV}/history`
- `GET /api/students/{maSV}/works`

Có thể xem API tại `/swagger` khi chạy dự án.
