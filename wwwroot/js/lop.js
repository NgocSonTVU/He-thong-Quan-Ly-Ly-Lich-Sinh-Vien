const params = new URLSearchParams(window.location.search);
const maKhoaDangChon = params.get("makhoa");

function currentUser() {
    const u = localStorage.getItem("ql_user");

    if (!u) {
        location.href = "login.html";
        return null;
    }

    return JSON.parse(u);
}

async function loadClasses() {
    const u = currentUser();
    if (!u) return;

    const response = await fetch("/api/classes");
    let data = await response.json();

    // lọc theo khoa nếu có makhoa trên link
    if (maKhoaDangChon) {
        data = data.filter(c =>
            (c.maKhoa || "").trim() === maKhoaDangChon.trim()
        );
    }

    // giáo viên và sinh viên chỉ xem lớp của mình
    if (u.role === "Teacher" || u.role === "Student") {
        data = data.filter(c =>
            (c.maLop || "").trim() === (u.maLop || "").trim()
        );
    }

    const classTable = document.getElementById("classTable");
    if (!classTable) return;

    if (data.length === 0) {
        classTable.innerHTML = `
            <tr>
                <td colspan="4" style="text-align:center; padding:25px;">
                    Không có lớp nào thuộc khoa này
                </td>
            </tr>
        `;
        return;
    }

    classTable.innerHTML = data.map(c => `
        <tr>
            <td>${(c.maLop || "").trim()}</td>
            <td>${c.tenLop}</td>
            <td>${c.khoaHoc}</td>
            <td>
                <a class="action-link" href="index.html?malop=${(c.maLop || "").trim()}">
                    Xem sinh viên
                </a>
            </td>
        </tr>
    `).join("");
}

loadClasses();