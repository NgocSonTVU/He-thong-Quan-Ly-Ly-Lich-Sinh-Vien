using Microsoft.AspNetCore.Mvc;
using Microsoft.Data.SqlClient;
using QuanLyLLSV_DynamicWeb.Services;

namespace QuanLyLLSV_DynamicWeb.Controllers;

[ApiController]
[Route("api/[controller]")]
public class FacultiesController : ControllerBase
{
    private readonly DbService _db;

    public FacultiesController(DbService db)
    {
        _db = db;
    }

    [HttpGet]
    public async Task<IActionResult> GetFaculties()
    {
        var list = new List<object>();

        await using var conn = _db.CreateConnection();
        await conn.OpenAsync();

        var sql = @"
            SELECT MaKhoa, TenKhoa
            FROM KHOA
            ORDER BY MaKhoa";

        await using var cmd = new SqlCommand(sql, conn);
        await using var reader = await cmd.ExecuteReaderAsync();

        while (await reader.ReadAsync())
        {
            list.Add(new
            {
                maKhoa = reader["MaKhoa"].ToString(),
                tenKhoa = reader["TenKhoa"].ToString()
            });
        }

        return Ok(list);
    }
}