function currentUser() {
    const u = localStorage.getItem("ql_user");

    if (!u) {
        location.href = "login.html";
        return null;
    }

    return JSON.parse(u);
}

function logout() {
    localStorage.removeItem("ql_user");
    location.href = "login.html";
}

function getInitial(name) {
    if (!name) return "S";

    const parts = name.trim().split(" ");
    return parts[parts.length - 1].charAt(0).toUpperCase();
}

function setText(id, value) {
    const element = document.getElementById(id);

    if (element) {
        element.textContent = value;
    }
}

async function loadDashboard() {
    const u = currentUser();
    if (!u) return;

    try {
        const res = await fetch("/api/students");

        if (!res.ok) {
            alert("API /api/students bị lỗi: " + res.status);
            return;
        }

        let data = await res.json();

        console.log("Dữ liệu sinh viên:", data);

        // Lọc danh sách sinh viên theo lớp cho Giảng viên hoặc Sinh viên
        if (u.role === "Teacher" || u.role === "Student") {
            data = data.filter(s => s.maLop === u.maLop);
        }

        const params = new URLSearchParams(window.location.search);
        const maLop = params.get("malop");

        // Lọc theo lớp cho Admin nếu có tham số trên URL
        if (maLop && u.role === "Admin") {
            data = data.filter(s => s.maLop === maLop);
        }

        setText("studentCount", data.length);

        await loadClassCount(u);

        renderClassStats(data);

        // Truyền thêm 'u' vào để xử lý hiển thị "Hồ sơ của bạn"
        renderMiniStudentList(data, u);

        renderStudentTable(data, u);

    } catch (err) {
        alert("Không gọi được API sinh viên. Mở F12 xem Console.");
        console.error(err);
    }
}

async function loadClassCount(user) {
    try {
        const classRes = await fetch("/api/classes");

        if (!classRes.ok) {
            setText("classCount", 0);
            return;
        }

        let classes = await classRes.json();

        if (user.role === "Teacher" || user.role === "Student") {
            classes = classes.filter(c => c.maLop === user.maLop);
        }

        setText("classCount", classes.length);

    } catch (err) {
        console.error("Lỗi tải lớp:", err);
        setText("classCount", 0);
    }
}

function renderClassStats(data) {
    const box = document.getElementById("classStats");

    if (!box) return;

    const grouped = {};

    data.forEach(s => {
        const lop = s.tenLop || s.maLop || "Chưa có lớp";
        grouped[lop] = (grouped[lop] || 0) + 1;
    });

    const values = Object.values(grouped);
    const max = values.length > 0 ? Math.max(...values) : 1;

    const colors = ["#2d9cdb", "#22c55e", "#f97316", "#8b5cf6"];

    box.innerHTML =
        Object.keys(grouped).map((lop, index) => {
            const count = grouped[lop];
            const percent = Math.round((count / max) * 100);

            return `
                <div class="class-stat-item">
                    <div class="class-stat-top">
                        <span>${lop}</span>
                        <b>${count} SV</b>
                    </div>

                    <div class="progress-track">
                        <div class="progress-fill"
                             style="width:${percent}%;background:${colors[index % colors.length]}">
                        </div>
                    </div>
                </div>
            `;
        }).join("") || "<p>Chưa có dữ liệu lớp.</p>";
}

// ==== HÀM ĐÃ ĐƯỢC CHỈNH SỬA ĐỂ PHÂN QUYỀN ====
function renderMiniStudentList(data, user) {
    const box = document.getElementById("miniStudentList");
    if (!box) return;

    let displayData = [];

    // Nếu là sinh viên, CHỈ hiển thị đúng hồ sơ của sinh viên đó
    if (user.role === "Student") {
        const myProfile = data.find(s => s.maSV === user.maSV);

        // Đổi tiêu đề Panel (Tùy chọn: bạn có thể ẩn dòng này đi nếu muốn giữ nguyên tiêu đề "Sinh viên trong hệ thống")
        const titleH2 = box.previousElementSibling.querySelector("h2");
        if (titleH2) titleH2.textContent = "Hồ sơ của bạn";

        // Ẩn nút "Xem tất cả" vì sinh viên không cần nút này ở đây
        const seeAllLink = box.previousElementSibling.querySelector("a");
        if (seeAllLink) seeAllLink.style.display = "none";

        if (myProfile) {
            displayData = [myProfile];
        } else {
            box.innerHTML = "<p>Không tìm thấy hồ sơ của bạn trong hệ thống.</p>";
            return;
        }
    } else {
        // Nếu là Admin/Giảng viên, lấy 6 sinh viên đầu tiên (hoặc ngẫu nhiên)
        displayData = data.slice(0, 6);
    }

    box.innerHTML =
        displayData.map(s => `
            <div class="mini-student">
                <div class="mini-avatar">${getInitial(s.hoTen)}</div>

                <div class="mini-info">
                    <b>${s.hoTen}</b>
                    <p>${s.maSV} - ${s.tenLop ?? ""}</p>
                </div>

                <a href="hoso.html?masv=${s.maSV}" class="action-link" style="padding: 6px 12px; font-size: 13px;">
                    Xem
                </a>
            </div>
        `).join("") || "<p>Chưa có sinh viên.</p>";
}
// ===============================================

function renderStudentTable(data, user) {
    const tbody = document.getElementById("studentTable");

    if (!tbody) return;

    tbody.innerHTML =
        data.map(s => `
            <tr>
                <td>${s.maSV}</td>

                <td>
                    <div class="student-name-cell">
                        <span class="table-avatar">${getInitial(s.hoTen)}</span>

                        <div>
                            <b>${s.hoTen}</b>
                            <p>${s.email ?? ""}</p>
                        </div>
                    </div>
                </td>

                <td>${s.email ?? ""}</td>
                <td>${s.sdt ?? ""}</td>
                <td>${s.tenLop ?? ""}</td>

                <td>
                    <a class="action-link" href="hoso.html?masv=${s.maSV}">
                        ${user.role === "Student" ? "Xem" : "Xem/Sửa"}
                    </a>

                    ${user.role !== "Student" ? `
                        <button class="delete-btn"
                                onclick="deleteStudent('${s.maSV}')">
                            Xóa
                        </button>
                    ` : ""}
                </td>
            </tr>
        `).join("") ||
        `
            <tr>
                <td colspan="6" style="text-align: center; padding: 20px;">Không có sinh viên trong lớp này.</td>
            </tr>
        `;
}

async function deleteStudent(maSV) {
    const u = currentUser();

    if (u.role === "Student") {
        alert("Sinh viên không có quyền xóa.");
        return;
    }

    const responseCheck = await fetch(`/api/students/${maSV}`);
    const sv = await responseCheck.json();

    if (u.role === "Teacher" && sv.maLop !== u.maLop) {
        alert("Giảng viên chỉ được xóa sinh viên lớp mình cố vấn.");
        return;
    }

    const check = confirm("Bạn có chắc muốn xóa sinh viên này không?");

    if (!check) return;

    const response = await fetch(`/api/Students/${maSV}`, {
        method: "DELETE"
    });

    const result = await response.json();

    alert(result.message);

    if (response.ok) {
        location.reload();
    }
}

async function loadRewardCount() {
    const rewardCount = document.getElementById("rewardCount");

    if (!rewardCount) return;

    try {
        const response = await fetch("/api/rewards/count");
        const data = await response.json();

        rewardCount.textContent = data.count;
    } catch (error) {
        console.error("Lỗi tải số khen thưởng:", error);
        rewardCount.textContent = "0";
    }
}

document.addEventListener("DOMContentLoaded", () => {
    loadRewardCount();
    loadDashboard();
});