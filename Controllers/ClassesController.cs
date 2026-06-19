using Microsoft.AspNetCore.Mvc;
using Microsoft.Data.SqlClient;
using QuanLyLLSV_DynamicWeb.Services;

namespace QuanLyLLSV_DynamicWeb.Controllers;

[ApiController]
[Route("api/[controller]")]
public class ClassesController : ControllerBase
{
    private readonly DbService _db;

    public ClassesController(DbService db)
    {
        _db = db;
    }


    [HttpGet]
    public async Task<IActionResult> GetClasses([FromQuery] string? maKhoa)
    {
        var list = new List<object>();

        await using var conn = _db.CreateConnection();
        await conn.OpenAsync();

        string sql = @"
        SELECT
            l.MaLop,
            l.TenLop,
            l.KhoaHoc,
            n.MaKhoa,
            n.TenNganh
        FROM LOP l
        LEFT JOIN NGANH n ON l.MaNganh = n.MaNganh
        WHERE (@MaKhoa IS NULL OR n.MaKhoa = @MaKhoa)
        ORDER BY l.MaLop";

        await using var cmd = new SqlCommand(sql, conn);
        cmd.Parameters.AddWithValue("@MaKhoa", string.IsNullOrEmpty(maKhoa) ? DBNull.Value : maKhoa);

        await using var reader = await cmd.ExecuteReaderAsync();

        while (await reader.ReadAsync())
        {
            list.Add(new
            {
                maLop = reader["MaLop"].ToString(),
                tenLop = reader["TenLop"].ToString(),
                khoaHoc = reader["KhoaHoc"].ToString(),
                maKhoa = reader["MaKhoa"].ToString(),
                tenNganh = reader["TenNganh"].ToString()
            });
        }

        return Ok(list);
    }
}