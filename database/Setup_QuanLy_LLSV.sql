-- ==========================================
-- 1. TẠO CƠ SỞ DỮ LIỆU
-- ==========================================
CREATE DATABASE QuanLy_LLSV;
GO

USE QuanLy_LLSV;
GO

-- ==========================================
-- 2. CÁC BẢNG DANH MỤC ĐỘC LẬP (Không chứa khóa ngoại)
-- ==========================================

CREATE TABLE TONGIAO (
    MaTonGiao CHAR(10) PRIMARY KEY,
    TenTonGiao NVARCHAR(20)
);

CREATE TABLE QUOCTICH (
    MaQT CHAR(10) PRIMARY KEY,
    TenQT NVARCHAR(50)
);

CREATE TABLE DANTOC (
    MaDT CHAR(10) PRIMARY KEY,
    TenDanToc NVARCHAR(50)
);

CREATE TABLE TP_XUATTHAN (
    MaTP CHAR(10) PRIMARY KEY,
    TenThanhPhan NVARCHAR(100)
);

CREATE TABLE KHUVUCTUYENSINH (
    MaKhuVuc CHAR(10) PRIMARY KEY,
    TenKhuVuc NVARCHAR(50)
);

CREATE TABLE KYHIEUTRUONG (
    KyHieuTruong CHAR(10) PRIMARY KEY,
    TenTruong NVARCHAR(100)
);

CREATE TABLE KHOA (
    MaKhoa CHAR(10) PRIMARY KEY,
    TenKhoa NVARCHAR(100)
);

CREATE TABLE MOIQUANHE (
    MaMQH CHAR(5) PRIMARY KEY,
    TenQH NVARCHAR(50)
);

CREATE TABLE MONTUYENSINH (
    MaMon CHAR(10) PRIMARY KEY,
    TenMon NVARCHAR(20)
);

CREATE TABLE CHUCVU (
    MaChucVu CHAR(10) PRIMARY KEY,
    TenChucVu NVARCHAR(50)
);

CREATE TABLE TOCHUCDOANTHECTXH (
    MaToChuc CHAR(10) PRIMARY KEY,
    TenToChuc NVARCHAR(100),
    NgayBatDau DATE,
    NgayKetThuc DATE
);

CREATE TABLE XL_HocTap (
    MaHocTap CHAR(10) PRIMARY KEY,
    TenLoaiHT NVARCHAR(10)
);

CREATE TABLE XL_HanhKiem (
    MaHanhKiem CHAR(10) PRIMARY KEY,
    TenLoaiHanhKiem NVARCHAR(10)
);

CREATE TABLE XL_TotNghiep (
    MaTotNghiep CHAR(10) PRIMARY KEY,
    TenLoaiTotNghiep NVARCHAR(10)
);

CREATE TABLE KHENTHUONG (
    MaKT CHAR(10) PRIMARY KEY,
    TenKT NVARCHAR(20)
);

CREATE TABLE KYLUAT (
    MaKL CHAR(10) PRIMARY KEY,
    TenKL NVARCHAR(20)
);

-- ==========================================
-- 3. CÁC BẢNG ĐƠN VỊ HÀNH CHÍNH & LỚP HỌC
-- ==========================================

CREATE TABLE NGANH (
    MaNganh CHAR(10) PRIMARY KEY,
    TenNganh NVARCHAR(100),
    MaKhoa CHAR(10),
    FOREIGN KEY (MaKhoa) REFERENCES KHOA(MaKhoa)
);

CREATE TABLE LOP (
    MaLop CHAR(10) PRIMARY KEY,
    TenLop NVARCHAR(15),
    KhoaHoc NVARCHAR(20),
    MaNganh CHAR(10),
    FOREIGN KEY (MaNganh) REFERENCES NGANH(MaNganh)
);
-- ==========================================
-- 4. BẢNG TRUNG TÂM (LÝ LỊCH SINH VIÊN)
-- ==========================================

CREATE TABLE SINHVIEN (
    MaSV CHAR(9) PRIMARY KEY,
    SoBaoDanh VARCHAR(15), -- Đã bổ sung từ form mẫu
    HoTen NVARCHAR(100) NOT NULL,
    NgaySinh DATE,
    GioiTinh BIT,          -- Tối ưu: 1 là Nữ, 0 là Nam
    NoiSinh NVARCHAR(100),
    CCCD CHAR(12),         -- Tối ưu: Cố định 12 ký tự
    SDT CHAR(10),          -- Tối ưu: Cố định 10 ký tự
    Email VARCHAR(100),
    DC_ThuongTru NVARCHAR(200),
    DC_TamTru NVARCHAR(200),
    NamTotNghiep INT,
    SoTheSV CHAR(6),
    
    -- Thông tin Đoàn / Đảng (Tối ưu thiết kế thực tế)
    Doanvien BIT,          -- 1: Đã vào, 0: Chưa vào
    NgayVaoDoan DATE,
    Dangvien BIT,          -- 1: Đã vào, 0: Chưa vào
    NgayVaoDang DATE,
    
    -- Khóa ngoại thông tin phụ trợ (Tỷ lệ 1,1)
    MaLop CHAR(10),
    MaTonGiao CHAR(10),
    MaQT CHAR(10),
    MaDT CHAR(10),
    MaTP CHAR(10),
    MaKhuVuc CHAR(10),
    KyHieuTruong CHAR(10),
    
    -- Thuộc tính xét tuyển
    MaMon CHAR(10),
    Diem FLOAT,
    DiemThuong FLOAT,
    TongDiem FLOAT,

    -- Cài đặt khóa ngoại
    FOREIGN KEY (MaLop) REFERENCES LOP(MaLop),
    FOREIGN KEY (MaTonGiao) REFERENCES TONGIAO(MaTonGiao),
    FOREIGN KEY (MaQT) REFERENCES QUOCTICH(MaQT),
    FOREIGN KEY (MaDT) REFERENCES DANTOC(MaDT),
    FOREIGN KEY (MaTP) REFERENCES TP_XUATTHAN(MaTP),
    FOREIGN KEY (MaKhuVuc) REFERENCES KHUVUCTUYENSINH(MaKhuVuc),
    FOREIGN KEY (KyHieuTruong) REFERENCES KYHIEUTRUONG(KyHieuTruong),
    FOREIGN KEY (MaMon) REFERENCES MONTUYENSINH(MaMon)
);

-- ==========================================
-- 5. BẢNG PHỤ THUỘC VÀO SINH VIÊN
-- ==========================================

CREATE TABLE THANNHAN (
    MaTN CHAR(9) PRIMARY KEY,
    HoTenTN NVARCHAR(100),
    NgaySinh DATE,
    GioiTinh BIT,          -- Đồng bộ với SINHVIEN
    NoiSinh NVARCHAR(100),
    CCCD CHAR(12),
    SDT CHAR(10),          -- Đồng bộ với SINHVIEN
    Email VARCHAR(100),
    DC_ThuongTru NVARCHAR(200),
    DC_TamTru NVARCHAR(200),
    
    MaSV CHAR(9),
    MaMQH CHAR(5),
    
    FOREIGN KEY (MaSV) REFERENCES SINHVIEN(MaSV),
    FOREIGN KEY (MaMQH) REFERENCES MOIQUANHE(MaMQH)
);

-- ==========================================
-- 6. CÁC BẢNG CHI TIẾT (XỬ LÝ LOGIC 0,n VÀ n,n)
-- ==========================================

CREATE TABLE CT_HOC_TAP (
    MaSV CHAR(9),
    MaHocTap CHAR(10),
    PRIMARY KEY (MaSV, MaHocTap),
    FOREIGN KEY (MaSV) REFERENCES SINHVIEN(MaSV),
    FOREIGN KEY (MaHocTap) REFERENCES XL_HocTap(MaHocTap)
);

CREATE TABLE CT_HANH_KIEM (
    MaSV CHAR(9),
    MaHanhKiem CHAR(10),
    PRIMARY KEY (MaSV, MaHanhKiem),
    FOREIGN KEY (MaSV) REFERENCES SINHVIEN(MaSV),
    FOREIGN KEY (MaHanhKiem) REFERENCES XL_HanhKiem(MaHanhKiem)
);

CREATE TABLE CT_TOT_NGHIEP (
    MaSV CHAR(9),
    MaTotNghiep CHAR(10),
    PRIMARY KEY (MaSV, MaTotNghiep),
    FOREIGN KEY (MaSV) REFERENCES SINHVIEN(MaSV),
    FOREIGN KEY (MaTotNghiep) REFERENCES XL_TotNghiep(MaTotNghiep)
);

-- Chi tiết Khen thưởng (Đã gộp Tg_KT vào Khóa chính)
CREATE TABLE CT_KHEN_THUONG (
    MaSV CHAR(9),
    MaKT CHAR(10),
    Tg_KT DATE,
    PRIMARY KEY (MaSV, MaKT, Tg_KT), 
    FOREIGN KEY (MaSV) REFERENCES SINHVIEN(MaSV),
    FOREIGN KEY (MaKT) REFERENCES KHENTHUONG(MaKT)
);

-- Chi tiết Kỷ luật (Đã gộp Tg_KL vào Khóa chính)
CREATE TABLE CT_KY_LUAT (
    MaSV CHAR(9),
    MaKL CHAR(10),
    Tg_KL DATE,
    PRIMARY KEY (MaSV, MaKL, Tg_KL), 
    FOREIGN KEY (MaSV) REFERENCES SINHVIEN(MaSV),
    FOREIGN KEY (MaKL) REFERENCES KYLUAT(MaKL)
);

-- Chi tiết Công tác (Đã gộp NgayNhanChucVu vào Khóa chính)
CREATE TABLE CONGTAC (
    MaSV CHAR(9),
    MaToChuc CHAR(10),
    MaChucVu CHAR(10),
    NgayNhanChucVu DATE,
    NgayKetThucCV DATE,
    PRIMARY KEY (MaSV, MaToChuc, MaChucVu, NgayNhanChucVu),
    FOREIGN KEY (MaSV) REFERENCES SINHVIEN(MaSV),
    FOREIGN KEY (MaToChuc) REFERENCES TOCHUCDOANTHECTXH(MaToChuc),
    FOREIGN KEY (MaChucVu) REFERENCES CHUCVU(MaChucVu)
);
CREATE TABLE HEDAOTAO (
    MaHe CHAR(10) PRIMARY KEY,
    TenHe NVARCHAR(50)
);
CREATE TABLE GIANGVIEN (
    MaGV CHAR(10) PRIMARY KEY,
    HoTenGV NVARCHAR(100),
    HocHamHocVi NVARCHAR(50),
    SDT CHAR(10),
    Email VARCHAR(100),
    MaKhoa CHAR(10),
    FOREIGN KEY (MaKhoa) REFERENCES KHOA(MaKhoa)
);
ALTER TABLE LOP 
ADD MaHe CHAR(10),
    MaGV CHAR(10);
-- Thiết lập liên kết khóa ngoại cho Hệ đào tạo
ALTER TABLE LOP ADD FOREIGN KEY (MaHe) REFERENCES HEDAOTAO(MaHe);

-- Thiết lập liên kết khóa ngoại cho Giảng viên (Cố vấn học tập)
ALTER TABLE LOP ADD FOREIGN KEY (MaGV) REFERENCES GIANGVIEN(MaGV);

-- ==========================================
-- 1. BẢNG DÂN TỘC (12 Record)
-- ==========================================
INSERT INTO DANTOC (MaDT, TenDanToc) VALUES 
('DT01', N'Kinh'),
('DT02', N'Khmer'),
('DT03', N'Hoa'),
('DT04', N'Chăm'),
('DT05', N'Tày'),
('DT06', N'Thái'),
('DT07', N'Mường'),
('DT08', N'Nùng'),
('DT09', N'H''Mông'),
('DT10', N'Dao');
-- Thêm cho du học sinh

-- ==========================================
-- 2. BẢNG TÔN GIÁO (9 Record)
-- ==========================================
INSERT INTO TONGIAO (MaTonGiao, TenTonGiao) VALUES 
('TG00', N'Không tôn giáo'),
('TG01', N'Phật giáo'),
('TG02', N'Công giáo'),
('TG03', N'Cao Đài'),
('TG04', N'Tin Lành'),
('TG05', N'Phật giáo Hòa Hảo'),
('TG06', N'Hồi giáo');

-- ==========================================
-- 3. BẢNG QUỐC TỊCH (7 Record)
-- ==========================================
INSERT INTO QUOCTICH (MaQT, TenQT) VALUES 
('VN', N'Việt Nam'),
('LA', N'Lào'),
('KH', N'Campuchia'),
('TH', N'Thái Lan'),
('ID', N'Indonesia'),
('CN', N'Trung Quốc'),
('US', N'Mỹ');

-- ==========================================
-- 4. BẢNG THÀNH PHẦN XUẤT THÂN (7 Record)
-- ==========================================
INSERT INTO TP_XUATTHAN (MaTP, TenThanhPhan) VALUES 
('TP01', N'Công nhân viên chức'),
('TP02', N'Nông dân'),
('TP06', N'Công nhân'),
('TP07', N'Khác');

-- ==========================================
-- 5. BẢNG KHU VỰC TUYỂN SINH (4 Record - Giữ nguyên chuẩn Bộ GDĐT)
-- ==========================================
INSERT INTO KHUVUCTUYENSINH (MaKhuVuc, TenKhuVuc) VALUES 
('KV1', N'Khu vực 1'),
('KV2', N'Khu vực 2'),
('KV2NT', N'Khu vực 2 - Nông thôn'),
('KV3', N'Khu vực 3');

-- ==========================================
-- 6. BẢNG KÝ HIỆU TRƯỜNG THPT (Thực tế khu vực ĐBSCL)
-- ==========================================
INSERT INTO KYHIEUTRUONG (KyHieuTruong, TenTruong) VALUES 
-- Cụm 3 trường tại Bến Tre
('BTR01', N'THPT Chuyên Bến Tre'),
('BTR02', N'THPT Nguyễn Đình Chiểu'),

-- Cụm 3 trường tại Vĩnh Long
('VLO01', N'THPT Chuyên Nguyễn Bỉnh Khiêm'),
('VLO02', N'THPT Lưu Văn Liệt'),
('VLO03', N'THPT Phạm Hùng'),

-- Cụm 3 trường tại Cần Thơ
('CTH01', N'THPT Chuyên Lý Tự Trọng'),
('CTH02', N'THPT Châu Văn Liêm'),


-- Các trường tại tỉnh Trà Vinh (Phân bổ theo huyện/thị)
-- Càng Long
('TV01', N'THPT Nguyễn Đáng'),
('TV02', N'THPT Dương Háo Học'),

-- Cầu Kè
('TV03', N'THPT Cầu Kè'),
('TV04', N'THPT Phong Phú'),
-- Duyên Hải
('TV05', N'THPT Duyên Hải'),
('TV06', N'THPT Long Hữu'),
-- Cầu Ngang
('TV07', N'THPT Cầu Ngang A'),
('TV08', N'THPT Nhị Trường'),

-- Châu Thành
('TV09', N'THPT Châu Thành'),
('TV10', N'THPT Hòa Lợi'),
-- Trà Cú
('TV11', N'THPT Trà Cú'),
('TV12', N'THPT Tập Sơn'),
('TV13', N'THPT Đại An'),

('TV14', N'THPT Nguyễn Văn Hai'),
('TV15', N'THPT Dương Quang Đông'),
('TV16', N'THPT Phạm Thái Bường'),
('TV17', N'THPT Chuyên Nguyễn Thiện Thành');

--bảng hệ đào tạo--
INSERT INTO HEDAOTAO (MaHe, TenHe) VALUES 
('DA', N'Đại học chính quy'),
('CA', N'Cao đẳng chính quy');
--Bẩng khoa--
INSERT INTO KHOA (MaKhoa, TenKhoa) VALUES 
('CNTT', N'Công nghệ thông tin'),
('XD', N'Xây dựng'),
('DDT', N'Điện - Điện tử'),
('CKDL', N'Cơ khí - Động lực'),
('KTH', N'Kinh tế'),
('LUAT', N'Luật'),
('QT', N'Quản trị'),
('KT', N'Kế toán'),
-- Bổ sung thêm các khoa đặc trưng
('YD', N'Y Dược'),
('NNTS', N'Nông nghiệp - Thuỷ sản'),
('NN', N'Ngoại ngữ');

-- 3. BẢNG NGÀNH (Map mã ngành khớp với mã Lớp của bạn)
-- ==========================================
INSERT INTO NGANH (MaNganh, TenNganh, MaKhoa) VALUES 
-- Khối Kỹ thuật - Công nghệ
('TT', N'Công nghệ thông tin', 'CNTT'),
('PM', N'Kỹ thuật phần mềm', 'CNTT'),
('XD', N'Kỹ thuật xây dựng', 'XD'),
('DD', N'Kỹ thuật điện', 'DDT'),
('OT', N'Công nghệ kỹ thuật Ô tô', 'CKDL'),
-- Khối Kinh tế - Luật
('KQ', N'Kinh tế quốc tế', 'KTH'),
('LK', N'Luật kinh tế', 'LUAT'),
('QT', N'Quản trị kinh doanh', 'QT'),
('KE', N'Kế toán', 'KT'),
-- Khối Khác
('YD', N'Y khoa', 'YD'),
('TS', N'Nuôi trồng thuỷ sản', 'NNTS'),
('TA', N'Ngôn ngữ Anh', 'NN');

-- 1. KHOA CÔNG NGHỆ THÔNG TIN
INSERT INTO GIANGVIEN (MaGV, HoTenGV, HocHamHocVi, SDT, Email, MaKhoa) VALUES 
('GV001', N'Nguyễn Nhứt Lam', N'Tiến sĩ', '0919556441', 'lamnn@tvu.edu.vn', 'CNTT'),
('GV002', N'Thạch Kọng Saoane', N'Thạc sĩ', '0869847017', 'oane@tvu.edu.vn', 'CNTT'),
('GV003', N'Nguyễn Trần Diễm Hạnh', N'Thạc sĩ', '0842250996', 'diemhanh_tvu@tvu.edu.vn', 'CNTT'),
('GV004', N'Nguyễn Bá Nhiệm', N'Thạc sĩ', '0983303609', 'nhiemnb@tvu.edu.vn', 'CNTT'),
('GV005', N'Lê Phong Dũ', N'Thạc sĩ', '0914256578', 'lpdu@tvu.edu.vn', 'CNTT'),
('GV006', N'Đoàn Phước Miền', N'Thạc sĩ', '0978962954', 'phuocmien@tvu.edu.vn', 'CNTT'),
('GV007', N'Trầm Hoàng Nam', N'Thạc sĩ', '0977810235', 'tramhoangnam@tvu.edu.vn', 'CNTT'),
('GV008', N'Phan Thị Phương Nam', N'Thạc sĩ', '0989236166', 'ptpnam@tvu.edu.vn', 'CNTT'),
('GV009', N'Phạm Minh Đương', N'Thạc sĩ', '0982231344', 'duongminh@tvu.edu.vn', 'CNTT'),
('GV010', N'Nguyễn Thừa Phát Tài', N'Thạc sĩ', '0988345131', 'phattai@tvu.edu.vn', 'CNTT'),
('GV011', N'Nguyễn Ngọc Đan Thanh', N'Thạc sĩ', '0916741252', 'ngocdanthanhdt@tvu.edu.vn', 'CNTT'),
('GV012', N'Nguyễn Khắc Quốc', N'Thạc sĩ', '0918085180', 'nkquoc@tvu.edu.vn', 'CNTT'),
('GV013', N'Nguyễn Hoàng Duy Thiện', N'Thạc sĩ', '0989274222', 'thiennhd@tvu.edu.vn', 'CNTT');

-- 2. KHOA ĐIỆN - ĐIỆN TỬ
INSERT INTO GIANGVIEN (MaGV, HoTenGV, HocHamHocVi, SDT, Email, MaKhoa) VALUES 
('GV014', N'Cao Phương Thảo', N'Thạc sĩ', '0766719277', 'cpthao@tvu.edu.vn', 'DDT'),
('GV015', N'Trần Song Toàn', N'Thạc sĩ', '0917407010', 'tstoan1512@tvu.edu.vn', 'DDT'),
('GV016', N'Lê Minh Hải', N'Thạc sĩ', '0393506484', 'lmhai@tvu.edu.vn', 'DDT');

-- 3. KHOA CƠ KHÍ - ĐỘNG LỰC
INSERT INTO GIANGVIEN (MaGV, HoTenGV, HocHamHocVi, SDT, Email, MaKhoa) VALUES 
('GV017', N'Trương Văn Mến', N'Thạc sĩ', '0329989169', 'tvmen@tvu.edu.vn', 'CKDL'),
('GV018', N'Trần Văn Điền', N'Thạc sĩ', '0918821411', 'dientv@tvu.edu.vn', 'CKDL'),
('GV019', N'Nguyễn Vũ Lực', N'Thạc sĩ', '0966810917', 'nguyenvuluc@tvu.edu.vn', 'CKDL');

-- 4. KHOA XÂY DỰNG
INSERT INTO GIANGVIEN (MaGV, HoTenGV, HocHamHocVi, SDT, Email, MaKhoa) VALUES 
('GV020', N'Huỳnh Văn Hiệp', N'Tiến sĩ', '0963887689', 'hvhiep@tvu.edu.vn', 'XD'),
('GV021', N'Nguyễn Vy Thanh', N'Thạc sĩ', '0939235236', 'vythanh@tvu.edu.vn', 'XD'),
('GV022', N'Đoàn Công Chánh', N'Thạc sĩ', '0908829867', 'doancongchanh@tvu.edu.vn', 'XD');

-- 5. CÁC KHOA KHÁC (Mock data tạm thời để test cho đa dạng)


-- ==========================================
-- BƯỚC 3: NHẬP LẠI BẢNG LỚP 
-- (Sử dụng đúng mã GV thực tế để gán làm Cố vấn học tập)
-- ==========================================
INSERT INTO LOP (MaLop, TenLop, KhoaHoc, MaNganh, MaHe, MaGV) VALUES 
-- Lớp của bạn làm mẫu (Gán Thầy Nguyễn Nhứt Lam làm CVHT)
('DA23TTD', N'Đại học CNTT Khóa 23 Lớp D', '2023-2027', 'TT', 'DA', 'GV001'),

-- Các Lớp khối CNTT (Gán các Thầy Cô nhóm CNTT)
('DA26TTA', N'Đại học CNTT Khóa 26 Lớp A', '2026-2030', 'TT', 'DA', 'GV002'),
('DA26PMA', N'ĐH Kỹ thuật phần mềm Khóa 26 A', '2026-2030', 'PM', 'DA', 'GV003'),

-- Các Lớp khối Kỹ thuật - Công nghệ khác
('CA26XDA', N'Cao đẳng Xây dựng Khóa 26 A', '2026-2029', 'XD', 'CA', 'GV020'), -- Cô Huỳnh Văn Hiệp (XD)
('DA26OTA', N'ĐH Công nghệ Kỹ thuật Ô tô 26 A', '2026-2030', 'OT', 'DA', 'GV017'), -- Thầy Trương Văn Mến (CKDL)
('DA26DDA', N'ĐH Kỹ thuật điện Khóa 26 A', '2026-2030', 'DD', 'DA', 'GV014'); -- Cô Cao Phương Thảo (DDT)



-- ==========================================
-- DỮ LIỆU MẪU BỔ SUNG ĐỂ WEB API CHẠY THỬ
-- Chỉ thêm nếu chưa tồn tại
-- ==========================================
IF NOT EXISTS (SELECT 1 FROM MOIQUANHE WHERE MaMQH='CHA') INSERT INTO MOIQUANHE VALUES ('CHA', N'Cha');
IF NOT EXISTS (SELECT 1 FROM MOIQUANHE WHERE MaMQH='ME') INSERT INTO MOIQUANHE VALUES ('ME', N'Mẹ');
IF NOT EXISTS (SELECT 1 FROM MONTUYENSINH WHERE MaMon='A00') INSERT INTO MONTUYENSINH VALUES ('A00', N'Toán Lý Hóa');
IF NOT EXISTS (SELECT 1 FROM MONTUYENSINH WHERE MaMon='A01') INSERT INTO MONTUYENSINH VALUES ('A01', N'Toán Lý Anh');
IF NOT EXISTS (SELECT 1 FROM CHUCVU WHERE MaChucVu='CV01') INSERT INTO CHUCVU VALUES ('CV01', N'Lớp trưởng');
IF NOT EXISTS (SELECT 1 FROM CHUCVU WHERE MaChucVu='CV02') INSERT INTO CHUCVU VALUES ('CV02', N'Bí thư');
IF NOT EXISTS (SELECT 1 FROM TOCHUCDOANTHECTXH WHERE MaToChuc='TC01') INSERT INTO TOCHUCDOANTHECTXH VALUES ('TC01', N'Đoàn Thanh niên', '2023-09-01', NULL);
IF NOT EXISTS (SELECT 1 FROM XL_HocTap WHERE MaHocTap='HT01') INSERT INTO XL_HocTap VALUES ('HT01', N'Giỏi');
IF NOT EXISTS (SELECT 1 FROM XL_HanhKiem WHERE MaHanhKiem='HK01') INSERT INTO XL_HanhKiem VALUES ('HK01', N'Tốt');
IF NOT EXISTS (SELECT 1 FROM KHENTHUONG WHERE MaKT='KT01') INSERT INTO KHENTHUONG VALUES ('KT01', N'Học bổng');
IF NOT EXISTS (SELECT 1 FROM KYLUAT WHERE MaKL='KL01') INSERT INTO KYLUAT VALUES ('KL01', N'Không');

IF NOT EXISTS (SELECT 1 FROM SINHVIEN WHERE MaSV='110123160')
INSERT INTO SINHVIEN (MaSV, SoBaoDanh, HoTen, NgaySinh, GioiTinh, NoiSinh, CCCD, SDT, Email, DC_ThuongTru, DC_TamTru, NamTotNghiep, SoTheSV, Doanvien, NgayVaoDoan, Dangvien, NgayVaoDang, MaLop, MaTonGiao, MaQT, MaDT, MaTP, MaKhuVuc, KyHieuTruong, MaMon, Diem, DiemThuong, TongDiem)
VALUES ('110123160', 'SBD001', N'Phan Thanh Phúc', '2005-01-15', 0, N'Trà Vinh', '084205000001', '0912345678', 'thanhphuc@example.com', N'Trà Vinh', N'Phường 5, Trà Vinh', 2023, 'SV0001', 1, '2020-03-26', 0, NULL, 'DA23TTD', 'TG00', 'VN', 'DT01', 'TP02', 'KV2', 'TV17', 'A00', 23.5, 1.0, 24.5);

IF NOT EXISTS (SELECT 1 FROM SINHVIEN WHERE MaSV='110123191')
INSERT INTO SINHVIEN (MaSV, SoBaoDanh, HoTen, NgaySinh, GioiTinh, NoiSinh, CCCD, SDT, Email, DC_ThuongTru, DC_TamTru, NamTotNghiep, SoTheSV, Doanvien, NgayVaoDoan, Dangvien, NgayVaoDang, MaLop, MaTonGiao, MaQT, MaDT, MaTP, MaKhuVuc, KyHieuTruong, MaMon, Diem, DiemThuong, TongDiem)
VALUES ('110123191', 'SBD002', N'Phạm Thị Bảo Trâm', '2005-08-20', 1, N'Vĩnh Long', '084205000002', '0987654321', 'baotram@example.com', N'Vĩnh Long', N'Trà Vinh', 2023, 'SV0002', 1, '2020-03-26', 0, NULL, 'DA23TTD', 'TG01', 'VN', 'DT01', 'TP01', 'KV2NT', 'VLO01', 'A01', 24.0, 0.5, 24.5);

IF NOT EXISTS (SELECT 1 FROM THANNHAN WHERE MaTN='TN0000001') INSERT INTO THANNHAN (MaTN, HoTenTN, NgaySinh, GioiTinh, SDT, Email, DC_ThuongTru, MaSV, MaMQH) VALUES ('TN0000001', N'Phan Văn An', '1975-05-12', 0, '0901111222', 'cha@example.com', N'Trà Vinh', '110123160', 'CHA');
IF NOT EXISTS (SELECT 1 FROM THANNHAN WHERE MaTN='TN0000002') INSERT INTO THANNHAN (MaTN, HoTenTN, NgaySinh, GioiTinh, SDT, Email, DC_ThuongTru, MaSV, MaMQH) VALUES ('TN0000002', N'Nguyễn Thị Hoa', '1978-09-18', 1, '0903333444', 'me@example.com', N'Trà Vinh', '110123160', 'ME');
IF NOT EXISTS (SELECT 1 FROM CT_HOC_TAP WHERE MaSV='110123160' AND MaHocTap='HT01') INSERT INTO CT_HOC_TAP VALUES ('110123160','HT01');
IF NOT EXISTS (SELECT 1 FROM CT_HANH_KIEM WHERE MaSV='110123160' AND MaHanhKiem='HK01') INSERT INTO CT_HANH_KIEM VALUES ('110123160','HK01');
IF NOT EXISTS (SELECT 1 FROM CT_KHEN_THUONG WHERE MaSV='110123160' AND MaKT='KT01' AND Tg_KT='2024-06-01') INSERT INTO CT_KHEN_THUONG VALUES ('110123160','KT01','2024-06-01');
IF NOT EXISTS (SELECT 1 FROM CONGTAC WHERE MaSV='110123160' AND MaToChuc='TC01' AND MaChucVu='CV01' AND NgayNhanChucVu='2023-09-15') INSERT INTO CONGTAC VALUES ('110123160','TC01','CV01','2023-09-15',NULL);
