document.addEventListener("DOMContentLoaded", async function () {
    const tableBody = document.getElementById("studentTableBody");
    const totalSpan = document.getElementById("totalStudents");
    const searchInput = document.getElementById("searchTable");
    const classFilter = document.getElementById("filterClass");

    let studentsData = []; // Biến lưu trữ toàn bộ dữ liệu sinh viên
    const user = JSON.parse(localStorage.getItem("ql_user")); // Lấy thông tin người đăng nhập

    // 1. Hàm gọi API lấy dữ liệu
    async function loadStudents() {
        try {
            console.log("Đang bắt đầu gọi API...");
            const response = await fetch("/api/students");

            console.log("Trạng thái API trả về:", response.status);

            if (response.ok) {
                let data = await response.json();

                // PHÂN QUYỀN DỮ LIỆU: Giảng viên hoặc Sinh viên chỉ thấy sinh viên lớp mình
                if (user && (user.role === "Teacher" || user.role === "Student")) {
                    data = data.filter(s => s.maLop === user.maLop);
                }

                studentsData = data;
                console.log("Dữ liệu lấy được:", studentsData);
                renderTable(studentsData);
            } else {
                tableBody.innerHTML = `<tr><td colspan="7" style="text-align:center;color:red;">Lỗi API: ${response.status} - ${response.statusText}</td></tr>`;
            }
        } catch (error) {
            console.error("Chi tiết lỗi:", error);
            tableBody.innerHTML = `<tr><td colspan="7" style="text-align:center;color:red;">Không thể kết nối API. Mở F12 xem Console!</td></tr>`;
        }
    }

    // 2. Hàm vẽ bảng
    function renderTable(data) {
        tableBody.innerHTML = "";
        totalSpan.textContent = data.length;

        if (data.length === 0) {
            tableBody.innerHTML = `<tr><td colspan="7" style="text-align:center; padding: 20px;">Không tìm thấy sinh viên nào</td></tr>`;
            return;
        }

        data.forEach((sv, index) => {
            const tr = document.createElement("tr");
            tr.style.borderBottom = "1px solid #e2e8f0";

            const gioiTinh = sv.gioiTinh ? "Nữ" : "Nam";

            // Xử lý cột khen thưởng
            const khenThuongHTML = sv.khenThuong
                ? `<span style="background: #fef3c7; color: #d97706; padding: 4px 10px; border-radius: 12px; font-size: 12px; font-weight: bold; white-space: nowrap;">🏆 ${sv.khenThuong}</span>`
                : `<span style="color: #94a3b8;">-</span>`;

            // PHÂN QUYỀN NÚT BẤM: Xây dựng nhóm nút thao tác tùy theo Role
            // Nút Xem (Mắt) thì ai cũng có
            let actionButtons = `
                <button title="Xem hồ sơ" onclick="location.href='hoso.html?masv=${sv.maSV}'" style="background:#3b82f6; color:white; border:none; padding:6px 10px; border-radius:4px; cursor:pointer;">👁️</button>
            `;

            // Nếu không phải Sinh viên (tức là Admin hoặc Giảng viên) thì cộng thêm nút Sửa và Xóa
            if (user && user.role !== "Student") {
                actionButtons += `
                    <button title="Sửa" onclick="location.href='hoso.html?masv=${sv.maSV}'" style="background:#f59e0b; color:white; border:none; padding:6px 10px; border-radius:4px; cursor:pointer; margin-left: 5px;">✏️</button>
                    <button title="Xóa" onclick="xoaSinhVien('${sv.maSV}')" style="background:#ef4444; color:white; border:none; padding:6px 10px; border-radius:4px; cursor:pointer; margin-left: 5px;">🗑️</button>
                `;
            }

            tr.innerHTML = `
                <td style="padding: 12px;">${index + 1}</td>
                <td style="padding: 12px; font-weight: 600; color: #2563eb;">${sv.maSV}</td>
                <td style="padding: 12px;">${sv.hoTen}</td>
                <td style="padding: 12px;">${gioiTinh}</td>
                <td style="padding: 12px;"><span style="background: #e0e7ff; color: #4338ca; padding: 4px 8px; border-radius: 12px; font-size: 0.85em; font-weight: bold;">${sv.maLop}</span></td>
                <td style="padding: 12px;">${khenThuongHTML}</td>
                <td style="padding: 12px; text-align: center; display: flex; justify-content: center;">
                    ${actionButtons}
                </td>
            `;
            tableBody.appendChild(tr);
        });
    }

    // 3. Chức năng tìm kiếm và lọc thời gian thực
    function filterData() {
        const keyword = searchInput.value.toLowerCase();
        const lop = classFilter.value;

        const filteredData = studentsData.filter(sv => {
            const matchNameOrID = sv.hoTen.toLowerCase().includes(keyword) || sv.maSV.toLowerCase().includes(keyword);
            const matchClass = lop === "" || sv.maLop === lop;
            return matchNameOrID && matchClass;
        });

        renderTable(filteredData);
    }

    searchInput.addEventListener("input", filterData);
    classFilter.addEventListener("change", filterData);

    // Chạy lần đầu tiên
    loadStudents();
});

// ==========================================
// HÀM XÓA SINH VIÊN (Đặt bên ngoài DOMContentLoaded để HTML gọi được)
// ==========================================
window.xoaSinhVien = async function (maSV) {
    const user = JSON.parse(localStorage.getItem("ql_user"));

    // Bảo mật kép: Chặn từ Frontend lỡ sinh viên cố tình can thiệp HTML
    if (user && user.role === "Student") {
        alert("Sinh viên không có quyền xóa dữ liệu!");
        return;
    }

    const xacNhan = confirm(`Bạn có chắc chắn muốn xóa sinh viên có mã: ${maSV} không? Hành động này không thể hoàn tác.`);

    if (xacNhan) {
        try {
            const response = await fetch(`/api/students/${maSV}`, {
                method: 'DELETE'
            });

            if (response.ok) {
                alert("Đã xóa sinh viên thành công!");
                location.reload(); // Tải lại trang để cập nhật danh sách
            } else {
                const errData = await response.json();
                alert("Lỗi khi xóa: " + (errData.message || response.statusText));
            }
        } catch (error) {
            console.error("Lỗi xóa sinh viên:", error);
            alert("Không thể kết nối đến máy chủ để xóa sinh viên.");
        }
    }
};