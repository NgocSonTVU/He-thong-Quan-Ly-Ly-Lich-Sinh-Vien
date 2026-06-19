function currentUser() {
    const u = localStorage.getItem("ql_user");

    if (!u) {
        location.href = "login.html";
        return null;
    }

    return JSON.parse(u);
}

let students = [];

async function loadStudents() {
    const u = currentUser();
    if (!u) return;

    const response = await fetch("/api/students");
    students = await response.json();

    if (u.role === "Teacher" || u.role === "Student") {
        students = students.filter(s => (s.maLop || "").trim() === (u.maLop || "").trim());
    }

    const maSVSelect = document.getElementById("maSV");

    maSVSelect.innerHTML = `
        <option value="">-- Chọn sinh viên --</option>
        ${students.map(s => `
            <option value="${(s.maSV || "").trim()}">
                ${(s.maSV || "").trim()} - ${s.hoTen} - ${(s.maLop || "").trim()}
            </option>
        `).join("")}
    `;
}

async function loadRewards() {
    const response = await fetch("/api/rewards");
    const rewards = await response.json();

    const rewardTable = document.getElementById("rewardTable");
    const rewardTotal = document.getElementById("rewardTotal");

    if (!rewardTable) return;

    if (rewards.length === 0) {
        rewardTable.innerHTML = `
            <tr>
                <td colspan="7" style="text-align:center; padding:20px;">
                    Chưa có sinh viên nào được khen thưởng
                </td>
            </tr>
        `;

        if (rewardTotal) rewardTotal.textContent = "0 khen thưởng";
        return;
    }

    rewardTable.innerHTML = rewards.map(r => `
        <tr>
            <td>${r.maSV}</td>
            <td>${r.hoTen}</td>
            <td>${r.maLop}</td>
            <td>${r.noiDung}</td>
            <td>${r.ngayKhenThuong}</td>
            <td>${r.ghiChu || ""}</td>
            <td>
                <button class="danger-btn" onclick="deleteReward(${r.maKT})">
                    Xóa
                </button>
            </td>
        </tr>
    `).join("");

    if (rewardTotal) rewardTotal.textContent = rewards.length + " khen thưởng";
}

async function saveReward(e) {
    e.preventDefault();

    const maSV = document.getElementById("maSV").value;
    const noiDung = document.getElementById("noiDung").value.trim();
    const ngayKhenThuong = document.getElementById("ngayKhenThuong").value;
    const ghiChu = document.getElementById("ghiChu").value.trim();

    if (!maSV || !noiDung || !ngayKhenThuong) {
        alert("Vui lòng nhập đầy đủ thông tin khen thưởng.");
        return;
    }

    const data = {
        maSV,
        noiDung,
        ngayKhenThuong,
        ghiChu
    };

    const response = await fetch("/api/rewards", {
        method: "POST",
        headers: {
            "Content-Type": "application/json"
        },
        body: JSON.stringify(data)
    });

    if (!response.ok) {
        alert("Thêm khen thưởng thất bại.");
        return;
    }

    alert("Đã thêm khen thưởng thành công.");

    document.getElementById("rewardForm").reset();
    loadRewards();
}

async function deleteReward(maKT) {
    if (!confirm("Bạn có chắc muốn xóa khen thưởng này không?")) return;

    const response = await fetch(`/api/rewards/${maKT}`, {
        method: "DELETE"
    });

    if (!response.ok) {
        alert("Xóa khen thưởng thất bại.");
        return;
    }

    loadRewards();
}

document.addEventListener("DOMContentLoaded", () => {
    const form = document.getElementById("rewardForm");

    if (form) {
        form.addEventListener("submit", saveReward);
    }

    loadStudents();
    loadRewards();
});