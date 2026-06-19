using Microsoft.AspNetCore.Mvc;
using Microsoft.Data.SqlClient;
using QuanLyLLSV_DynamicWeb.Models;
using QuanLyLLSV_DynamicWeb.Services;

namespace QuanLyLLSV_DynamicWeb.Controllers;

[ApiController]
[Route("api/[controller]")]
public class StudentsController : ControllerBase
{
    private readonly DbService _db;

    public StudentsController(DbService db)
    {
        _db = db;
    }

    [HttpGet]
    public async Task<IActionResult> GetStudents()
    {
        var list = new List<StudentSummary>();

        await using var conn = _db.CreateConnection();
        await conn.OpenAsync();

        var sql = @"
     SELECT sv.MaSV, sv.HoTen, sv.Email, sv.SDT, sv.MaLop, l.TenLop, k.TenKhoa
            FROM SINHVIEN sv
            LEFT JOIN LOP l ON sv.MaLop = l.MaLop
            LEFT JOIN NGANH n ON l.MaNganh = n.MaNganh
            LEFT JOIN KHOA k ON n.MaKhoa = k.MaKhoa
            ORDER BY sv.MaSV";

        await using var cmd = new SqlCommand(sql, conn);
        await using var reader = await cmd.ExecuteReaderAsync();

        while (await reader.ReadAsync())
        {
            list.Add(new StudentSummary
            {
                MaSV = DbService.GetString(reader, "MaSV"),
                HoTen = DbService.GetString(reader, "HoTen"),
                Email = DbService.GetString(reader, "Email"),
                SDT = DbService.GetString(reader, "SDT"),
                MaLop = DbService.GetString(reader, "MaLop"),
                TenLop = DbService.GetString(reader, "TenLop"),
                TenKhoa = DbService.GetString(reader, "TenKhoa")
            });
        }

        return Ok(list);
    }

    [HttpGet("{maSV}")]
    public async Task<IActionResult> GetProfile(string maSV)
    {
        await using var conn = _db.CreateConnection();
        await conn.OpenAsync();

        var sql = "SELECT * FROM SINHVIEN WHERE MaSV = @MaSV";

        await using var cmd = new SqlCommand(sql, conn);
        cmd.Parameters.AddWithValue("@MaSV", maSV);

        await using var reader = await cmd.ExecuteReaderAsync();

        if (!await reader.ReadAsync())
        {
            return NotFound(new { message = "Không tìm thấy sinh viên." });
        }

        var sv = new StudentProfile
        {
            MaSV = DbService.GetString(reader, "MaSV") ?? "",
            SoBaoDanh = DbService.GetString(reader, "SoBaoDanh"),
            HoTen = DbService.GetString(reader, "HoTen") ?? "",
            NgaySinh = DbService.GetDate(reader, "NgaySinh"),
            GioiTinh = DbService.GetBool(reader, "GioiTinh"),
            NoiSinh = DbService.GetString(reader, "NoiSinh"),
            CCCD = DbService.GetString(reader, "CCCD"),
            SDT = DbService.GetString(reader, "SDT"),
            Email = DbService.GetString(reader, "Email"),
            DC_ThuongTru = DbService.GetString(reader, "DC_ThuongTru"),
            DC_TamTru = DbService.GetString(reader, "DC_TamTru"),
            NamTotNghiep = reader.IsDBNull(reader.GetOrdinal("NamTotNghiep"))
                ? null
                : reader.GetInt32(reader.GetOrdinal("NamTotNghiep")),
            SoTheSV = DbService.GetString(reader, "SoTheSV"),
            Doanvien = DbService.GetBool(reader, "Doanvien"),
            NgayVaoDoan = DbService.GetDate(reader, "NgayVaoDoan"),
            Dangvien = DbService.GetBool(reader, "Dangvien"),
            NgayVaoDang = DbService.GetDate(reader, "NgayVaoDang"),
            MaLop = DbService.GetString(reader, "MaLop"),
            MaTonGiao = DbService.GetString(reader, "MaTonGiao"),
            MaQT = DbService.GetString(reader, "MaQT"),
            MaDT = DbService.GetString(reader, "MaDT"),
            MaTP = DbService.GetString(reader, "MaTP"),
            MaKhuVuc = DbService.GetString(reader, "MaKhuVuc"),
            KyHieuTruong = DbService.GetString(reader, "KyHieuTruong"),
            MaMon = DbService.GetString(reader, "MaMon"),
            Diem = DbService.GetDouble(reader, "Diem"),
            DiemThuong = DbService.GetDouble(reader, "DiemThuong"),
            TongDiem = DbService.GetDouble(reader, "TongDiem")
        };

        return Ok(sv);
    }

    [HttpPost]
    public async Task<IActionResult> AddStudent(StudentProfile sv)
    {
        await using var conn = _db.CreateConnection();
        await conn.OpenAsync();

        var checkSql = "SELECT COUNT(*) FROM SINHVIEN WHERE MaSV = @MaSV";

        await using (var checkCmd = new SqlCommand(checkSql, conn))
        {
            Add(checkCmd, "@MaSV", sv.MaSV);

            var count = (int)await checkCmd.ExecuteScalarAsync();

            if (count > 0)
            {
                return BadRequest(new { message = "Mã sinh viên đã tồn tại." });
            }
        }

        var sql = @"
            INSERT INTO SINHVIEN
            (
                MaSV, SoBaoDanh, HoTen, NgaySinh, GioiTinh, NoiSinh,
                CCCD, SDT, Email, DC_ThuongTru, DC_TamTru,
                NamTotNghiep, SoTheSV, Doanvien, NgayVaoDoan,
                Dangvien, NgayVaoDang, MaLop, MaTonGiao, MaQT,
                MaDT, MaTP, MaKhuVuc, KyHieuTruong, MaMon,
                Diem, DiemThuong, TongDiem
            )
            VALUES
            (
                @MaSV, @SoBaoDanh, @HoTen, @NgaySinh, @GioiTinh, @NoiSinh,
                @CCCD, @SDT, @Email, @DC_ThuongTru, @DC_TamTru,
                @NamTotNghiep, @SoTheSV, @Doanvien, @NgayVaoDoan,
                @Dangvien, @NgayVaoDang, @MaLop, @MaTonGiao, @MaQT,
                @MaDT, @MaTP, @MaKhuVuc, @KyHieuTruong, @MaMon,
                @Diem, @DiemThuong, @TongDiem
            )";

        await using var cmd = new SqlCommand(sql, conn);

        Add(cmd, "@MaSV", sv.MaSV);
        Add(cmd, "@SoBaoDanh", sv.SoBaoDanh);
        Add(cmd, "@HoTen", sv.HoTen);
        Add(cmd, "@NgaySinh", sv.NgaySinh);
        Add(cmd, "@GioiTinh", sv.GioiTinh);
        Add(cmd, "@NoiSinh", sv.NoiSinh);
        Add(cmd, "@CCCD", sv.CCCD);
        Add(cmd, "@SDT", sv.SDT);
        Add(cmd, "@Email", sv.Email);
        Add(cmd, "@DC_ThuongTru", sv.DC_ThuongTru);
        Add(cmd, "@DC_TamTru", sv.DC_TamTru);
        Add(cmd, "@NamTotNghiep", sv.NamTotNghiep);
        Add(cmd, "@SoTheSV", sv.SoTheSV);
        Add(cmd, "@Doanvien", sv.Doanvien);
        Add(cmd, "@NgayVaoDoan", sv.NgayVaoDoan);
        Add(cmd, "@Dangvien", sv.Dangvien);
        Add(cmd, "@NgayVaoDang", sv.NgayVaoDang);
        Add(cmd, "@MaLop", sv.MaLop);
        Add(cmd, "@MaTonGiao", sv.MaTonGiao);
        Add(cmd, "@MaQT", sv.MaQT);
        Add(cmd, "@MaDT", sv.MaDT);
        Add(cmd, "@MaTP", sv.MaTP);
        Add(cmd, "@MaKhuVuc", sv.MaKhuVuc);
        Add(cmd, "@KyHieuTruong", sv.KyHieuTruong);
        Add(cmd, "@MaMon", sv.MaMon);
        Add(cmd, "@Diem", sv.Diem);
        Add(cmd, "@DiemThuong", sv.DiemThuong);
        Add(cmd, "@TongDiem", sv.TongDiem);

        await cmd.ExecuteNonQueryAsync();

        return Ok(new { message = "Thêm sinh viên thành công." });
    }

    [HttpPut("{maSV}")]
    public async Task<IActionResult> UpdateProfile(string maSV, StudentProfile sv)
    {
        await using var conn = _db.CreateConnection();
        await conn.OpenAsync();

        var sql = @"
            UPDATE SINHVIEN SET
                HoTen=@HoTen,
                NgaySinh=@NgaySinh,
                GioiTinh=@GioiTinh,
                NoiSinh=@NoiSinh,
                CCCD=@CCCD,
                SDT=@SDT,
                Email=@Email,
                DC_ThuongTru=@DC_ThuongTru,
                DC_TamTru=@DC_TamTru,
                Doanvien=@Doanvien,
                NgayVaoDoan=@NgayVaoDoan,
                Dangvien=@Dangvien,
                NgayVaoDang=@NgayVaoDang,
                MaLop=@MaLop,
                MaTonGiao=@MaTonGiao,
                MaQT=@MaQT,
                MaDT=@MaDT,
                MaTP=@MaTP,
                MaKhuVuc=@MaKhuVuc,
                KyHieuTruong=@KyHieuTruong,
                MaMon=@MaMon,
                Diem=@Diem,
                DiemThuong=@DiemThuong,
                TongDiem=@TongDiem
            WHERE MaSV=@MaSV";

        await using var cmd = new SqlCommand(sql, conn);

        Add(cmd, "@MaSV", maSV);
        Add(cmd, "@HoTen", sv.HoTen);
        Add(cmd, "@NgaySinh", sv.NgaySinh);
        Add(cmd, "@GioiTinh", sv.GioiTinh);
        Add(cmd, "@NoiSinh", sv.NoiSinh);
        Add(cmd, "@CCCD", sv.CCCD);
        Add(cmd, "@SDT", sv.SDT);
        Add(cmd, "@Email", sv.Email);
        Add(cmd, "@DC_ThuongTru", sv.DC_ThuongTru);
        Add(cmd, "@DC_TamTru", sv.DC_TamTru);
        Add(cmd, "@Doanvien", sv.Doanvien);
        Add(cmd, "@NgayVaoDoan", sv.NgayVaoDoan);
        Add(cmd, "@Dangvien", sv.Dangvien);
        Add(cmd, "@NgayVaoDang", sv.NgayVaoDang);
        Add(cmd, "@MaLop", sv.MaLop);
        Add(cmd, "@MaTonGiao", sv.MaTonGiao);
        Add(cmd, "@MaQT", sv.MaQT);
        Add(cmd, "@MaDT", sv.MaDT);
        Add(cmd, "@MaTP", sv.MaTP);
        Add(cmd, "@MaKhuVuc", sv.MaKhuVuc);
        Add(cmd, "@KyHieuTruong", sv.KyHieuTruong);
        Add(cmd, "@MaMon", sv.MaMon);
        Add(cmd, "@Diem", sv.Diem);
        Add(cmd, "@DiemThuong", sv.DiemThuong);
        Add(cmd, "@TongDiem", sv.TongDiem);

        var rows = await cmd.ExecuteNonQueryAsync();

        return rows == 0
            ? NotFound(new { message = "Không tìm thấy sinh viên cần cập nhật." })
            : Ok(new { message = "Cập nhật hồ sơ thành công." });
    }

    [HttpDelete("{maSV}")]
    public async Task<IActionResult> DeleteStudent(string maSV)
    {
        await using var conn = _db.CreateConnection();
        await conn.OpenAsync();

        var sql = @"
            DELETE FROM CONGTAC WHERE MaSV=@MaSV;
            DELETE FROM CT_KHEN_THUONG WHERE MaSV=@MaSV;
            DELETE FROM CT_KY_LUAT WHERE MaSV=@MaSV;
            DELETE FROM CT_HOC_TAP WHERE MaSV=@MaSV;
            DELETE FROM CT_HANH_KIEM WHERE MaSV=@MaSV;
            DELETE FROM THANNHAN WHERE MaSV=@MaSV;
            DELETE FROM SINHVIEN WHERE MaSV=@MaSV;
        ";

        await using var cmd = new SqlCommand(sql, conn);
        Add(cmd, "@MaSV", maSV);

        var rows = await cmd.ExecuteNonQueryAsync();

        if (rows == 0)
        {
            return NotFound(new { message = "Không tìm thấy sinh viên cần xóa." });
        }

        return Ok(new { message = "Xóa sinh viên thành công." });
    }

    private static void Add(SqlCommand cmd, string name, object? value)
    {
        cmd.Parameters.AddWithValue(name, value ?? DBNull.Value);
    }

}