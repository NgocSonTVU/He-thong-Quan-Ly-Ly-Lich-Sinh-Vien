function currentUser() {
    const u = localStorage.getItem("ql_user");

    if (!u) {
        location.href = "login.html";
        return null;
    }

    return JSON.parse(u);
}

async function loadFaculties() {
    const u = currentUser();
    if (!u) return;

    const response = await fetch("/api/faculties");
    const data = await response.json();

    const facultyTable = document.getElementById("facultyTable");
    if (!facultyTable) return;

    facultyTable.innerHTML = data.map(k => `
        <tr>
            <td>${k.maKhoa}</td>
            <td>${k.tenKhoa}</td>
            <td>
                <a class="action-link" href="lop.html?makhoa=${(k.maKhoa || "").trim()}">
    Xem lớp
</a>
            </td>
        </tr>
    `).join("");
}

loadFaculties();