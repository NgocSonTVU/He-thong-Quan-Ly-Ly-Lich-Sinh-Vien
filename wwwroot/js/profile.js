let students = [];
let selected = null;
let currentProfile = null;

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

function fmtDate(v) {
    return v ? String(v).substring(0, 10) : "";
}

function val(id) {
    const el = document.getElementById(id);
    return el ? (el.value || null) : null;
}

function set(id, value) {
    const el = document.getElementById(id);

    if (el) {
        el.value = value ?? "";
    }
}

function boolVal(id) {
    const el = document.getElementById(id);
    return el ? el.checked : false;
}

function setBool(id, value) {
    const el = document.getElementById(id);

    if (el) {
        el.checked = !!value;
    }
}

function renderStudents(list) {
    const box = document.getElementById("studentList");

    if (!box) return;

    box.innerHTML =
        list.map(s => `
            <div class="student-item ${selected === s.maSV ? "active" : ""}"
                 onclick="selectStudent('${s.maSV}')">
                <b>${s.maSV}</b><br>
                ${s.hoTen ?? ""}
            </div>
        `).join("") || "<p>Không có sinh viên phù hợp.</p>";
}

async function safeFetchJson(url, fallback) {
    try {
        const res = await fetch(url);

        if (!res.ok) {
            return fallback;
        }

        return await res.json();
    } catch {
        return fallback;
    }
}

async function init() {
    const u = currentUser();
    if (!u) return;

    const userInfo = document.getElementById("userInfo");

    if (userInfo) {
        userInfo.textContent = `${u.displayName}: ${u.username}`;
    }

    const res = await fetch("/api/students");

    if (!res.ok) {
        alert("Không tải được danh sách sinh viên.");
        return;
    }

    students = await res.json();

    if (u.role === "Teacher" || u.role === "Student") {
        students = students.filter(s => s.maLop === u.maLop);
    }

    renderStudents(students);

    const params = new URLSearchParams(location.search);
    let maSV = params.get("masv");

    if (u.role === "Student") {
        maSV = u.maSV || u.username;
    }

    if (!maSV) {
        maSV = students[0]?.maSV;
    }

    if (maSV) {
        await selectStudent(maSV);
    }

    applyPermission(u);
}

function applyPermission(user) {
    if (user.role !== "Student") return;

    const form = document.getElementById("profileForm");

    if (!form) return;

    form.querySelectorAll("input, select, textarea").forEach(el => {
        el.disabled = true;
    });

    const saveBtn = form.querySelector(".btn-save, .btn");

    if (saveBtn) {
        saveBtn.style.display = "none";
    }
}

async function selectStudent(maSV) {
    const u = currentUser();

    if (u.role === "Student" && maSV !== u.maSV && maSV !== u.username) {
        alert("Sinh viên chỉ được xem hồ sơ của chính mình.");
        return;
    }

    selected = maSV;
    renderStudents(students);

    const profile = await safeFetchJson(`/api/students/${maSV}`, null);

    if (!profile || profile.message) {
        alert("Không tìm thấy hồ sơ sinh viên.");
        return;
    }

    currentProfile = profile;

    const relatives = await safeFetchJson(`/api/students/${maSV}/relatives`, []);
    const history = await safeFetchJson(`/api/students/${maSV}/history`, []);
    const works = await safeFetchJson(`/api/students/${maSV}/works`, []);

    fillProfile(profile);
    fillRelatives(relatives);
    fillHistory(history);
    fillWorks(works);

    const notice = document.getElementById("notice");

    if (notice) {
        notice.textContent = `Đang xem hồ sơ sinh viên: ${profile.hoTen}`;
    }
}

function fillProfile(p) {
    set("MaSV", p.maSV);
    set("HoTen", p.hoTen);
    set("NgaySinh", fmtDate(p.ngaySinh));

    set("GioiTinh", String(p.gioiTinh ?? false));

    set("CCCD", p.cccd);
    set("SDT", p.sdt);
    set("Email", p.email);

    set("KyHieuTruong", p.kyHieuTruong);
    set("MaKhuVuc", p.maKhuVuc);
    set("MaMon", p.maMon);

    set("Diem", p.diem);
    set("DiemThuong", p.diemThuong);
    set("TongDiem", p.tongDiem);

    set("DC_ThuongTru", p.dC_ThuongTru);
    set("DC_TamTru", p.dC_TamTru);

    set("MaDT", p.maDT);
    set("MaTonGiao", p.maTonGiao);
    set("MaQT", p.maQT);
    set("MaTP", p.maTP);

    setBool("Doanvien", p.doanvien);
    set("NgayVaoDoan", fmtDate(p.ngayVaoDoan));

    setBool("Dangvien", p.dangvien);
    set("NgayVaoDang", fmtDate(p.ngayVaoDang));
}

function fillRelatives(data) {
    const table = document.getElementById("relativeTable");

    if (!table) return;

    table.innerHTML =
        data.map(x => `
            <tr>
                <td>${x.tenQH ?? ""}</td>
                <td>${x.hoTenTN ?? ""}</td>
                <td>${fmtDate(x.ngaySinh)}</td>
                <td>${x.sdt ?? ""}</td>
                <td>${x.email ?? ""}</td>
                <td>${x.dC_ThuongTru ?? ""}</td>
            </tr>
        `).join("") ||
        `<tr><td colspan="6">Chưa có dữ liệu thân nhân.</td></tr>`;
}

function fillHistory(data) {
    const table = document.getElementById("historyTable");

    if (!table) return;

    table.innerHTML =
        data.map(x => `
            <tr>
                <td>${x.loai ?? ""}</td>
                <td>${x.noiDung ?? ""}</td>
                <td>${fmtDate(x.thoiGian)}</td>
            </tr>
        `).join("") ||
        `<tr><td colspan="3">Chưa có dữ liệu học tập/kỷ luật.</td></tr>`;
}

function fillWorks(data) {
    const table = document.getElementById("workTable");

    if (!table) return;

    table.innerHTML =
        data.map(x => `
            <tr>
                <td>${x.tenToChuc ?? ""}</td>
                <td>${x.tenChucVu ?? ""}</td>
                <td>${fmtDate(x.ngayNhanChucVu)}</td>
                <td>${fmtDate(x.ngayKetThucCV)}</td>
            </tr>
        `).join("") ||
        `<tr><td colspan="4">Chưa có dữ liệu công tác.</td></tr>`;
}

document.querySelectorAll(".tab-btn").forEach(btn => {
    btn.addEventListener("click", () => {
        document.querySelectorAll(".tab-btn")
            .forEach(x => x.classList.remove("active"));

        document.querySelectorAll(".tab")
            .forEach(x => x.classList.remove("active"));

        btn.classList.add("active");

        const tab = document.getElementById(btn.dataset.tab);

        if (tab) {
            tab.classList.add("active");
        }
    });
});

const searchInput = document.getElementById("searchStudent");

if (searchInput) {
    searchInput.addEventListener("input", e => {
        const keyword = e.target.value.toLowerCase();

        const filtered = students.filter(s =>
            String(s.maSV).toLowerCase().includes(keyword) ||
            String(s.hoTen).toLowerCase().includes(keyword)
        );

        renderStudents(filtered);
    });
}

const profileForm = document.getElementById("profileForm");

if (profileForm) {
    profileForm.addEventListener("submit", async e => {
        e.preventDefault();

        const user = JSON.parse(localStorage.getItem("ql_user"));

        if (user.role === "Student") {
            alert("Sinh viên chỉ được xem hồ sơ, không được chỉnh sửa.");
            return;
        }

        if (!selected) {
            alert("Chưa chọn sinh viên.");
            return;
        }

        const oldProfile = currentProfile || {};

        const body = {
            maSV: val("MaSV"),
            soBaoDanh: oldProfile.soBaoDanh,
            hoTen: val("HoTen"),
            ngaySinh: val("NgaySinh"),
            gioiTinh: document.getElementById("GioiTinh").value === "true",

            noiSinh: oldProfile.noiSinh,
            cccd: val("CCCD"),
            sdt: val("SDT"),
            email: val("Email"),

            dC_ThuongTru: val("DC_ThuongTru"),
            dC_TamTru: val("DC_TamTru"),

            namTotNghiep: oldProfile.namTotNghiep,
            soTheSV: oldProfile.soTheSV,

            maLop: oldProfile.maLop,

            maTonGiao: val("MaTonGiao"),
            maQT: val("MaQT"),
            maDT: val("MaDT"),
            maTP: val("MaTP"),

            maKhuVuc: val("MaKhuVuc"),
            kyHieuTruong: val("KyHieuTruong"),
            maMon: val("MaMon"),

            diem: Number(val("Diem") || 0),
            diemThuong: Number(val("DiemThuong") || 0),
            tongDiem: Number(val("TongDiem") || 0),

            doanvien: boolVal("Doanvien"),
            ngayVaoDoan: val("NgayVaoDoan"),

            dangvien: boolVal("Dangvien"),
            ngayVaoDang: val("NgayVaoDang")
        };

        try {
            const res = await fetch(`/api/students/${selected}`, {
                method: "PUT",
                headers: {
                    "Content-Type": "application/json"
                },
                body: JSON.stringify(body)
            });

            const result = await res.json();

            if (res.ok) {
                const notice = document.getElementById("notice");

                if (notice) {
                    notice.textContent = result.message;
                }

                alert("Cập nhật hồ sơ thành công!");

                await selectStudent(selected);
            } else {
                alert(result.message || "Lưu thất bại!");
            }

        } catch (err) {
            console.error(err);
            alert("Lỗi kết nối API!");
        }
    });
}
// ======================================================
// DỮ LIỆU GIẢ LẬP CHỨC VỤ CHO 5 SINH VIÊN LỚP DA23TTD
// ======================================================
const mockChucVu = [
    // 1. Nguyễn Văn An: Lớp trưởng kiêm Bí thư chi đoàn
    { maSV: "110123161", chucVu: "Lớp trưởng", ngayBatDau: "2023-09-05", ngayKetThuc: "2027-09-05" },
    { maSV: "110123161", chucVu: "Bí thư chi đoàn", ngayBatDau: "2023-10-15", ngayKetThuc: "2024-10-15" },

    // 2. Lê Minh Khang: Lớp phó kiêm Phó bí thư chi đoàn
    { maSV: "110123163", chucVu: "Lớp phó", ngayBatDau: "2023-09-05", ngayKetThuc: "2027-09-05" },
    { maSV: "110123163", chucVu: "Phó bí thư chi đoàn", ngayBatDau: "2023-10-15", ngayKetThuc: "2024-10-15" },

    // 3. Phạm Ngọc Lan: Ủy viên
    { maSV: "110123164", chucVu: "Ủy viên Ban chấp hành", ngayBatDau: "2023-10-15", ngayKetThuc: "2024-10-15" },

    // 4. Võ Quốc Huy: Ủy viên
    { maSV: "110123165", chucVu: "Ủy viên Ban chấp hành", ngayBatDau: "2023-10-15", ngayKetThuc: "2024-10-15" },

    // 5. Đặng Thanh Tùng: Ủy viên
    { maSV: "110123166", chucVu: "Ủy viên Ban chấp hành", ngayBatDau: "2023-10-15", ngayKetThuc: "2024-10-15" }
];

// Hàm chuyển đổi định dạng ngày từ YYYY-MM-DD sang DD/MM/YYYY cho đẹp
function formatDateVN(dateStr) {
    if (!dateStr) return "";
    const [y, m, d] = dateStr.split('-');
    return `${d}/${m}/${y}`;
}

// Hàm render dữ liệu vào bảng Chức vụ (Tab 5)
function renderChucVu(maSV) {
    const tbody = document.getElementById("workTable");
    if (!tbody) return;

    // Lọc ra các chức vụ của đúng sinh viên đang được chọn
    const data = mockChucVu.filter(item => item.maSV === maSV);

    // Nếu sinh viên không có chức vụ nào
    if (data.length === 0) {
        tbody.innerHTML = `
            <tr>
                <td colspan="3" style="text-align: center; padding: 20px; color: #64748b;">
                    Sinh viên này hiện không giữ chức vụ nào trong lớp.
                </td>
            </tr>`;
        return;
    }

    // Nếu có chức vụ thì in ra bảng
    tbody.innerHTML = data.map(item => `
        <tr>
            <td><strong style="color: #0f5f89;">${item.chucVu}</strong></td>
            <td>${formatDateVN(item.ngayBatDau)}</td>
            <td>${formatDateVN(item.ngayKetThuc) || "Đang đương nhiệm"}</td>
        </tr>
    `).join("");
}

// ======================================================
// CÁCH GỌI HÀM: (Bạn cần gắn hàm này vào nơi xử lý khi chọn 1 sinh viên)
// ======================================================
// Lấy mã sinh viên từ URL (nếu có)
document.addEventListener("DOMContentLoaded", () => {
    const urlParams = new URLSearchParams(window.location.search);
    const maSV = urlParams.get("masv");

    if (maSV) {
        renderChucVu(maSV);
    }
});

init();