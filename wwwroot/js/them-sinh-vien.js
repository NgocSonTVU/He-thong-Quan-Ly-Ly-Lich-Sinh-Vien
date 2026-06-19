// ==========================================
// PHẦN 1: TÍNH TỔNG ĐIỂM TỰ ĐỘNG
// Chạy ngay khi tải trang và mỗi khi gõ phím
// ==========================================
document.addEventListener("DOMContentLoaded", function () {
    const diemInput = document.getElementById("diem");
    const diemThuongInput = document.getElementById("diemThuong");
    const tongDiemInput = document.getElementById("tongDiem");

    if (diemInput && diemThuongInput && tongDiemInput) {
        function tinhTongDiem() {
            const diem = parseFloat(diemInput.value) || 0;
            const diemThuong = parseFloat(diemThuongInput.value) || 0;
            tongDiemInput.value = (diem + diemThuong).toFixed(2); // Cố định 2 chữ số thập phân
        }

        // Bắt sự kiện mỗi khi người dùng gõ vào ô Điểm hoặc Điểm thưởng
        diemInput.addEventListener("input", tinhTongDiem);
        diemThuongInput.addEventListener("input", tinhTongDiem);
    }
});


// ==========================================
// PHẦN 2: XỬ LÝ KHI BẤM NÚT LƯU SINH VIÊN
// ==========================================
document.getElementById("studentForm").addEventListener("submit", async function (e) {
    e.preventDefault();

    const diem = Number(document.getElementById("diem").value || 0);
    const diemThuong = Number(document.getElementById("diemThuong").value || 0);

    // Kiểm tra xem radio button nào đang được tick
    const isDoanVien = document.getElementById("chkDoanVien").checked;
    const isDangVien = document.getElementById("chkDangVien").checked;

    const data = {
        maSV: document.getElementById("maSV").value.trim(),
        soBaoDanh: document.getElementById("soBaoDanh").value.trim(),
        hoTen: document.getElementById("hoTen").value.trim(),
        ngaySinh: document.getElementById("ngaySinh").value || null,
        gioiTinh: document.getElementById("gioiTinh").value === "true",
        noiSinh: document.getElementById("noiSinh").value.trim(),
        cccd: document.getElementById("cccd").value.trim(),
        sdt: document.getElementById("sdt").value.trim(),
        email: document.getElementById("email").value.trim(),
        dC_ThuongTru: document.getElementById("dcThuongTru").value.trim(),
        dC_TamTru: document.getElementById("dcTamTru").value.trim(),
        namTotNghiep: Number(document.getElementById("namTotNghiep").value || 0),
        soTheSV: document.getElementById("soTheSV").value.trim(),

        // Gắn giá trị true/false dựa vào nút Radio được chọn
        doanvien: isDoanVien,
        ngayVaoDoan: isDoanVien ? (document.getElementById("ngayVaoDoan").value || null) : null,
        dangvien: isDangVien,
        ngayVaoDang: isDangVien ? (document.getElementById("ngayVaoDang").value || null) : null,

        maLop: document.getElementById("maLop").value.trim(),
        maTonGiao: document.getElementById("maTonGiao").value.trim(),
        maQT: document.getElementById("maQT").value.trim(),
        maDT: document.getElementById("maDT").value.trim(),
        maTP: document.getElementById("maTP").value.trim(),
        maKhuVuc: document.getElementById("maKhuVuc").value.trim(),
        kyHieuTruong: document.getElementById("kyHieuTruong").value.trim(),
        maMon: document.getElementById("maMon").value.trim(),
        diem: diem,
        diemThuong: diemThuong,
        tongDiem: Number(document.getElementById("tongDiem").value || (diem + diemThuong))
    };

    try {
        const response = await fetch("/api/students", {
            method: "POST",
            headers: {
                "Content-Type": "application/json"
            },
            body: JSON.stringify(data)
        });

        const result = await response.json();

        if (response.ok) {
            alert(result.message || "Thêm sinh viên thành công!");
            window.location.href = "index.html";
        } else {
            alert(result.message || "Thêm sinh viên thất bại.");
        }
    } catch (error) {
        console.error("Lỗi khi gọi API:", error);
        alert("Lỗi kết nối đến máy chủ. Hãy kiểm tra lại API Swagger.");
    }
});