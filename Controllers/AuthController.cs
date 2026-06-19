using Microsoft.AspNetCore.Mvc;
using QuanLyLLSV_DynamicWeb.Models;

namespace QuanLyLLSV_DynamicWeb.Controllers;

[ApiController]
[Route("api/[controller]")]
public class AuthController : ControllerBase
{
    [HttpPost("login")]
    public IActionResult Login(LoginRequest request)
    {
        if (string.IsNullOrWhiteSpace(request.Username) || string.IsNullOrWhiteSpace(request.Password))
            return BadRequest(new { message = "Vui lòng nhập đầy đủ tên đăng nhập và mật khẩu." });

        if (request.Password != "123456")
            return Unauthorized(new { message = "Mật khẩu demo là 123456." });

        return Ok(new
        {
            username = request.Username,
            role = request.Role,
            displayName = request.Role switch
            {
                "sinhvien" => "Sinh viên",
                "giangvien" => "Giảng viên",
                "admin" => "Quản trị viên",
                _ => "Người dùng"
            }
        });
    }
}
