namespace QuanLyLLSV_DynamicWeb.Models;

public class LoginRequest
{
    public string Username { get; set; } = string.Empty;
    public string Password { get; set; } = string.Empty;
    public string Role { get; set; } = string.Empty;
}

public class StudentSummary
{
    public string? MaSV { get; set; }
    public string? HoTen { get; set; }
    public string? Email { get; set; }
    public string? SDT { get; set; }

    public string? MaLop { get; set; }

    public string? TenLop { get; set; }
    public string? TenKhoa { get; set; }
}


public class StudentProfile
{
    public string MaSV { get; set; } = string.Empty;
    public string? SoBaoDanh { get; set; }
    public string HoTen { get; set; } = string.Empty;
    public DateTime? NgaySinh { get; set; }
    public bool? GioiTinh { get; set; }
    public string? NoiSinh { get; set; }
    public string? CCCD { get; set; }
    public string? SDT { get; set; }
    public string? Email { get; set; }
    public string? DC_ThuongTru { get; set; }
    public string? DC_TamTru { get; set; }
    public int? NamTotNghiep { get; set; }
    public string? SoTheSV { get; set; }
    public bool? Doanvien { get; set; }
    public DateTime? NgayVaoDoan { get; set; }
    public bool? Dangvien { get; set; }
    public DateTime? NgayVaoDang { get; set; }
    public string? MaLop { get; set; }
    public string? MaTonGiao { get; set; }
    public string? MaQT { get; set; }
    public string? MaDT { get; set; }
    public string? MaTP { get; set; }
    public string? MaKhuVuc { get; set; }
    public string? KyHieuTruong { get; set; }
    public string? MaMon { get; set; }
    public double? Diem { get; set; }
    public double? DiemThuong { get; set; }
    public double? TongDiem { get; set; }
}

public class RelativeDto
{
    public string MaTN { get; set; } = string.Empty;
    public string? TenQH { get; set; }
    public string? HoTenTN { get; set; }
    public DateTime? NgaySinh { get; set; }
    public string? SDT { get; set; }
    public string? Email { get; set; }
    public string? DC_ThuongTru { get; set; }
}

public class HistoryDto
{
    public string Loai { get; set; } = string.Empty;
    public string NoiDung { get; set; } = string.Empty;
    public DateTime? ThoiGian { get; set; }
}

public class WorkDto
{
    public string? TenToChuc { get; set; }
    public string? TenChucVu { get; set; }
    public DateTime? NgayNhanChucVu { get; set; }
    public DateTime? NgayKetThucCV { get; set; }
}
