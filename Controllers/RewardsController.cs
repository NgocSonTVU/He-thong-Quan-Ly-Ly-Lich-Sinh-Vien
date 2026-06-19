using Microsoft.AspNetCore.Mvc;
using Microsoft.Data.SqlClient;
using System.Data;

namespace QUANLYLLSV.Controllers
{
    [ApiController]
    [Route("api/rewards")]
    public class RewardsController : ControllerBase
    {
        private readonly IConfiguration _configuration;

        public RewardsController(IConfiguration configuration)
        {
            _configuration = configuration;
        }

        private SqlConnection GetConnection()
        {
            return new SqlConnection(_configuration.GetConnectionString("DefaultConnection"));
        }

        [HttpGet]
        public IActionResult GetRewards()
        {
            var list = new List<object>();

            using var conn = GetConnection();
            conn.Open();

            string sql = @"
                select 
                    kt.MaKT,
                    kt.MaSV,
                    sv.HoTen,
                    sv.MaLop,
                    kt.NoiDung,
                    kt.NgayKhenThuong,
                    kt.GhiChu
                from KHENTHUONG_SV kt
                join SINHVIEN sv on kt.MaSV = sv.MaSV
                order by kt.MaKT desc
            ";

            using var cmd = new SqlCommand(sql, conn);
            using var reader = cmd.ExecuteReader();

            while (reader.Read())
            {
                list.Add(new
                {
                    maKT = reader["MaKT"],
                    maSV = reader["MaSV"].ToString()?.Trim(),
                    hoTen = reader["HoTen"].ToString(),
                    maLop = reader["MaLop"].ToString()?.Trim(),
                    noiDung = reader["NoiDung"].ToString(),
                    ngayKhenThuong = Convert.ToDateTime(reader["NgayKhenThuong"]).ToString("yyyy-MM-dd"),
                    ghiChu = reader["GhiChu"].ToString()
                });
            }

            return Ok(list);
        }

        [HttpGet("count")]
        public IActionResult CountRewards()
        {
            using var conn = GetConnection();
            conn.Open();

            string sql = "select count(*) from KHENTHUONG_SV";

            using var cmd = new SqlCommand(sql, conn);
            int count = Convert.ToInt32(cmd.ExecuteScalar());

            return Ok(new { count });
        }

        [HttpPost]
        public IActionResult AddReward([FromBody] RewardCreateDto dto)
        {
            if (string.IsNullOrWhiteSpace(dto.MaSV) ||
                string.IsNullOrWhiteSpace(dto.NoiDung) ||
                dto.NgayKhenThuong == null)
            {
                return BadRequest(new { message = "Vui lòng nhập đầy đủ thông tin." });
            }

            using var conn = GetConnection();
            conn.Open();

            string sql = @"
                insert into KHENTHUONG_SV (MaSV, NoiDung, NgayKhenThuong, GhiChu)
                values (@MaSV, @NoiDung, @NgayKhenThuong, @GhiChu)
            ";

            using var cmd = new SqlCommand(sql, conn);
            cmd.Parameters.AddWithValue("@MaSV", dto.MaSV);
            cmd.Parameters.AddWithValue("@NoiDung", dto.NoiDung);
            cmd.Parameters.AddWithValue("@NgayKhenThuong", dto.NgayKhenThuong);
            cmd.Parameters.AddWithValue("@GhiChu", dto.GhiChu ?? "");

            cmd.ExecuteNonQuery();

            return Ok(new { message = "Thêm khen thưởng thành công." });
        }

        [HttpDelete("{maKT}")]
        public IActionResult DeleteReward(int maKT)
        {
            using var conn = GetConnection();
            conn.Open();

            string sql = "delete from KHENTHUONG_SV where MaKT = @MaKT";

            using var cmd = new SqlCommand(sql, conn);
            cmd.Parameters.AddWithValue("@MaKT", maKT);

            int rows = cmd.ExecuteNonQuery();

            if (rows == 0)
            {
                return NotFound(new { message = "Không tìm thấy khen thưởng." });
            }

            return Ok(new { message = "Xóa khen thưởng thành công." });
        }
    }

    public class RewardCreateDto
    {
        public string MaSV { get; set; } = "";
        public string NoiDung { get; set; } = "";
        public DateTime? NgayKhenThuong { get; set; }
        public string? GhiChu { get; set; }
    }
}