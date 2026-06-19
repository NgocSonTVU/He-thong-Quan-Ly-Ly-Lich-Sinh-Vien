using Microsoft.AspNetCore.Mvc;
using Microsoft.Data.SqlClient;
using QuanLyLLSV_DynamicWeb.Models;
using QuanLyLLSV_DynamicWeb.Services;

namespace QuanLyLLSV_DynamicWeb.Controllers;

[ApiController]
[Route("api/students/{maSV}")]
public class ProfileDetailsController : ControllerBase
{
    private readonly DbService _db;
    public ProfileDetailsController(DbService db) => _db = db;

    [HttpGet("relatives")]
    public async Task<IActionResult> Relatives(string maSV)
    {
        var list = new List<RelativeDto>();
        await using var conn = _db.CreateConnection();
        await conn.OpenAsync();
        var sql = @"SELECT tn.MaTN, mqh.TenQH, tn.HoTenTN, tn.NgaySinh, tn.SDT, tn.Email, tn.DC_ThuongTru
                    FROM THANNHAN tn LEFT JOIN MOIQUANHE mqh ON tn.MaMQH = mqh.MaMQH
                    WHERE tn.MaSV=@MaSV ORDER BY tn.MaTN";
        await using var cmd = new SqlCommand(sql, conn);
        cmd.Parameters.AddWithValue("@MaSV", maSV);
        await using var r = await cmd.ExecuteReaderAsync();
        while (await r.ReadAsync())
        {
            list.Add(new RelativeDto
            {
                MaTN = DbService.GetString(r, "MaTN") ?? "",
                TenQH = DbService.GetString(r, "TenQH"),
                HoTenTN = DbService.GetString(r, "HoTenTN"),
                NgaySinh = DbService.GetDate(r, "NgaySinh"),
                SDT = DbService.GetString(r, "SDT"),
                Email = DbService.GetString(r, "Email"),
                DC_ThuongTru = DbService.GetString(r, "DC_ThuongTru")
            });
        }
        return Ok(list);
    }

    [HttpGet("history")]
    public async Task<IActionResult> History(string maSV)
    {
        var list = new List<HistoryDto>();
        await using var conn = _db.CreateConnection();
        await conn.OpenAsync();
        var sql = @"
            SELECT N'Học tập' AS Loai, ht.TenLoaiHT AS NoiDung, CAST(NULL AS DATE) AS ThoiGian
            FROM CT_HOC_TAP ct JOIN XL_HocTap ht ON ct.MaHocTap = ht.MaHocTap WHERE ct.MaSV=@MaSV
            UNION ALL
            SELECT N'Hạnh kiểm', hk.TenLoaiHanhKiem, CAST(NULL AS DATE)
            FROM CT_HANH_KIEM ct JOIN XL_HanhKiem hk ON ct.MaHanhKiem = hk.MaHanhKiem WHERE ct.MaSV=@MaSV
            UNION ALL
            SELECT N'Khen thưởng', kt.TenKT, ct.Tg_KT
            FROM CT_KHEN_THUONG ct JOIN KHENTHUONG kt ON ct.MaKT = kt.MaKT WHERE ct.MaSV=@MaSV
            UNION ALL
            SELECT N'Kỷ luật', kl.TenKL, ct.Tg_KL
            FROM CT_KY_LUAT ct JOIN KYLUAT kl ON ct.MaKL = kl.MaKL WHERE ct.MaSV=@MaSV";
        await using var cmd = new SqlCommand(sql, conn);
        cmd.Parameters.AddWithValue("@MaSV", maSV);
        await using var r = await cmd.ExecuteReaderAsync();
        while (await r.ReadAsync())
        {
            list.Add(new HistoryDto
            {
                Loai = DbService.GetString(r, "Loai") ?? "",
                NoiDung = DbService.GetString(r, "NoiDung") ?? "",
                ThoiGian = DbService.GetDate(r, "ThoiGian")
            });
        }
        return Ok(list);
    }

    [HttpGet("works")]
    public async Task<IActionResult> Works(string maSV)
    {
        var list = new List<WorkDto>();
        await using var conn = _db.CreateConnection();
        await conn.OpenAsync();
        var sql = @"SELECT tc.TenToChuc, cv.TenChucVu, ct.NgayNhanChucVu, ct.NgayKetThucCV
                    FROM CONGTAC ct
                    LEFT JOIN TOCHUCDOANTHECTXH tc ON ct.MaToChuc = tc.MaToChuc
                    LEFT JOIN CHUCVU cv ON ct.MaChucVu = cv.MaChucVu
                    WHERE ct.MaSV=@MaSV ORDER BY ct.NgayNhanChucVu DESC";
        await using var cmd = new SqlCommand(sql, conn);
        cmd.Parameters.AddWithValue("@MaSV", maSV);
        await using var r = await cmd.ExecuteReaderAsync();
        while (await r.ReadAsync())
        {
            list.Add(new WorkDto
            {
                TenToChuc = DbService.GetString(r, "TenToChuc"),
                TenChucVu = DbService.GetString(r, "TenChucVu"),
                NgayNhanChucVu = DbService.GetDate(r, "NgayNhanChucVu"),
                NgayKetThucCV = DbService.GetDate(r, "NgayKetThucCV")
            });
        }
        return Ok(list);
    }
}
