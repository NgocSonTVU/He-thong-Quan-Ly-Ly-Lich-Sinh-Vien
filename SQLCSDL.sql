use QuanLy_LLSV;
go

alter table LOP
alter column TenLop nvarchar(100);
go

use QuanLy_LLSV;
go

if not exists (select 1 from LOP where MaLop = 'DA23TTD')
insert into LOP (MaLop, TenLop, KhoaHoc, MaNganh, MaHe, MaGV)
values ('DA23TTD', N'Đại học CNTT Khóa 23 Lớp D', '2023-2027', 'TT', 'DA', 'GV001');

if not exists (select 1 from SINHVIEN where MaSV='110123160')
insert into SINHVIEN 
(MaSV, SoBaoDanh, HoTen, NgaySinh, GioiTinh, NoiSinh, CCCD, SDT, Email, DC_ThuongTru, DC_TamTru, NamTotNghiep, SoTheSV, Doanvien, NgayVaoDoan, Dangvien, NgayVaoDang, MaLop, MaTonGiao, MaQT, MaDT, MaTP, MaKhuVuc, KyHieuTruong, MaMon, Diem, DiemThuong, TongDiem)
values
('110123160', 'SBD001', N'Phan Thanh Phúc', '2005-01-15', 0, N'Trà Vinh', '084205000001', '0912345678', 'thanhphuc@example.com', N'Trà Vinh', N'Phường 5, Trà Vinh', 2023, 'SV0001', 1, '2020-03-26', 0, null, 'DA23TTD', 'TG00', 'VN', 'DT01', 'TP02', 'KV2', 'TV17', 'A00', 23.5, 1.0, 24.5);

use QuanLy_LLSV;
go

select * from LOP;
select * from SINHVIEN;

insert into SINHVIEN
(MaSV, SoBaoDanh, HoTen, NgaySinh, GioiTinh, NoiSinh, CCCD, SDT, Email,
DC_ThuongTru, DC_TamTru, NamTotNghiep, SoTheSV,
Doanvien, Dangvien, MaLop, MaTonGiao, MaQT, MaDT,
MaTP, MaKhuVuc, KyHieuTruong, MaMon, Diem, DiemThuong, TongDiem)
values

('110123160','SBD001',N'Phan Thanh Phúc','2005-01-15',0,N'Trà Vinh',
'084205000001','0912345678','thanhphuc@example.com',
N'Trà Vinh',N'Phường 5, Trà Vinh',2023,'SV0001',
1,0,'DA23TTD','TG00','VN','DT01',
'TP02','KV2','TV17','A00',23.5,1,24.5),

('110123161','SBD002',N'Nguyễn Văn An','2005-02-10',0,N'Trà Vinh',
'084205000002','0912345671','an@example.com',
N'Trà Vinh',N'Trà Vinh',2023,'SV0002',
1,0,'DA23TTD','TG00','VN','DT01',
'TP02','KV2','TV17','A00',22,1,23),

('110123162','SBD003',N'Trần Thị Mai','2005-03-12',1,N'Vĩnh Long',
'084205000003','0912345672','mai@example.com',
N'Vĩnh Long',N'Trà Vinh',2023,'SV0003',
1,0,'DA23TTD','TG01','VN','DT01',
'TP01','KV2','VL01','A01',24,0.5,24.5),

('110123163','SBD004',N'Lê Minh Khang','2005-04-15',0,N'Bến Tre',
'084205000004','0912345673','khang@example.com',
N'Bến Tre',N'Trà Vinh',2023,'SV0004',
1,0,'DA23TTD','TG00','VN','DT01',
'TP02','KV1','BT01','A00',21,1,22),

('110123164','SBD005',N'Phạm Ngọc Lan','2005-05-18',1,N'Trà Vinh',
'084205000005','0912345674','lan@example.com',
N'Trà Vinh',N'Trà Vinh',2023,'SV0005',
1,0,'DA23TTD','TG01','VN','DT01',
'TP01','KV2','TV17','A01',23,1,24),

('110123165','SBD006',N'Võ Quốc Huy','2005-06-20',0,N'Sóc Trăng',
'084205000006','0912345675','huy@example.com',
N'Sóc Trăng',N'Trà Vinh',2023,'SV0006',
1,0,'DA23TTD','TG00','VN','DT01',
'TP02','KV2NT','ST01','A00',22.5,1,23.5),

('110123166','SBD007',N'Đặng Thanh Tùng','2005-07-22',0,N'Trà Vinh',
'084205000007','0912345676','tung@example.com',
N'Trà Vinh',N'Trà Vinh',2023,'SV0007',
1,0,'DA23TTD','TG00','VN','DT01',
'TP02','KV2','TV17','A00',20,1,21),

('110123167','SBD008',N'Hồ Thị Thảo','2005-08-15',1,N'Bạc Liêu',
'084205000008','0912345677','thao@example.com',
N'Bạc Liêu',N'Trà Vinh',2023,'SV0008',
1,0,'DA23TTD','TG01','VN','DT01',
'TP01','KV2','BL01','A01',24,1,25),

('110123168','SBD009',N'Nguyễn Minh Nhật','2005-09-09',0,N'Trà Vinh',
'084205000009','0912345679','nhat@example.com',
N'Trà Vinh',N'Trà Vinh',2023,'SV0009',
1,0,'DA23TTD','TG00','VN','DT01',
'TP02','KV2','TV17','A00',22,0.5,22.5),

('110123169','SBD010',N'Bùi Thị Ngọc','2005-10-11',1,N'Vĩnh Long',
'084205000010','0912345680','ngoc@example.com',
N'Vĩnh Long',N'Trà Vinh',2023,'SV0010',
1,0,'DA23TTD','TG01','VN','DT01',
'TP01','KV2','VL01','A01',23,1,24);

select MaSV, HoTen, MaLop
from SINHVIEN
where MaLop = 'DA23TTD';

use QuanLy_LLSV;
go

select *
from TRUONGTHPT;

select *
from KYHIEUTRUONG;

sp_help SINHVIEN

select distinct KyHieuTruong
from SINHVIEN

select * from KYHIEUTRUONG;

use QuanLy_LLSV;
go

insert into SINHVIEN
(MaSV, SoBaoDanh, HoTen, NgaySinh, GioiTinh, NoiSinh, CCCD, SDT, Email,
 DC_ThuongTru, DC_TamTru, NamTotNghiep, SoTheSV,
 Doanvien, Dangvien, MaLop, MaTonGiao, MaQT, MaDT,
 MaTP, MaKhuVuc, KyHieuTruong, MaMon, Diem, DiemThuong, TongDiem)
values
('110123160','SBD001',N'Phan Thanh Phúc','2005-01-15',0,N'Trà Vinh','084205000001','0912345601','sv160@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SV0160',1,0,'DA23TTD','TG00','VN','DT01','TP02','KV2','TV17','A00',23.5,1,24.5),
('110123161','SBD002',N'Nguyễn Văn An','2005-02-10',0,N'Trà Vinh','084205000002','0912345602','sv161@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SV0161',1,0,'DA23TTD','TG00','VN','DT01','TP02','KV2','TV01','A00',22,1,23),
('110123162','SBD003',N'Trần Thị Mai','2005-03-12',1,N'Vĩnh Long','084205000003','0912345603','sv162@example.com',N'Vĩnh Long',N'Trà Vinh',2023,'SV0162',1,0,'DA23TTD','TG01','VN','DT01','TP01','KV2','VLO01','A01',24,0.5,24.5),
('110123163','SBD004',N'Lê Minh Khang','2005-04-15',0,N'Bến Tre','084205000004','0912345604','sv163@example.com',N'Bến Tre',N'Trà Vinh',2023,'SV0163',1,0,'DA23TTD','TG00','VN','DT01','TP02','KV1','BTR01','A00',21,1,22),
('110123164','SBD005',N'Phạm Ngọc Lan','2005-05-18',1,N'Trà Vinh','084205000005','0912345605','sv164@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SV0164',1,0,'DA23TTD','TG01','VN','DT01','TP01','KV2','TV02','A01',23,1,24),
('110123165','SBD006',N'Võ Quốc Huy','2005-06-20',0,N'Trà Vinh','084205000006','0912345606','sv165@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SV0165',1,0,'DA23TTD','TG00','VN','DT01','TP02','KV2NT','TV03','A00',22.5,1,23.5),
('110123166','SBD007',N'Đặng Thanh Tùng','2005-07-22',0,N'Trà Vinh','084205000007','0912345607','sv166@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SV0166',1,0,'DA23TTD','TG00','VN','DT01','TP02','KV2','TV04','A00',20,1,21),
('110123167','SBD008',N'Hồ Thị Thảo','2005-08-15',1,N'Trà Vinh','084205000008','0912345608','sv167@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SV0167',1,0,'DA23TTD','TG01','VN','DT01','TP01','KV2','TV05','A01',24,1,25),
('110123168','SBD009',N'Nguyễn Minh Nhật','2005-09-09',0,N'Trà Vinh','084205000009','0912345609','sv168@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SV0168',1,0,'DA23TTD','TG00','VN','DT01','TP02','KV2','TV06','A00',22,0.5,22.5),
('110123169','SBD010',N'Bùi Thị Ngọc','2005-10-11',1,N'Vĩnh Long','084205000010','0912345610','sv169@example.com',N'Vĩnh Long',N'Trà Vinh',2023,'SV0169',1,0,'DA23TTD','TG01','VN','DT01','TP01','KV2','VLO02','A01',23,1,24),
('110123170','SBD011',N'Châu Hoàng Nam','2005-01-20',0,N'Trà Vinh','084205000011','0912345611','sv170@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SV0170',1,0,'DA23TTD','TG00','VN','DT01','TP02','KV1','TV07','A00',21.5,1,22.5),
('110123171','SBD012',N'Dương Mỹ Duyên','2005-02-25',1,N'Trà Vinh','084205000012','0912345612','sv171@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SV0171',1,0,'DA23TTD','TG01','VN','DT01','TP01','KV2','TV08','A01',24.5,0.5,25),
('110123172','SBD013',N'Đỗ Thành Đạt','2005-03-03',0,N'Cần Thơ','084205000013','0912345613','sv172@example.com',N'Cần Thơ',N'Trà Vinh',2023,'SV0172',1,0,'DA23TTD','TG00','VN','DT01','TP02','KV2','CTH01','A00',20.5,1,21.5),
('110123173','SBD014',N'Hoàng Thị Yến','2005-04-04',1,N'Trà Vinh','084205000014','0912345614','sv173@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SV0173',1,0,'DA23TTD','TG00','VN','DT01','TP01','KV2','TV09','A01',23.5,1,24.5),
('110123174','SBD015',N'Lâm Gia Bảo','2005-05-05',0,N'Bến Tre','084205000015','0912345615','sv174@example.com',N'Bến Tre',N'Trà Vinh',2023,'SV0174',1,0,'DA23TTD','TG00','VN','DT01','TP02','KV2NT','BTR02','A00',22.5,0.5,23),
('110123175','SBD016',N'Lý Minh Trí','2005-06-06',0,N'Trà Vinh','084205000016','0912345616','sv175@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SV0175',1,0,'DA23TTD','TG01','VN','DT01','TP02','KV2','TV10','A00',21,1,22),
('110123176','SBD017',N'Mai Thị Hồng','2005-07-07',1,N'Trà Vinh','084205000017','0912345617','sv176@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SV0176',1,0,'DA23TTD','TG01','VN','DT01','TP01','KV2','TV11','A01',24,1,25),
('110123177','SBD018',N'Ngô Quốc Bảo','2005-08-08',0,N'Vĩnh Long','084205000018','0912345618','sv177@example.com',N'Vĩnh Long',N'Trà Vinh',2023,'SV0177',1,0,'DA23TTD','TG00','VN','DT01','TP02','KV2','VLO03','A00',22,1,23),
('110123178','SBD019',N'Nguyễn Thị Kim Chi','2005-09-09',1,N'Trà Vinh','084205000019','0912345619','sv178@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SV0178',1,0,'DA23TTD','TG00','VN','DT01','TP01','KV1','TV12','A01',23,1,24),
('110123179','SBD020',N'Phan Văn Lộc','2005-10-10',0,N'Trà Vinh','084205000020','0912345620','sv179@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SV0179',1,0,'DA23TTD','TG00','VN','DT01','TP02','KV2','TV13','A00',21.5,1,22.5),
('110123180','SBD021',N'Phạm Thanh Sang','2005-01-11',0,N'Cần Thơ','084205000021','0912345621','sv180@example.com',N'Cần Thơ',N'Trà Vinh',2023,'SV0180',1,0,'DA23TTD','TG01','VN','DT01','TP02','KV2','CTH02','A00',22.5,0.5,23),
('110123181','SBD022',N'Tạ Minh Thư','2005-02-12',1,N'Trà Vinh','084205000022','0912345622','sv181@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SV0181',1,0,'DA23TTD','TG01','VN','DT01','TP01','KV2','TV14','A01',24,0.5,24.5),
('110123182','SBD023',N'Trịnh Hoàng Phúc','2005-03-13',0,N'Trà Vinh','084205000023','0912345623','sv182@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SV0182',1,0,'DA23TTD','TG00','VN','DT01','TP02','KV2NT','TV15','A00',20.5,1,21.5),
('110123183','SBD024',N'Trương Thị Ánh','2005-04-14',1,N'Bến Tre','084205000024','0912345624','sv183@example.com',N'Bến Tre',N'Trà Vinh',2023,'SV0183',1,0,'DA23TTD','TG00','VN','DT01','TP01','KV1','BTR01','A01',23.5,1,24.5),
('110123184','SBD025',N'Vũ Đức Anh','2005-05-15',0,N'Trà Vinh','084205000025','0912345625','sv184@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SV0184',1,0,'DA23TTD','TG00','VN','DT01','TP02','KV2','TV16','A00',22,1,23),
('110123185','SBD026',N'Đinh Thị Bích','2005-06-16',1,N'Vĩnh Long','084205000026','0912345626','sv185@example.com',N'Vĩnh Long',N'Trà Vinh',2023,'SV0185',1,0,'DA23TTD','TG01','VN','DT01','TP01','KV2','VLO01','A01',24.5,0.5,25),
('110123186','SBD027',N'Kiên Quốc Cường','2005-07-17',0,N'Trà Vinh','084205000027','0912345627','sv186@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SV0186',1,0,'DA23TTD','TG00','VN','DT01','TP02','KV2','TV17','A00',21,1,22),
('110123187','SBD028',N'Lê Thị Mỹ Linh','2005-08-18',1,N'Trà Vinh','084205000028','0912345628','sv187@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SV0187',1,0,'DA23TTD','TG01','VN','DT01','TP01','KV2','TV01','A01',23,1,24),
('110123188','SBD029',N'Nguyễn Hoàng Long','2005-09-19',0,N'Trà Vinh','084205000029','0912345629','sv188@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SV0188',1,0,'DA23TTD','TG00','VN','DT01','TP02','KV1','TV02','A00',22.5,1,23.5),
('110123189','SBD030',N'Phạm Thị Thu Hà','2005-10-20',1,N'Trà Vinh','084205000030','0912345630','sv189@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SV0189',1,0,'DA23TTD','TG01','VN','DT01','TP01','KV2','TV03','A01',24,0.5,24.5),
('110123190','SBD031',N'Trần Quốc Toàn','2005-11-21',0,N'Trà Vinh','084205000031','0912345631','sv190@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SV0190',1,0,'DA23TTD','TG00','VN','DT01','TP02','KV2','TV04','A00',21.5,1,22.5),
('110123191','SBD032',N'Phạm Thị Bảo Trâm','2005-08-20',1,N'Vĩnh Long','084205000032','0912345632','sv191@example.com',N'Vĩnh Long',N'Trà Vinh',2023,'SV0191',1,0,'DA23TTD','TG01','VN','DT01','TP01','KV2NT','VLO02','A01',24,0.5,24.5),
('110123192','SBD033',N'Nguyễn Tấn Đạt','2005-12-01',0,N'Trà Vinh','084205000033','0912345633','sv192@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SV0192',1,0,'DA23TTD','TG00','VN','DT01','TP02','KV2','TV05','A00',22,1,23),
('110123193','SBD034',N'Lê Thị Như Ý','2005-12-02',1,N'Trà Vinh','084205000034','0912345634','sv193@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SV0193',1,0,'DA23TTD','TG01','VN','DT01','TP01','KV2','TV06','A01',23.5,1,24.5),
('110123194','SBD035',N'Huỳnh Gia Huy','2005-12-03',0,N'Bến Tre','084205000035','0912345635','sv194@example.com',N'Bến Tre',N'Trà Vinh',2023,'SV0194',1,0,'DA23TTD','TG00','VN','DT01','TP02','KV1','BTR02','A00',21,1,22),
('110123195','SBD036',N'Trần Minh Quân','2005-12-04',0,N'Trà Vinh','084205000036','0912345636','sv195@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SV0195',1,0,'DA23TTD','TG00','VN','DT01','TP02','KV2','TV07','A00',22.5,0.5,23),
('110123196','SBD037',N'Nguyễn Thị Thanh Tuyền','2005-12-05',1,N'Trà Vinh','084205000037','0912345637','sv196@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SV0196',1,0,'DA23TTD','TG01','VN','DT01','TP01','KV2','TV08','A01',24,1,25),
('110123197','SBD038',N'Võ Minh Khoa','2005-12-06',0,N'Trà Vinh','084205000038','0912345638','sv197@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SV0197',1,0,'DA23TTD','TG00','VN','DT01','TP02','KV2','TV09','A00',22,1,23);

select MaSV, HoTen
from SINHVIEN
where MaSV between '110123160' and '110123197'
order by MaSV

select *
from SINHVIEN
where MaSV = '110123160'

select MaSV, HoTen
from SINHVIEN
order by MaSV

delete from SINHVIEN
where MaSV = '110123169'

select * from SINHVIEN

use QuanLy_LLSV;
go

if not exists (select 1 from LOP where MaLop = 'DA23TTA')
insert into LOP (MaLop, TenLop, KhoaHoc, MaNganh, MaHe, MaGV)
values ('DA23TTA', N'Đại học CNTT Khóa 23 Lớp A', '2023-2027', 'TT', 'DA', 'GV001');

use QuanLy_LLSV;
go

insert into SINHVIEN
(MaSV, SoBaoDanh, HoTen, NgaySinh, GioiTinh, NoiSinh, CCCD, SDT, Email,
 DC_ThuongTru, DC_TamTru, NamTotNghiep, SoTheSV,
 Doanvien, Dangvien, MaLop, MaTonGiao, MaQT, MaDT,
 MaTP, MaKhuVuc, KyHieuTruong, MaMon, Diem, DiemThuong, TongDiem)
values
('110123201','SBDA01',N'Nguyễn Văn An','2005-01-01',0,N'Trà Vinh','084205100001','0912350001','a01@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVA001',1,0,'DA23TTA','TG00','VN','DT01','TP02','KV2','TV01','A00',22,1,23),
('110123202','SBDA02',N'Trần Thị Bích','2005-01-02',1,N'Trà Vinh','084205100002','0912350002','a02@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVA002',1,0,'DA23TTA','TG00','VN','DT01','TP02','KV2','TV02','A00',22,1,23),
('110123203','SBDA03',N'Lê Minh Châu','2005-01-03',1,N'Trà Vinh','084205100003','0912350003','a03@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVA003',1,0,'DA23TTA','TG00','VN','DT01','TP02','KV2','TV03','A00',22,1,23),
('110123204','SBDA04',N'Phạm Quốc Dũng','2005-01-04',0,N'Trà Vinh','084205100004','0912350004','a04@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVA004',1,0,'DA23TTA','TG00','VN','DT01','TP02','KV2','TV04','A00',22,1,23),
('110123205','SBDA05',N'Huỳnh Thanh Tùng','2005-01-05',0,N'Trà Vinh','084205100005','0912350005','a05@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVA005',1,0,'DA23TTA','TG00','VN','DT01','TP02','KV2','TV05','A00',22,1,23),
('110123206','SBDA06',N'Võ Thị Hoàng Oanh','2005-01-06',1,N'Trà Vinh','084205100006','0912350006','a06@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVA006',1,0,'DA23TTA','TG00','VN','DT01','TP02','KV2','TV06','A00',22,1,23),
('110123207','SBDA07',N'Thạch Thị Kim Ngân','2005-01-07',1,N'Trà Vinh','084205100007','0912350007','a07@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVA007',1,0,'DA23TTA','TG00','VN','DT01','TP02','KV2','TV07','A00',22,1,23),
('110123208','SBDA08',N'Ngô Anh Khoa','2005-01-08',0,N'Trà Vinh','084205100008','0912350008','a08@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVA008',1,0,'DA23TTA','TG00','VN','DT01','TP02','KV2','TV08','A00',22,1,23),
('110123209','SBDA09',N'Đặng Gia Huy','2005-01-09',0,N'Trà Vinh','084205100009','0912350009','a09@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVA009',1,0,'DA23TTA','TG00','VN','DT01','TP02','KV2','TV09','A00',22,1,23),
('110123210','SBDA10',N'Bùi Thị Mỹ Linh','2005-01-10',1,N'Trà Vinh','084205100010','0912350010','a10@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVA010',1,0,'DA23TTA','TG00','VN','DT01','TP02','KV2','TV10','A00',22,1,23);
insert into SINHVIEN
(MaSV, SoBaoDanh, HoTen, NgaySinh, GioiTinh, NoiSinh, CCCD, SDT, Email,
DC_ThuongTru, DC_TamTru, NamTotNghiep, SoTheSV,
Doanvien, Dangvien, MaLop, MaTonGiao, MaQT, MaDT,
MaTP, MaKhuVuc, KyHieuTruong, MaMon, Diem, DiemThuong, TongDiem)
values
('110123211','SBDA11',N'Nguyễn Hoàng Nam','2005-01-11',0,N'Trà Vinh','084205100011','0912350011','a11@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVA011',1,0,'DA23TTA','TG00','VN','DT01','TP02','KV2','TV11','A00',22,1,23),

('110123212','SBDA12',N'Trần Minh Tâm','2005-01-12',0,N'Trà Vinh','084205100012','0912350012','a12@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVA012',1,0,'DA23TTA','TG00','VN','DT01','TP02','KV2','TV12','A00',22,1,23),

('110123213','SBDA13',N'Lê Quốc Huy','2005-01-13',0,N'Trà Vinh','084205100013','0912350013','a13@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVA013',1,0,'DA23TTA','TG00','VN','DT01','TP02','KV2','TV13','A00',22,1,23),

('110123214','SBDA14',N'Phạm Thanh Sơn','2005-01-14',0,N'Trà Vinh','084205100014','0912350014','a14@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVA014',1,0,'DA23TTA','TG00','VN','DT01','TP02','KV2','TV14','A00',22,1,23),

('110123215','SBDA15',N'Võ Đức Minh','2005-01-15',0,N'Trà Vinh','084205100015','0912350015','a15@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVA015',1,0,'DA23TTA','TG00','VN','DT01','TP02','KV2','TV15','A00',22,1,23),

('110123216','SBDA16',N'Nguyễn Ngọc Mai','2005-01-16',1,N'Trà Vinh','084205100016','0912350016','a16@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVA016',1,0,'DA23TTA','TG00','VN','DT01','TP02','KV2','TV16','A00',22,1,23),

('110123217','SBDA17',N'Trần Thị Ngọc','2005-01-17',1,N'Trà Vinh','084205100017','0912350017','a17@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVA017',1,0,'DA23TTA','TG00','VN','DT01','TP02','KV2','TV17','A00',22,1,23),

('110123218','SBDA18',N'Lê Thị Hồng','2005-01-18',1,N'Trà Vinh','084205100018','0912350018','a18@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVA018',1,0,'DA23TTA','TG00','VN','DT01','TP02','KV2','TV01','A00',22,1,23),

('110123219','SBDA19',N'Phạm Thị Lan','2005-01-19',1,N'Trà Vinh','084205100019','0912350019','a19@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVA019',1,0,'DA23TTA','TG00','VN','DT01','TP02','KV2','TV02','A00',22,1,23),

('110123220','SBDA20',N'Võ Mỹ Linh','2005-01-20',1,N'Trà Vinh','084205100020','0912350020','a20@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVA020',1,0,'DA23TTA','TG00','VN','DT01','TP02','KV2','TV03','A00',22,1,23),

('110123221','SBDA21',N'Nguyễn Thanh Trúc','2005-01-21',1,N'Trà Vinh','084205100021','0912350021','a21@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVA021',1,0,'DA23TTA','TG00','VN','DT01','TP02','KV2','TV04','A00',22,1,23),

('110123222','SBDA22',N'Trần Kim Anh','2005-01-22',1,N'Trà Vinh','084205100022','0912350022','a22@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVA022',1,0,'DA23TTA','TG00','VN','DT01','TP02','KV2','TV05','A00',22,1,23),

('110123223','SBDA23',N'Lê Mỹ Duyên','2005-01-23',1,N'Trà Vinh','084205100023','0912350023','a23@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVA023',1,0,'DA23TTA','TG00','VN','DT01','TP02','KV2','TV06','A00',22,1,23),

('110123224','SBDA24',N'Phạm Ngọc Hân','2005-01-24',1,N'Trà Vinh','084205100024','0912350024','a24@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVA024',1,0,'DA23TTA','TG00','VN','DT01','TP02','KV2','TV07','A00',22,1,23),

('110123225','SBDA25',N'Võ Bảo Ngân','2005-01-25',1,N'Trà Vinh','084205100025','0912350025','a25@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVA025',1,0,'DA23TTA','TG00','VN','DT01','TP02','KV2','TV08','A00',22,1,23),

('110123226','SBDA26',N'Nguyễn Minh Châu','2005-01-26',1,N'Trà Vinh','084205100026','0912350026','a26@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVA026',1,0,'DA23TTA','TG00','VN','DT01','TP02','KV2','TV09','A00',22,1,23),

('110123227','SBDA27',N'Trần Ngọc Diễm','2005-01-27',1,N'Trà Vinh','084205100027','0912350027','a27@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVA027',1,0,'DA23TTA','TG00','VN','DT01','TP02','KV2','TV10','A00',22,1,23),

('110123228','SBDA28',N'Lê Thanh Hằng','2005-01-28',1,N'Trà Vinh','084205100028','0912350028','a28@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVA028',1,0,'DA23TTA','TG00','VN','DT01','TP02','KV2','TV11','A00',22,1,23),

('110123229','SBDA29',N'Phạm Khánh Vy','2005-01-29',1,N'Trà Vinh','084205100029','0912350029','a29@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVA029',1,0,'DA23TTA','TG00','VN','DT01','TP02','KV2','TV12','A00',22,1,23),

('110123230','SBDA30',N'Võ Gia Hân','2005-01-30',1,N'Trà Vinh','084205100030','0912350030','a30@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVA030',1,0,'DA23TTA','TG00','VN','DT01','TP02','KV2','TV13','A00',22,1,23),

('110123231','SBDA31',N'Nguyễn Thu Trang','2005-01-31',1,N'Trà Vinh','084205100031','0912350031','a31@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVA031',1,0,'DA23TTA','TG00','VN','DT01','TP02','KV2','TV14','A00',22,1,23),

('110123232','SBDA32',N'Trần Ngọc Nhi','2005-02-01',1,N'Trà Vinh','084205100032','0912350032','a32@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVA032',1,0,'DA23TTA','TG00','VN','DT01','TP02','KV2','TV15','A00',22,1,23),

('110123233','SBDA33',N'Lê Mỹ Tiên','2005-02-02',1,N'Trà Vinh','084205100033','0912350033','a33@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVA033',1,0,'DA23TTA','TG00','VN','DT01','TP02','KV2','TV16','A00',22,1,23);



select count(*) as SoLuong
from SINHVIEN
where MaLop='DA23TTA';

insert into LOP(MaLop,TenLop,KhoaHoc,MaNganh,MaHe,MaGV)
values
('DA23TTB',N'Đại học CNTT Khóa 23 Lớp B','2023-2027','TT','DA','GV001');

insert into LOP(MaLop,TenLop,KhoaHoc,MaNganh,MaHe,MaGV)
values
('DA23TTC',N'Đại học CNTT Khóa 23 Lớp C','2023-2027','TT','DA','GV001');



delete from SINHVIEN
where MaLop in ('DA23TTB', 'DA23TTC');

select MaLop,
       min(MaSV) as MinMSSV,
       max(MaSV) as MaxMSSV,
       count(*) as SoLuong
from SINHVIEN
group by MaLop
order by MaLop;

insert into SINHVIEN
(MaSV, SoBaoDanh, HoTen, NgaySinh, GioiTinh, NoiSinh, CCCD, SDT, Email,
DC_ThuongTru, DC_TamTru, NamTotNghiep, SoTheSV,
Doanvien, Dangvien, MaLop, MaTonGiao, MaQT, MaDT,
MaTP, MaKhuVuc, KyHieuTruong, MaMon, Diem, DiemThuong, TongDiem)
values
('110123301','SBDB01',N'Nguyễn Thành Công','2005-01-01',0,N'Trà Vinh','084205200001','0912360001','b01@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVB001',1,0,'DA23TTB','TG00','VN','DT01','TP02','KV2','TV01','A00',22,1,23),
('110123302','SBDB02',N'Trần Minh Quân','2005-01-02',0,N'Trà Vinh','084205200002','0912360002','b02@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVB002',1,0,'DA23TTB','TG00','VN','DT01','TP02','KV2','TV02','A00',22,1,23),
('110123303','SBDB03',N'Lê Quốc Bảo','2005-01-03',0,N'Trà Vinh','084205200003','0912360003','b03@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVB003',1,0,'DA23TTB','TG00','VN','DT01','TP02','KV2','TV03','A00',22,1,23),
('110123304','SBDB04',N'Phạm Hoàng Long','2005-01-04',0,N'Trà Vinh','084205200004','0912360004','b04@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVB004',1,0,'DA23TTB','TG00','VN','DT01','TP02','KV2','TV04','A00',22,1,23),
('110123305','SBDB05',N'Võ Thanh Tùng','2005-01-05',0,N'Trà Vinh','084205200005','0912360005','b05@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVB005',1,0,'DA23TTB','TG00','VN','DT01','TP02','KV2','TV05','A00',22,1,23),
('110123306','SBDB06',N'Nguyễn Đức Huy','2005-01-06',0,N'Trà Vinh','084205200006','0912360006','b06@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVB006',1,0,'DA23TTB','TG00','VN','DT01','TP02','KV2','TV06','A00',22,1,23),
('110123307','SBDB07',N'Trần Nhật Nam','2005-01-07',0,N'Trà Vinh','084205200007','0912360007','b07@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVB007',1,0,'DA23TTB','TG00','VN','DT01','TP02','KV2','TV07','A00',22,1,23),
('110123308','SBDB08',N'Lê Minh Trí','2005-01-08',0,N'Trà Vinh','084205200008','0912360008','b08@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVB008',1,0,'DA23TTB','TG00','VN','DT01','TP02','KV2','TV08','A00',22,1,23),
('110123309','SBDB09',N'Phạm Gia Bảo','2005-01-09',0,N'Trà Vinh','084205200009','0912360009','b09@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVB009',1,0,'DA23TTB','TG00','VN','DT01','TP02','KV2','TV09','A00',22,1,23),
('110123310','SBDB10',N'Võ Hoàng Anh','2005-01-10',0,N'Trà Vinh','084205200010','0912360010','b10@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVB010',1,0,'DA23TTB','TG00','VN','DT01','TP02','KV2','TV10','A00',22,1,23),
('110123311','SBDB11',N'Nguyễn Hải Đăng','2005-01-11',0,N'Trà Vinh','084205200011','0912360011','b11@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVB011',1,0,'DA23TTB','TG00','VN','DT01','TP02','KV2','TV11','A00',22,1,23),
('110123312','SBDB12',N'Trần Quốc Khánh','2005-01-12',0,N'Trà Vinh','084205200012','0912360012','b12@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVB012',1,0,'DA23TTB','TG00','VN','DT01','TP02','KV2','TV12','A00',22,1,23),
('110123313','SBDB13',N'Lê Thanh Bình','2005-01-13',0,N'Trà Vinh','084205200013','0912360013','b13@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVB013',1,0,'DA23TTB','TG00','VN','DT01','TP02','KV2','TV13','A00',22,1,23),
('110123314','SBDB14',N'Phạm Minh Khang','2005-01-14',0,N'Trà Vinh','084205200014','0912360014','b14@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVB014',1,0,'DA23TTB','TG00','VN','DT01','TP02','KV2','TV14','A00',22,1,23),
('110123315','SBDB15',N'Võ Nhật Hào','2005-01-15',0,N'Trà Vinh','084205200015','0912360015','b15@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVB015',1,0,'DA23TTB','TG00','VN','DT01','TP02','KV2','TV15','A00',22,1,23),
('110123316','SBDB16',N'Nguyễn Trọng Nhân','2005-01-16',0,N'Trà Vinh','084205200016','0912360016','b16@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVB016',1,0,'DA23TTB','TG00','VN','DT01','TP02','KV2','TV16','A00',22,1,23),
('110123317','SBDB17',N'Trần Hoàng Phúc','2005-01-17',0,N'Trà Vinh','084205200017','0912360017','b17@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVB017',1,0,'DA23TTB','TG00','VN','DT01','TP02','KV2','TV17','A00',22,1,23),
('110123318','SBDB18',N'Lê Anh Tuấn','2005-01-18',0,N'Trà Vinh','084205200018','0912360018','b18@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVB018',1,0,'DA23TTB','TG00','VN','DT01','TP02','KV2','BTR01','A00',22,1,23),
('110123319','SBDB19',N'Phạm Văn Đạt','2005-01-19',0,N'Trà Vinh','084205200019','0912360019','b19@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVB019',1,0,'DA23TTB','TG00','VN','DT01','TP02','KV2','BTR02','A00',22,1,23),
('110123320','SBDB20',N'Võ Khánh Duy','2005-01-20',0,N'Trà Vinh','084205200020','0912360020','b20@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVB020',1,0,'DA23TTB','TG00','VN','DT01','TP02','KV2','CTH01','A00',22,1,23),
('110123321','SBDB21',N'Nguyễn Ngọc Trâm','2005-01-21',1,N'Trà Vinh','084205200021','0912360021','b21@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVB021',1,0,'DA23TTB','TG00','VN','DT01','TP02','KV2','CTH02','A00',22,1,23),
('110123322','SBDB22',N'Trần Mỹ Tiên','2005-01-22',1,N'Trà Vinh','084205200022','0912360022','b22@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVB022',1,0,'DA23TTB','TG00','VN','DT01','TP02','KV2','VLO01','A00',22,1,23),
('110123323','SBDB23',N'Lê Thanh Thảo','2005-01-23',1,N'Trà Vinh','084205200023','0912360023','b23@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVB023',1,0,'DA23TTB','TG00','VN','DT01','TP02','KV2','VLO02','A00',22,1,23),
('110123324','SBDB24',N'Phạm Kim Ngân','2005-01-24',1,N'Trà Vinh','084205200024','0912360024','b24@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVB024',1,0,'DA23TTB','TG00','VN','DT01','TP02','KV2','VLO03','A00',22,1,23),
('110123325','SBDB25',N'Võ Ngọc Hân','2005-01-25',1,N'Trà Vinh','084205200025','0912360025','b25@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVB025',1,0,'DA23TTB','TG00','VN','DT01','TP02','KV2','TV01','A00',22,1,23),
('110123326','SBDB26',N'Nguyễn Bảo Vy','2005-01-26',1,N'Trà Vinh','084205200026','0912360026','b26@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVB026',1,0,'DA23TTB','TG00','VN','DT01','TP02','KV2','TV02','A00',22,1,23),
('110123327','SBDB27',N'Trần Minh Châu','2005-01-27',1,N'Trà Vinh','084205200027','0912360027','b27@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVB027',1,0,'DA23TTB','TG00','VN','DT01','TP02','KV2','TV03','A00',22,1,23),
('110123328','SBDB28',N'Lê Khánh Linh','2005-01-28',1,N'Trà Vinh','084205200028','0912360028','b28@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVB028',1,0,'DA23TTB','TG00','VN','DT01','TP02','KV2','TV04','A00',22,1,23),
('110123329','SBDB29',N'Phạm Thu Trang','2005-02-01',1,N'Trà Vinh','084205200029','0912360029','b29@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVB029',1,0,'DA23TTB','TG00','VN','DT01','TP02','KV2','TV05','A00',22,1,23),
('110123330','SBDB30',N'Võ Mỹ Duyên','2005-02-02',1,N'Trà Vinh','084205200030','0912360030','b30@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVB030',1,0,'DA23TTB','TG00','VN','DT01','TP02','KV2','TV06','A00',22,1,23),
('110123331','SBDB31',N'Nguyễn Ngọc Mai','2005-02-03',1,N'Trà Vinh','084205200031','0912360031','b31@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVB031',1,0,'DA23TTB','TG00','VN','DT01','TP02','KV2','TV07','A00',22,1,23),
('110123332','SBDB32',N'Trần Thanh Nhã','2005-02-04',1,N'Trà Vinh','084205200032','0912360032','b32@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVB032',1,0,'DA23TTB','TG00','VN','DT01','TP02','KV2','TV08','A00',22,1,23);

use QuanLy_LLSV;
go

-- xóa dữ liệu lớp C cũ nếu có
delete from SINHVIEN
where MaLop = 'DA23TTC';
go

-- tạo lớp C nếu chưa có
if not exists (select 1 from LOP where MaLop = 'DA23TTC')
insert into LOP (MaLop, TenLop, KhoaHoc, MaNganh, MaHe, MaGV)
values ('DA23TTC', N'Đại học CNTT Khóa 23 Lớp C', '2023-2027', 'TT', 'DA', 'GV001');
go

-- thêm 40 sinh viên lớp C
insert into SINHVIEN
(MaSV, SoBaoDanh, HoTen, NgaySinh, GioiTinh, NoiSinh, CCCD, SDT, Email,
DC_ThuongTru, DC_TamTru, NamTotNghiep, SoTheSV,
Doanvien, Dangvien, MaLop, MaTonGiao, MaQT, MaDT,
MaTP, MaKhuVuc, KyHieuTruong, MaMon, Diem, DiemThuong, TongDiem)
values
('110123401','SBDC01',N'Nguyễn Minh Quân','2005-03-01',0,N'Trà Vinh','084205300001','0912370001','c01@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVC001',1,0,'DA23TTC','TG00','VN','DT01','TP02','KV2','TV01','A00',23,1,24),
('110123402','SBDC02',N'Trần Quốc Việt','2005-03-02',0,N'Trà Vinh','084205300002','0912370002','c02@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVC002',1,0,'DA23TTC','TG00','VN','DT01','TP02','KV2','TV02','A00',23,1,24),
('110123403','SBDC03',N'Lê Thanh Tâm','2005-03-03',0,N'Trà Vinh','084205300003','0912370003','c03@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVC003',1,0,'DA23TTC','TG00','VN','DT01','TP02','KV2','TV03','A00',23,1,24),
('110123404','SBDC04',N'Phạm Hoàng Sơn','2005-03-04',0,N'Trà Vinh','084205300004','0912370004','c04@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVC004',1,0,'DA23TTC','TG00','VN','DT01','TP02','KV2','TV04','A00',23,1,24),
('110123405','SBDC05',N'Võ Đức Thịnh','2005-03-05',0,N'Trà Vinh','084205300005','0912370005','c05@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVC005',1,0,'DA23TTC','TG00','VN','DT01','TP02','KV2','TV05','A00',23,1,24),
('110123406','SBDC06',N'Nguyễn Anh Duy','2005-03-06',0,N'Trà Vinh','084205300006','0912370006','c06@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVC006',1,0,'DA23TTC','TG00','VN','DT01','TP02','KV2','TV06','A00',23,1,24),
('110123407','SBDC07',N'Trần Minh Hiếu','2005-03-07',0,N'Trà Vinh','084205300007','0912370007','c07@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVC007',1,0,'DA23TTC','TG00','VN','DT01','TP02','KV2','TV07','A00',23,1,24),
('110123408','SBDC08',N'Lê Gia Huy','2005-03-08',0,N'Trà Vinh','084205300008','0912370008','c08@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVC008',1,0,'DA23TTC','TG00','VN','DT01','TP02','KV2','TV08','A00',23,1,24),
('110123409','SBDC09',N'Phạm Nhật Nam','2005-03-09',0,N'Trà Vinh','084205300009','0912370009','c09@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVC009',1,0,'DA23TTC','TG00','VN','DT01','TP02','KV2','TV09','A00',23,1,24),
('110123410','SBDC10',N'Võ Quốc Bảo','2005-03-10',0,N'Trà Vinh','084205300010','0912370010','c10@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVC010',1,0,'DA23TTC','TG00','VN','DT01','TP02','KV2','TV10','A00',23,1,24),

('110123411','SBDC11',N'Nguyễn Hoàng Khang','2005-03-11',0,N'Trà Vinh','084205300011','0912370011','c11@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVC011',1,0,'DA23TTC','TG00','VN','DT01','TP02','KV2','TV11','A00',23,1,24),
('110123412','SBDC12',N'Trần Thành Đạt','2005-03-12',0,N'Trà Vinh','084205300012','0912370012','c12@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVC012',1,0,'DA23TTC','TG00','VN','DT01','TP02','KV2','TV12','A00',23,1,24),
('110123413','SBDC13',N'Lê Minh Khôi','2005-03-13',0,N'Trà Vinh','084205300013','0912370013','c13@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVC013',1,0,'DA23TTC','TG00','VN','DT01','TP02','KV2','TV13','A00',23,1,24),
('110123414','SBDC14',N'Phạm Thanh Tùng','2005-03-14',0,N'Trà Vinh','084205300014','0912370014','c14@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVC014',1,0,'DA23TTC','TG00','VN','DT01','TP02','KV2','TV14','A00',23,1,24),
('110123415','SBDC15',N'Võ Hải Nam','2005-03-15',0,N'Trà Vinh','084205300015','0912370015','c15@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVC015',1,0,'DA23TTC','TG00','VN','DT01','TP02','KV2','TV15','A00',23,1,24),
('110123416','SBDC16',N'Nguyễn Quốc Huy','2005-03-16',0,N'Trà Vinh','084205300016','0912370016','c16@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVC016',1,0,'DA23TTC','TG00','VN','DT01','TP02','KV2','TV16','A00',23,1,24),
('110123417','SBDC17',N'Trần Đức Anh','2005-03-17',0,N'Trà Vinh','084205300017','0912370017','c17@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVC017',1,0,'DA23TTC','TG00','VN','DT01','TP02','KV2','TV17','A00',23,1,24),
('110123418','SBDC18',N'Lê Hoàng Long','2005-03-18',0,N'Trà Vinh','084205300018','0912370018','c18@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVC018',1,0,'DA23TTC','TG00','VN','DT01','TP02','KV2','BTR01','A00',23,1,24),
('110123419','SBDC19',N'Phạm Nhật Huy','2005-03-19',0,N'Trà Vinh','084205300019','0912370019','c19@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVC019',1,0,'DA23TTC','TG00','VN','DT01','TP02','KV2','BTR02','A00',23,1,24),
('110123420','SBDC20',N'Võ Minh Khoa','2005-03-20',0,N'Trà Vinh','084205300020','0912370020','c20@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVC020',1,0,'DA23TTC','TG00','VN','DT01','TP02','KV2','CTH01','A00',23,1,24),

('110123421','SBDC21',N'Nguyễn Kim Ngân','2005-03-21',1,N'Trà Vinh','084205300021','0912370021','c21@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVC021',1,0,'DA23TTC','TG00','VN','DT01','TP02','KV2','CTH02','A00',23,1,24),
('110123422','SBDC22',N'Trần Thu Hà','2005-03-22',1,N'Trà Vinh','084205300022','0912370022','c22@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVC022',1,0,'DA23TTC','TG00','VN','DT01','TP02','KV2','VLO01','A00',23,1,24),
('110123423','SBDC23',N'Lê Mỹ Hạnh','2005-03-23',1,N'Trà Vinh','084205300023','0912370023','c23@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVC023',1,0,'DA23TTC','TG00','VN','DT01','TP02','KV2','VLO02','A00',23,1,24),
('110123424','SBDC24',N'Phạm Khánh Vy','2005-03-24',1,N'Trà Vinh','084205300024','0912370024','c24@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVC024',1,0,'DA23TTC','TG00','VN','DT01','TP02','KV2','VLO03','A00',23,1,24),
('110123425','SBDC25',N'Võ Ngọc Trinh','2005-03-25',1,N'Trà Vinh','084205300025','0912370025','c25@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVC025',1,0,'DA23TTC','TG00','VN','DT01','TP02','KV2','TV01','A00',23,1,24),
('110123426','SBDC26',N'Nguyễn Thanh Hằng','2005-03-26',1,N'Trà Vinh','084205300026','0912370026','c26@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVC026',1,0,'DA23TTC','TG00','VN','DT01','TP02','KV2','TV02','A00',23,1,24),
('110123427','SBDC27',N'Trần Mỹ Linh','2005-03-27',1,N'Trà Vinh','084205300027','0912370027','c27@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVC027',1,0,'DA23TTC','TG00','VN','DT01','TP02','KV2','TV03','A00',23,1,24),
('110123428','SBDC28',N'Lê Minh Thư','2005-03-28',1,N'Trà Vinh','084205300028','0912370028','c28@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVC028',1,0,'DA23TTC','TG00','VN','DT01','TP02','KV2','TV04','A00',23,1,24),
('110123429','SBDC29',N'Phạm Bảo Ngọc','2005-03-29',1,N'Trà Vinh','084205300029','0912370029','c29@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVC029',1,0,'DA23TTC','TG00','VN','DT01','TP02','KV2','TV05','A00',23,1,24),
('110123430','SBDC30',N'Võ Thu Trang','2005-03-30',1,N'Trà Vinh','084205300030','0912370030','c30@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVC030',1,0,'DA23TTC','TG00','VN','DT01','TP02','KV2','TV06','A00',23,1,24),

('110123431','SBDC31',N'Nguyễn Kim Anh','2005-03-31',1,N'Trà Vinh','084205300031','0912370031','c31@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVC031',1,0,'DA23TTC','TG00','VN','DT01','TP02','KV2','TV07','A00',23,1,24),
('110123432','SBDC32',N'Trần Ngọc Mai','2005-04-01',1,N'Trà Vinh','084205300032','0912370032','c32@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVC032',1,0,'DA23TTC','TG00','VN','DT01','TP02','KV2','TV08','A00',23,1,24),
('110123433','SBDC33',N'Lê Thanh Vy','2005-04-02',1,N'Trà Vinh','084205300033','0912370033','c33@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVC033',1,0,'DA23TTC','TG00','VN','DT01','TP02','KV2','TV09','A00',23,1,24),
('110123434','SBDC34',N'Phạm Mỹ Duyên','2005-04-03',1,N'Trà Vinh','084205300034','0912370034','c34@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVC034',1,0,'DA23TTC','TG00','VN','DT01','TP02','KV2','TV10','A00',23,1,24),
('110123435','SBDC35',N'Võ Ngọc Hân','2005-04-04',1,N'Trà Vinh','084205300035','0912370035','c35@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVC035',1,0,'DA23TTC','TG00','VN','DT01','TP02','KV2','TV11','A00',23,1,24),
('110123436','SBDC36',N'Nguyễn Minh Châu','2005-04-05',1,N'Trà Vinh','084205300036','0912370036','c36@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVC036',1,0,'DA23TTC','TG00','VN','DT01','TP02','KV2','TV12','A00',23,1,24),
('110123437','SBDC37',N'Trần Thanh Tâm','2005-04-06',1,N'Trà Vinh','084205300037','0912370037','c37@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVC037',1,0,'DA23TTC','TG00','VN','DT01','TP02','KV2','TV13','A00',23,1,24),
('110123438','SBDC38',N'Lê Khánh Linh','2005-04-07',1,N'Trà Vinh','084205300038','0912370038','c38@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVC038',1,0,'DA23TTC','TG00','VN','DT01','TP02','KV2','TV14','A00',23,1,24),
('110123439','SBDC39',N'Phạm Ngọc Nhi','2005-04-08',1,N'Trà Vinh','084205300039','0912370039','c39@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVC039',1,0,'DA23TTC','TG00','VN','DT01','TP02','KV2','TV15','A00',23,1,24),
('110123440','SBDC40',N'Võ Gia Hân','2005-04-09',1,N'Trà Vinh','084205300040','0912370040','c40@example.com',N'Trà Vinh',N'Trà Vinh',2023,'SVC040',1,0,'DA23TTC','TG00','VN','DT01','TP02','KV2','TV16','A00',23,1,24);
go

-- kiểm tra lại số lượng
select MaLop, count(*) as SoLuong
from SINHVIEN
where MaLop in ('DA23TTA', 'DA23TTB', 'DA23TTC', 'DA23TTD')
group by MaLop
order by MaLop;

select db_name() as DatabaseDangDung;

use QuanLy_LLSV;
go

update TONGIAO
set TenTonGiao = N'Không'
where MaTonGiao = 'TG00';

update DANTOC
set TenDT = N'Kinh'
where MaDT = 'DT01';

use QuanLy_LLSV;
go

select column_name
from information_schema.columns
where table_name = 'DANTOC';

use QuanLy_LLSV;
go

update DANTOC
set TenDanToc = N'Kinh'
where MaDT = 'DT01';

use QuanLy_LLSV;
go

update TONGIAO
set TenTonGiao = N'Không'
where MaTonGiao = 'TG00';

update DANTOC
set TenDanToc = N'Kinh'
where MaDT = 'DT01';

select * from TONGIAO;
select * from DANTOC;


use QuanLy_LLSV;
go

-- sửa lại danh mục: tôn giáo và dân tộc
update TONGIAO
set TenTonGiao = N'Không'
where MaTonGiao = 'TG00';

update DANTOC
set TenDanToc = N'Kinh'
where MaDT = 'DT01';
go

-- dữ liệu mới cho lớp A
declare @lopA table
(
    STT int,
    MaSV varchar(20),
    HoTen nvarchar(100),
    GioiTinh bit,
    Email varchar(100)
);

insert into @lopA (STT, MaSV, HoTen, GioiTinh, Email)
values
(1,  '110123201', N'Nguyễn Hoàng Anh',        0, 'nguyenhoanganh@gmail.com'),
(2,  '110123202', N'Trần Thị Bảo Ngọc',       1, 'tranthibaongoc@gmail.com'),
(3,  '110123203', N'Lê Minh Khôi',            0, 'leminhkhoi@gmail.com'),
(4,  '110123204', N'Phạm Thị Thanh Trúc',     1, 'phamthithanhtruc@gmail.com'),
(5,  '110123205', N'Võ Quốc Huy',             0, 'voquochuy@gmail.com'),
(6,  '110123206', N'Đặng Ngọc Hân',           1, 'dangngochan@gmail.com'),
(7,  '110123207', N'Hồ Thị Kim Ngân',         1, 'hothikimngan@gmail.com'),
(8,  '110123208', N'Ngô Minh Nhật',           0, 'ngominhnhat@gmail.com'),
(9,  '110123209', N'Bùi Anh Thư',             1, 'buianhthu@gmail.com'),
(10, '110123210', N'Trịnh Gia Bảo',           0, 'trinhgiabao@gmail.com'),
(11, '110123211', N'Nguyễn Thị Mỹ Duyên',     1, 'nguyenthimyduyen@gmail.com'),
(12, '110123212', N'Trần Quốc Thịnh',         0, 'tranquocthinh@gmail.com'),
(13, '110123213', N'Lâm Khánh Vy',            1, 'lamkhanhvy@gmail.com'),
(14, '110123214', N'Phan Minh Tâm',           0, 'phanminhtam@gmail.com'),
(15, '110123215', N'Huỳnh Thị Ngọc Mai',      1, 'huynhthingocmai@gmail.com'),
(16, '110123216', N'Châu Hoàng Nam',          0, 'chauhoangnam@gmail.com'),
(17, '110123217', N'Đỗ Thanh Trúc',           1, 'dothanhtruc@gmail.com'),
(18, '110123218', N'Lý Minh Đăng',            0, 'lyminhdang@gmail.com'),
(19, '110123219', N'Mai Phương Linh',         1, 'maiphuonglinh@gmail.com'),
(20, '110123220', N'Tạ Minh Quân',            0, 'taminhquan@gmail.com'),
(21, '110123221', N'Trần Khánh Ngọc',         1, 'trankhanhngoc@gmail.com'),
(22, '110123222', N'Nguyễn Thành Đạt',        0, 'nguyenthanhdat@gmail.com'),
(23, '110123223', N'Lê Thị Thu Hà',           1, 'lethithuha@gmail.com'),
(24, '110123224', N'Phạm Quốc Bảo',           0, 'phamquocbao@gmail.com'),
(25, '110123225', N'Võ Thị Thanh Tâm',        1, 'vothithanhtam@gmail.com'),
(26, '110123226', N'Nguyễn Đức Anh',          0, 'nguyenducanh@gmail.com'),
(27, '110123227', N'Trương Gia Hân',          1, 'truonggiahan@gmail.com'),
(28, '110123228', N'Huỳnh Minh Khoa',         0, 'huynhminhkhoa@gmail.com'),
(29, '110123229', N'Ngô Thị Cẩm Tiên',        1, 'ngothicamtien@gmail.com'),
(30, '110123230', N'Lê Hoàng Phúc',           0, 'lehoangphuc@gmail.com'),
(31, '110123231', N'Nguyễn Ngọc Mai',         1, 'nguyenngocmai@gmail.com'),
(32, '110123232', N'Trần Thanh Nhã',          1, 'tranthanhnha@gmail.com'),
(33, '110123233', N'Phạm Anh Khoa',           0, 'phamanhkhoa@gmail.com');

-- cập nhật vào bảng SINHVIEN
update sv
set
    sv.SoBaoDanh = 'SBDA' + right('000' + cast(ds.STT as varchar(3)), 3),
    sv.HoTen = ds.HoTen,
    sv.NgaySinh = dateadd(day, ds.STT * 8, cast('2005-01-01' as date)),
    sv.GioiTinh = ds.GioiTinh,

    sv.NoiSinh =
        case ds.STT % 5
            when 0 then N'Trà Vinh'
            when 1 then N'Vĩnh Long'
            when 2 then N'Bến Tre'
            when 3 then N'Cần Thơ'
            else N'Sóc Trăng'
        end,

    sv.CCCD = '08420520' + right('0000' + cast(ds.STT as varchar(4)), 4),
    sv.SDT = '091235' + right('0000' + cast(ds.STT as varchar(4)), 4),
    sv.Email = ds.Email,

    sv.DC_ThuongTru =
        case ds.STT % 5
            when 0 then N'Phường 5, thành phố Trà Vinh, tỉnh Trà Vinh'
            when 1 then N'Phường 1, thành phố Vĩnh Long, tỉnh Vĩnh Long'
            when 2 then N'Xã Phú Hưng, thành phố Bến Tre, tỉnh Bến Tre'
            when 3 then N'Phường Ninh Kiều, thành phố Cần Thơ'
            else N'Phường 2, thành phố Sóc Trăng, tỉnh Sóc Trăng'
        end,

    sv.DC_TamTru = N'Ký túc xá Trường Đại học Trà Vinh',
    sv.NamTotNghiep = 2023,
    sv.SoTheSV = 'SVA' + right('000' + cast(ds.STT as varchar(3)), 3),

    sv.Doanvien = 1,
    sv.NgayVaoDoan = dateadd(day, ds.STT * 5, cast('2019-03-01' as date)),
    sv.Dangvien = 0,
    sv.NgayVaoDang = null,

    sv.MaLop = 'DA23TTA',
    sv.MaTonGiao = 'TG00',
    sv.MaQT = 'VN',
    sv.MaDT = 'DT01',
    sv.MaTP = 'TP02',
    sv.MaKhuVuc = 'KV2',
    sv.KyHieuTruong = 'TV' + right('00' + cast((ds.STT % 17) + 1 as varchar(2)), 2),
    sv.MaMon = 'A00',

    sv.Diem = 20 + (ds.STT % 8) + case when ds.STT % 2 = 0 then 0.5 else 0 end,
    sv.DiemThuong = case when ds.STT % 3 = 0 then 1 else 0.5 end,
    sv.TongDiem =
        20 + (ds.STT % 8)
        + case when ds.STT % 2 = 0 then 0.5 else 0 end
        + case when ds.STT % 3 = 0 then 1 else 0.5 end
from SINHVIEN sv
join @lopA ds on ltrim(rtrim(sv.MaSV)) = ds.MaSV;
go

-- kiểm tra danh sách lớp A sau khi cập nhật
select MaSV, HoTen, Email, SDT, MaLop, MaTonGiao, MaDT
from SINHVIEN
where MaLop = 'DA23TTA'
order by MaSV;

-- kiểm tra số lượng lớp A
select MaLop, count(*) as SoLuong
from SINHVIEN
where MaLop = 'DA23TTA'
group by MaLop;

use QuanLy_LLSV;
go

-- ==============================
-- CẬP NHẬT DỮ LIỆU MỚI CHO LỚP B
-- Lớp: DA23TTB
-- Số lượng: 32 sinh viên
-- ==============================

declare @lopB table
(
    STT int,
    MaSV varchar(20),
    HoTen nvarchar(100),
    GioiTinh bit,
    Email varchar(100)
);

insert into @lopB (STT, MaSV, HoTen, GioiTinh, Email)
values
(1,  '110123301', N'Nguyễn Văn An',           0, 'nguyenvanan@gmail.com'),
(2,  '110123302', N'Trần Thị Bích',           1, 'tranthibich@gmail.com'),
(3,  '110123303', N'Lê Minh Châu',            0, 'leminhchau@gmail.com'),
(4,  '110123304', N'Phạm Thị Dung',           1, 'phamthidung@gmail.com'),
(5,  '110123305', N'Huỳnh Thanh Tùng',        0, 'huynhthanhtung@gmail.com'),
(6,  '110123306', N'Võ Thị Hoàng Oanh',       1, 'vothihoangoanh@gmail.com'),
(7,  '110123307', N'Thạch Thị Kim Ngân',      1, 'thachthikimngan@gmail.com'),
(8,  '110123308', N'Ngô Anh Khoa',            0, 'ngoanhkhoa@gmail.com'),
(9,  '110123309', N'Đặng Gia Huy',            0, 'dangiahuy@gmail.com'),
(10, '110123310', N'Bùi Thị Mỹ Linh',         1, 'buithimylinh@gmail.com'),
(11, '110123311', N'Nguyễn Hoàng Phúc',       0, 'nguyenhoangphuc@gmail.com'),
(12, '110123312', N'Trần Ngọc Trâm',          1, 'tranngoctram@gmail.com'),
(13, '110123313', N'Lê Quốc Thịnh',           0, 'lequocthinh@gmail.com'),
(14, '110123314', N'Phạm Minh Nhật',          0, 'phamminhnhat@gmail.com'),
(15, '110123315', N'Võ Thanh Sang',           0, 'vothanhsang@gmail.com'),
(16, '110123316', N'Nguyễn Quốc Huy',         0, 'nguyenquochuy@gmail.com'),
(17, '110123317', N'Trần Đức Anh',            0, 'tranducanh@gmail.com'),
(18, '110123318', N'Lê Hoàng Long',           0, 'lehoanglong@gmail.com'),
(19, '110123319', N'Phạm Nhật Huy',           0, 'phamnhathuy@gmail.com'),
(20, '110123320', N'Võ Minh Khoa',            0, 'vominhkhoa@gmail.com'),
(21, '110123321', N'Nguyễn Thành Công',       0, 'nguyenthanhcong@gmail.com'),
(22, '110123322', N'Trần Hoàng Phúc',         0, 'tranhoangphuc@gmail.com'),
(23, '110123323', N'Lê Quốc Thịnh',           0, 'lequocthinh323@gmail.com'),
(24, '110123324', N'Phạm Minh Nhật',          0, 'phamminhnhat324@gmail.com'),
(25, '110123325', N'Võ Thanh Sang',           0, 'vothanhsang325@gmail.com'),
(26, '110123326', N'Nguyễn Thị Thu Trang',    1, 'nguyenthithutrang@gmail.com'),
(27, '110123327', N'Trần Kim Chi',            1, 'trankimchi@gmail.com'),
(28, '110123328', N'Lê Phương Thảo',          1, 'lephuongthao@gmail.com'),
(29, '110123329', N'Phạm Ngọc Ánh',           1, 'phamngocanh@gmail.com'),
(30, '110123330', N'Võ Khánh Linh',           1, 'vokhanhlinh@gmail.com'),
(31, '110123331', N'Nguyễn Bảo Trân',         1, 'nguyenbaotran@gmail.com'),
(32, '110123332', N'Trần Thanh Nhã',          1, 'tranthanhnha332@gmail.com');

update sv
set
    sv.SoBaoDanh = 'SBDB' + right('000' + cast(ds.STT as varchar(3)), 3),
    sv.HoTen = ds.HoTen,
    sv.NgaySinh = dateadd(day, ds.STT * 7, cast('2005-02-01' as date)),
    sv.GioiTinh = ds.GioiTinh,

    sv.NoiSinh =
        case ds.STT % 5
            when 0 then N'Trà Vinh'
            when 1 then N'Vĩnh Long'
            when 2 then N'Bến Tre'
            when 3 then N'Cần Thơ'
            else N'Sóc Trăng'
        end,

    sv.CCCD = '08420530' + right('0000' + cast(ds.STT as varchar(4)), 4),
    sv.SDT = '091236' + right('0000' + cast(ds.STT as varchar(4)), 4),
    sv.Email = ds.Email,

    sv.DC_ThuongTru =
        case ds.STT % 5
            when 0 then N'Phường 5, thành phố Trà Vinh, tỉnh Trà Vinh'
            when 1 then N'Phường 1, thành phố Vĩnh Long, tỉnh Vĩnh Long'
            when 2 then N'Xã Phú Hưng, thành phố Bến Tre, tỉnh Bến Tre'
            when 3 then N'Phường Ninh Kiều, thành phố Cần Thơ'
            else N'Phường 2, thành phố Sóc Trăng, tỉnh Sóc Trăng'
        end,

    sv.DC_TamTru = N'Ký túc xá Trường Đại học Trà Vinh',
    sv.NamTotNghiep = 2023,
    sv.SoTheSV = 'SVB' + right('000' + cast(ds.STT as varchar(3)), 3),

    sv.Doanvien = 1,
    sv.NgayVaoDoan = dateadd(day, ds.STT * 6, cast('2019-03-01' as date)),
    sv.Dangvien = 0,
    sv.NgayVaoDang = null,

    sv.MaLop = 'DA23TTB',
    sv.MaTonGiao = 'TG00',
    sv.MaQT = 'VN',
    sv.MaDT = 'DT01',
    sv.MaTP = 'TP02',
    sv.MaKhuVuc = 'KV2',
    sv.KyHieuTruong = 'TV' + right('00' + cast((ds.STT % 17) + 1 as varchar(2)), 2),
    sv.MaMon = 'A00',

    sv.Diem = 20 + (ds.STT % 8) + case when ds.STT % 2 = 0 then 0.5 else 0 end,
    sv.DiemThuong = case when ds.STT % 3 = 0 then 1 else 0.5 end,
    sv.TongDiem =
        20 + (ds.STT % 8)
        + case when ds.STT % 2 = 0 then 0.5 else 0 end
        + case when ds.STT % 3 = 0 then 1 else 0.5 end
from SINHVIEN sv
join @lopB ds on ltrim(rtrim(sv.MaSV)) = ds.MaSV;
go

-- kiểm tra danh sách lớp B sau khi cập nhật
select MaSV, HoTen, Email, SDT, MaLop, MaTonGiao, MaDT
from SINHVIEN
where MaLop = 'DA23TTB'
order by MaSV;

-- kiểm tra số lượng lớp B
select MaLop, count(*) as SoLuong
from SINHVIEN
where MaLop = 'DA23TTB'
group by MaLop

use QuanLy_LLSV;
go

-- ==============================
-- CẬP NHẬT DỮ LIỆU MỚI CHO LỚP C
-- Lớp: DA23TTC
-- Số lượng: 40 sinh viên
-- ==============================

declare @lopC table
(
    STT int,
    MaSV varchar(20),
    HoTen nvarchar(100),
    GioiTinh bit,
    Email varchar(100)
);

insert into @lopC (STT, MaSV, HoTen, GioiTinh, Email)
values
(1,  '110123401', N'Nguyễn Minh Quân',        0, 'nguyenminhquan@gmail.com'),
(2,  '110123402', N'Trần Thị Thanh Thảo',     1, 'tranthithanhthao@gmail.com'),
(3,  '110123403', N'Lê Hoàng Phúc',           0, 'lehoangphuc401@gmail.com'),
(4,  '110123404', N'Phạm Ngọc Hân',           1, 'phamngochan@gmail.com'),
(5,  '110123405', N'Võ Thành Đạt',            0, 'vothanhdat@gmail.com'),
(6,  '110123406', N'Huỳnh Thị Mỹ Linh',       1, 'huynhthimylinh@gmail.com'),
(7,  '110123407', N'Đặng Quốc Bảo',           0, 'dangquocbao@gmail.com'),
(8,  '110123408', N'Ngô Thanh Trúc',          1, 'ngothanhtruc@gmail.com'),
(9,  '110123409', N'Bùi Minh Nhật',           0, 'buiminhnhat@gmail.com'),
(10, '110123410', N'Lâm Khánh Ngọc',          1, 'lamkhanhngoc@gmail.com'),

(11, '110123411', N'Nguyễn Đức Tài',          0, 'nguyenductai@gmail.com'),
(12, '110123412', N'Trần Gia Hân',            1, 'trangiahan@gmail.com'),
(13, '110123413', N'Lê Quốc Việt',            0, 'lequocviet@gmail.com'),
(14, '110123414', N'Phạm Thị Thu Trang',      1, 'phamthithutrang@gmail.com'),
(15, '110123415', N'Võ Minh Khang',           0, 'vominhkhang@gmail.com'),
(16, '110123416', N'Hồ Ngọc Mai',             1, 'hongocmai@gmail.com'),
(17, '110123417', N'Trương Anh Tuấn',         0, 'truonganhtuan@gmail.com'),
(18, '110123418', N'Mai Phương Anh',          1, 'maiphuonganh@gmail.com'),
(19, '110123419', N'Châu Hoàng Nam',          0, 'chauhoangnam419@gmail.com'),
(20, '110123420', N'Đỗ Thị Cẩm Ly',           1, 'dothicamly@gmail.com'),

(21, '110123421', N'Nguyễn Thanh Tùng',       0, 'nguyenthanhtung@gmail.com'),
(22, '110123422', N'Trần Bảo Trâm',           1, 'tranbaotram@gmail.com'),
(23, '110123423', N'Lê Minh Triết',           0, 'leminhtriet@gmail.com'),
(24, '110123424', N'Phạm Gia Bảo',            0, 'phamgiabao@gmail.com'),
(25, '110123425', N'Võ Thị Ngọc Ánh',         1, 'vothingocanh@gmail.com'),
(26, '110123426', N'Huỳnh Quốc Thịnh',        0, 'huynhquocthinh@gmail.com'),
(27, '110123427', N'Ngô Thị Kim Chi',         1, 'ngothikimchi@gmail.com'),
(28, '110123428', N'Bùi Hoàng Long',          0, 'buihoanglong@gmail.com'),
(29, '110123429', N'Lâm Thảo Vy',             1, 'lamthaovy@gmail.com'),
(30, '110123430', N'Đặng Minh Đức',           0, 'dangminhduc@gmail.com'),

(31, '110123431', N'Nguyễn Nhật Minh',        0, 'nguyennhatminh@gmail.com'),
(32, '110123432', N'Trần Thị Kiều Oanh',      1, 'tranthikieuoanh@gmail.com'),
(33, '110123433', N'Lê Công Danh',            0, 'lecongdanh@gmail.com'),
(34, '110123434', N'Phạm Thanh Sang',         0, 'phamthanhsang@gmail.com'),
(35, '110123435', N'Võ Mỹ Duyên',             1, 'vomydyen@gmail.com'),
(36, '110123436', N'Huỳnh Anh Khoa',          0, 'huynhanhkhoa@gmail.com'),
(37, '110123437', N'Trương Thị Bích Ngọc',    1, 'truongthibichngoc@gmail.com'),
(38, '110123438', N'Ngô Quốc Huy',            0, 'ngoquochuy@gmail.com'),
(39, '110123439', N'Bùi Thanh Trúc',          1, 'buithanhtruc@gmail.com'),
(40, '110123440', N'Lâm Minh Phát',           0, 'lamminhphat@gmail.com');

update sv
set
    sv.SoBaoDanh = 'SBDC' + right('000' + cast(ds.STT as varchar(3)), 3),
    sv.HoTen = ds.HoTen,
    sv.NgaySinh = dateadd(day, ds.STT * 6, cast('2005-03-01' as date)),
    sv.GioiTinh = ds.GioiTinh,

    sv.NoiSinh =
        case ds.STT % 5
            when 0 then N'Trà Vinh'
            when 1 then N'Vĩnh Long'
            when 2 then N'Bến Tre'
            when 3 then N'Cần Thơ'
            else N'Sóc Trăng'
        end,

    sv.CCCD = '08420540' + right('0000' + cast(ds.STT as varchar(4)), 4),
    sv.SDT = '091237' + right('0000' + cast(ds.STT as varchar(4)), 4),
    sv.Email = ds.Email,

    sv.DC_ThuongTru =
        case ds.STT % 5
            when 0 then N'Phường 5, thành phố Trà Vinh, tỉnh Trà Vinh'
            when 1 then N'Phường 1, thành phố Vĩnh Long, tỉnh Vĩnh Long'
            when 2 then N'Xã Phú Hưng, thành phố Bến Tre, tỉnh Bến Tre'
            when 3 then N'Phường Ninh Kiều, thành phố Cần Thơ'
            else N'Phường 2, thành phố Sóc Trăng, tỉnh Sóc Trăng'
        end,

    sv.DC_TamTru = N'Ký túc xá Trường Đại học Trà Vinh',
    sv.NamTotNghiep = 2023,
    sv.SoTheSV = 'SVC' + right('000' + cast(ds.STT as varchar(3)), 3),

    sv.Doanvien = 1,
    sv.NgayVaoDoan = dateadd(day, ds.STT * 5, cast('2019-03-01' as date)),
    sv.Dangvien = 0,
    sv.NgayVaoDang = null,

    sv.MaLop = 'DA23TTC',
    sv.MaTonGiao = 'TG00',
    sv.MaQT = 'VN',
    sv.MaDT = 'DT01',
    sv.MaTP = 'TP02',
    sv.MaKhuVuc = 'KV2',
    sv.KyHieuTruong = 'TV' + right('00' + cast((ds.STT % 17) + 1 as varchar(2)), 2),
    sv.MaMon = 'A00',

    sv.Diem = 20 + (ds.STT % 8) + case when ds.STT % 2 = 0 then 0.5 else 0 end,
    sv.DiemThuong = case when ds.STT % 3 = 0 then 1 else 0.5 end,
    sv.TongDiem =
        20 + (ds.STT % 8)
        + case when ds.STT % 2 = 0 then 0.5 else 0 end
        + case when ds.STT % 3 = 0 then 1 else 0.5 end
from SINHVIEN sv
join @lopC ds on ltrim(rtrim(sv.MaSV)) = ds.MaSV;
go

-- kiểm tra danh sách lớp C sau khi cập nhật
select MaSV, HoTen, Email, SDT, MaLop, MaTonGiao, MaDT
from SINHVIEN
where MaLop = 'DA23TTC'
order by MaSV;

-- kiểm tra số lượng lớp C
select MaLop, count(*) as SoLuong
from SINHVIEN
where MaLop = 'DA23TTC'
group by MaLop;


use QuanLy_LLSV;
go

-- cập nhật dữ liệu mới cho lớp D - DA23TTD
-- dữ liệu mẫu nhìn thật hơn, email dạng gmail

declare @lopD table
(
    STT int,
    HoTen nvarchar(100),
    GioiTinh bit,
    Email varchar(100)
);

insert into @lopD (STT, HoTen, GioiTinh, Email)
values
(1,  N'Phan Thanh Phúc',          0, 'phanthanhphuc@gmail.com'),
(2,  N'Nguyễn Văn An',            0, 'nguyenvanand@gmail.com'),
(3,  N'Lê Minh Khang',            0, 'leminhkhang@gmail.com'),
(4,  N'Phạm Ngọc Lan',            1, 'phamngoclan@gmail.com'),
(5,  N'Võ Quốc Huy',              0, 'voquochuyd@gmail.com'),
(6,  N'Đặng Thanh Tùng',          0, 'dangthanhtung@gmail.com'),
(7,  N'Hồ Thị Thảo',              1, 'hothithao@gmail.com'),
(8,  N'Nguyễn Minh Châu',         1, 'nguyenminhchau@gmail.com'),
(9,  N'Cao Hoàng Nam',            0, 'caohoangnam@gmail.com'),
(10, N'Dương Mỹ Duyên',           1, 'duongmyduyen@gmail.com'),

(11, N'Đỗ Thành Đạt',             0, 'dothanhdat@gmail.com'),
(12, N'Hoàng Thị Bảo Trân',       1, 'hoangthibaotran@gmail.com'),
(13, N'Lý Minh Triết',            0, 'lyminhtriet@gmail.com'),
(14, N'Mai Thị Hồng Nhung',       1, 'maithihongnhung@gmail.com'),
(15, N'Ngô Quốc Bảo',             0, 'ngoquocbao@gmail.com'),
(16, N'Nguyễn Thị Kim Chi',       1, 'nguyenthikimchi@gmail.com'),
(17, N'Phan Văn Lộc',             0, 'phanvanloc@gmail.com'),
(18, N'Phạm Thanh Sang',          0, 'phamthanhsangd@gmail.com'),
(19, N'Tạ Minh Thư',              1, 'taminhthu@gmail.com'),
(20, N'Trịnh Hoàng Phúc',         0, 'trinhhoangphuc@gmail.com'),

(21, N'Trương Thị Bích Ngọc',     1, 'truongthibichngocd@gmail.com'),
(22, N'Vũ Đức Anh',               0, 'vuducanh@gmail.com'),
(23, N'Đinh Thị Bích',            1, 'dinhthibich@gmail.com'),
(24, N'Kiên Quốc Cường',          0, 'kienquoccuong@gmail.com'),
(25, N'Lê Thị Mỹ Linh',           1, 'lethimylinh@gmail.com'),
(26, N'Nguyễn Hoàng Long',        0, 'nguyenhoanglong@gmail.com'),
(27, N'Phạm Thị Thu Hà',          1, 'phamthithuha@gmail.com'),
(28, N'Trần Quốc Toàn',           0, 'tranquoctoan@gmail.com'),
(29, N'Phạm Thị Bảo Đạt',         1, 'phamthibaodat@gmail.com'),
(30, N'Lê Thị Như Ý',             1, 'lethinhuy@gmail.com'),

(31, N'Huỳnh Gia Huy',            0, 'huynhgiahuy@gmail.com'),
(32, N'Trần Minh Quân',           0, 'tranminhquan@gmail.com'),
(33, N'Nguyễn Thị Thanh Tuyền',   1, 'nguyenthithanhtuyen@gmail.com'),
(34, N'Võ Minh Khoa',             0, 'vominhkhoad@gmail.com'),
(35, N'Lâm Gia Hân',              1, 'lamgiahan@gmail.com'),
(36, N'Bùi Hoàng Khải',           0, 'buihoangkhai@gmail.com');

;with dsMaSV as
(
    select
        MaSV,
        row_number() over (order by MaSV) as STT
    from SINHVIEN
    where MaLop = 'DA23TTD'
)
update sv
set
    sv.SoBaoDanh = 'SBDD' + right('000' + cast(ds.STT as varchar(3)), 3),
    sv.HoTen = ds.HoTen,
    sv.NgaySinh = dateadd(day, ds.STT * 7, cast('2005-01-08' as date)),
    sv.GioiTinh = ds.GioiTinh,

    sv.NoiSinh =
        case ds.STT % 5
            when 0 then N'Trà Vinh'
            when 1 then N'Vĩnh Long'
            when 2 then N'Bến Tre'
            when 3 then N'Cần Thơ'
            else N'Sóc Trăng'
        end,

    sv.CCCD = '08420550' + right('0000' + cast(ds.STT as varchar(4)), 4),
    sv.SDT = '091238' + right('0000' + cast(ds.STT as varchar(4)), 4),
    sv.Email = ds.Email,

    sv.DC_ThuongTru =
        case ds.STT % 5
            when 0 then N'Phường 5, thành phố Trà Vinh, tỉnh Trà Vinh'
            when 1 then N'Phường 1, thành phố Vĩnh Long, tỉnh Vĩnh Long'
            when 2 then N'Xã Phú Hưng, thành phố Bến Tre, tỉnh Bến Tre'
            when 3 then N'Phường Ninh Kiều, thành phố Cần Thơ'
            else N'Phường 2, thành phố Sóc Trăng, tỉnh Sóc Trăng'
        end,

    sv.DC_TamTru = N'Ký túc xá Trường Đại học Trà Vinh',
    sv.NamTotNghiep = 2023,
    sv.SoTheSV = 'SVD' + right('000' + cast(ds.STT as varchar(3)), 3),

    sv.Doanvien = 1,
    sv.NgayVaoDoan = dateadd(day, ds.STT * 5, cast('2019-03-01' as date)),
    sv.Dangvien = 0,
    sv.NgayVaoDang = null,

    sv.MaLop = 'DA23TTD',
    sv.MaTonGiao = 'TG00',
    sv.MaQT = 'VN',
    sv.MaDT = 'DT01',
    sv.MaTP = 'TP02',
    sv.MaKhuVuc = 'KV2',
    sv.KyHieuTruong = 'TV' + right('00' + cast((ds.STT % 17) + 1 as varchar(2)), 2),
    sv.MaMon = 'A00',

    sv.Diem = 20 + (ds.STT % 8) + case when ds.STT % 2 = 0 then 0.5 else 0 end,
    sv.DiemThuong = case when ds.STT % 3 = 0 then 1 else 0.5 end,
    sv.TongDiem =
        20 + (ds.STT % 8)
        + case when ds.STT % 2 = 0 then 0.5 else 0 end
        + case when ds.STT % 3 = 0 then 1 else 0.5 end
from SINHVIEN sv
join dsMaSV m on sv.MaSV = m.MaSV
join @lopD ds on m.STT = ds.STT;
go

-- kiểm tra danh sách lớp D
select MaSV, HoTen, Email, SDT, MaLop, MaTonGiao, MaDT
from SINHVIEN
where MaLop = 'DA23TTD'
order by MaSV;

-- kiểm tra số lượng lớp D
select MaLop, count(*) as SoLuong
from SINHVIEN
where MaLop = 'DA23TTD'
group by MaLop;


use QuanLy_LLSV;
go

-- ==========================================
-- TẠO 4 LỚP CÔNG NGHỆ THÔNG TIN KHÓA 24
-- DA24TTA: 36
-- DA24TTB: 45
-- DA24TTC: 37
-- DA24TTD: 39
-- ==========================================

-- 1. Đảm bảo ngành Công nghệ thông tin tồn tại
declare @MaNganhCNTT char(10);

select top 1 @MaNganhCNTT = MaNganh
from NGANH
where TenNganh like N'%Công nghệ thông tin%';

if @MaNganhCNTT is null
begin
    if not exists (select 1 from KHOA where MaKhoa = 'CNTT')
    begin
        insert into KHOA (MaKhoa, TenKhoa)
        values ('CNTT', N'Công nghệ thông tin');
    end

    insert into NGANH (MaNganh, TenNganh, MaKhoa)
    values ('CNTT', N'Công nghệ thông tin', 'CNTT');

    set @MaNganhCNTT = 'CNTT';
end

-- 2. Đảm bảo các danh mục cần thiết tồn tại
if not exists (select 1 from TONGIAO where MaTonGiao = 'TG00')
    insert into TONGIAO (MaTonGiao, TenTonGiao) values ('TG00', N'Không');
else
    update TONGIAO set TenTonGiao = N'Không' where MaTonGiao = 'TG00';

if not exists (select 1 from DANTOC where MaDT = 'DT01')
    insert into DANTOC (MaDT, TenDanToc) values ('DT01', N'Kinh');
else
    update DANTOC set TenDanToc = N'Kinh' where MaDT = 'DT01';

if not exists (select 1 from QUOCTICH where MaQT = 'VN')
    insert into QUOCTICH (MaQT, TenQT) values ('VN', N'Việt Nam');

if not exists (select 1 from TP_XUATTHAN where MaTP = 'TP02')
    insert into TP_XUATTHAN (MaTP, TenThanhPhan) values ('TP02', N'Sinh viên');

if not exists (select 1 from KHUVUCTUYENSINH where MaKhuVuc = 'KV2')
    insert into KHUVUCTUYENSINH (MaKhuVuc, TenKhuVuc) values ('KV2', N'Khu vực 2');

if not exists (select 1 from MONTUYENSINH where MaMon = 'A00')
    insert into MONTUYENSINH (MaMon, TenMon) values ('A00', N'Toán Lý Hóa');

-- 3. Thêm ký hiệu trường TV01 đến TV17 nếu chưa có
declare @i int = 1;
declare @MaTruong char(10);

while @i <= 17
begin
    set @MaTruong = 'TV' + right('00' + cast(@i as varchar(2)), 2);

    if not exists (select 1 from KYHIEUTRUONG where KyHieuTruong = @MaTruong)
    begin
        insert into KYHIEUTRUONG (KyHieuTruong, TenTruong)
        values (@MaTruong, N'Trường THPT số ' + cast(@i as nvarchar(10)));
    end

    set @i = @i + 1;
end

-- 4. Tạo danh sách 4 lớp khóa 24
declare @lop table
(
    MaLop char(10),
    TenLop nvarchar(15),
    KhoaHoc nvarchar(20),
    SoLuong int,
    SoBatDau int
);

insert into @lop (MaLop, TenLop, KhoaHoc, SoLuong, SoBatDau)
values
('DA24TTA', N'DA24TTA', N'Khóa 24', 36, 1),
('DA24TTB', N'DA24TTB', N'Khóa 24', 45, 37),
('DA24TTC', N'DA24TTC', N'Khóa 24', 37, 82),
('DA24TTD', N'DA24TTD', N'Khóa 24', 39, 119);

-- 5. Thêm hoặc cập nhật lớp vào bảng LOP
merge LOP as target
using @lop as source
on target.MaLop = source.MaLop
when matched then
    update set
        target.TenLop = source.TenLop,
        target.KhoaHoc = source.KhoaHoc,
        target.MaNganh = @MaNganhCNTT
when not matched then
    insert (MaLop, TenLop, KhoaHoc, MaNganh)
    values (source.MaLop, source.TenLop, source.KhoaHoc, @MaNganhCNTT);

-- 6. Tự sinh sinh viên khóa 24
;with so as
(
    select top (200)
        row_number() over (order by object_id) as STT
    from sys.all_objects
),
nguon as
(
    select
        l.MaLop,
        l.SoBatDau + so.STT - 1 as STTToanKhoa,
        so.STT as STTTrongLop
    from @lop l
    join so on so.STT <= l.SoLuong
)
merge SINHVIEN as target
using
(
    select
        cast('110124' + right('000' + cast(STTToanKhoa as varchar(3)), 3) as char(9)) as MaSV,
        'SBD24' + right('000' + cast(STTToanKhoa as varchar(3)), 3) as SoBaoDanh,

        -- họ tên tự sinh, không trùng mã sinh viên
        (
            choose((STTToanKhoa % 12) + 1,
                N'Nguyễn', N'Trần', N'Lê', N'Phạm',
                N'Võ', N'Huỳnh', N'Đặng', N'Bùi',
                N'Ngô', N'Hồ', N'Lâm', N'Trương'
            )
            + N' ' +
            case 
                when STTToanKhoa % 2 = 0 then
                    choose((STTToanKhoa % 8) + 1,
                        N'Văn', N'Minh', N'Quốc', N'Hoàng',
                        N'Thành', N'Thanh', N'Gia', N'Anh'
                    )
                else
                    choose((STTToanKhoa % 8) + 1,
                        N'Thị', N'Ngọc', N'Thanh', N'Mỹ',
                        N'Bảo', N'Kim', N'Phương', N'Khánh'
                    )
            end
            + N' ' +
            case 
                when STTToanKhoa % 2 = 0 then
                    choose((STTToanKhoa % 15) + 1,
                        N'An', N'Khang', N'Huy', N'Phúc', N'Đạt',
                        N'Bảo', N'Nam', N'Khoa', N'Quân', N'Long',
                        N'Thịnh', N'Triết', N'Tùng', N'Duy', N'Nhật'
                    )
                else
                    choose((STTToanKhoa % 15) + 1,
                        N'Ngọc', N'Thảo', N'Hân', N'Trúc', N'Linh',
                        N'Trâm', N'Tiên', N'Vy', N'Mai', N'Duyên',
                        N'Chi', N'Trang', N'Thư', N'Nhã', N'Tuyền'
                    )
            end
        ) as HoTen,

        dateadd(day, STTToanKhoa * 5, cast('2005-01-01' as date)) as NgaySinh,
        case when STTToanKhoa % 2 = 0 then 0 else 1 end as GioiTinh,

        case STTToanKhoa % 5
            when 0 then N'Trà Vinh'
            when 1 then N'Vĩnh Long'
            when 2 then N'Bến Tre'
            when 3 then N'Cần Thơ'
            else N'Sóc Trăng'
        end as NoiSinh,

        cast('084206' + right('000000' + cast(STTToanKhoa as varchar(6)), 6) as char(12)) as CCCD,
        cast('0924' + right('000000' + cast(STTToanKhoa as varchar(6)), 6) as char(10)) as SDT,
        'svk24' + right('000' + cast(STTToanKhoa as varchar(3)), 3) + '@gmail.com' as Email,

        case STTToanKhoa % 5
            when 0 then N'Phường 5, thành phố Trà Vinh, tỉnh Trà Vinh'
            when 1 then N'Phường 1, thành phố Vĩnh Long, tỉnh Vĩnh Long'
            when 2 then N'Xã Phú Hưng, thành phố Bến Tre, tỉnh Bến Tre'
            when 3 then N'Phường Ninh Kiều, thành phố Cần Thơ'
            else N'Phường 2, thành phố Sóc Trăng, tỉnh Sóc Trăng'
        end as DC_ThuongTru,

        N'Ký túc xá Trường Đại học Trà Vinh' as DC_TamTru,
        2024 as NamTotNghiep,
        cast('K24' + right('000' + cast(STTToanKhoa as varchar(3)), 3) as char(6)) as SoTheSV,

        cast(1 as bit) as Doanvien,
        dateadd(day, STTToanKhoa * 3, cast('2020-03-01' as date)) as NgayVaoDoan,
        cast(0 as bit) as Dangvien,
        cast(null as date) as NgayVaoDang,

        MaLop,
        cast('TG00' as char(10)) as MaTonGiao,
        cast('VN' as char(10)) as MaQT,
        cast('DT01' as char(10)) as MaDT,
        cast('TP02' as char(10)) as MaTP,
        cast('KV2' as char(10)) as MaKhuVuc,
        cast('TV' + right('00' + cast((STTToanKhoa % 17) + 1 as varchar(2)), 2) as char(10)) as KyHieuTruong,
        cast('A00' as char(10)) as MaMon,

        20 + (STTToanKhoa % 8) + case when STTToanKhoa % 2 = 0 then 0.5 else 0 end as Diem,
        case when STTToanKhoa % 3 = 0 then 1 else 0.5 end as DiemThuong,
        20 + (STTToanKhoa % 8)
           + case when STTToanKhoa % 2 = 0 then 0.5 else 0 end
           + case when STTToanKhoa % 3 = 0 then 1 else 0.5 end as TongDiem
    from nguon
) as source
on target.MaSV = source.MaSV
when matched then
    update set
        target.SoBaoDanh = source.SoBaoDanh,
        target.HoTen = source.HoTen,
        target.NgaySinh = source.NgaySinh,
        target.GioiTinh = source.GioiTinh,
        target.NoiSinh = source.NoiSinh,
        target.CCCD = source.CCCD,
        target.SDT = source.SDT,
        target.Email = source.Email,
        target.DC_ThuongTru = source.DC_ThuongTru,
        target.DC_TamTru = source.DC_TamTru,
        target.NamTotNghiep = source.NamTotNghiep,
        target.SoTheSV = source.SoTheSV,
        target.Doanvien = source.Doanvien,
        target.NgayVaoDoan = source.NgayVaoDoan,
        target.Dangvien = source.Dangvien,
        target.NgayVaoDang = source.NgayVaoDang,
        target.MaLop = source.MaLop,
        target.MaTonGiao = source.MaTonGiao,
        target.MaQT = source.MaQT,
        target.MaDT = source.MaDT,
        target.MaTP = source.MaTP,
        target.MaKhuVuc = source.MaKhuVuc,
        target.KyHieuTruong = source.KyHieuTruong,
        target.MaMon = source.MaMon,
        target.Diem = source.Diem,
        target.DiemThuong = source.DiemThuong,
        target.TongDiem = source.TongDiem
when not matched then
    insert
    (
        MaSV, SoBaoDanh, HoTen, NgaySinh, GioiTinh, NoiSinh,
        CCCD, SDT, Email, DC_ThuongTru, DC_TamTru,
        NamTotNghiep, SoTheSV, Doanvien, NgayVaoDoan,
        Dangvien, NgayVaoDang, MaLop, MaTonGiao, MaQT,
        MaDT, MaTP, MaKhuVuc, KyHieuTruong, MaMon,
        Diem, DiemThuong, TongDiem
    )
    values
    (
        source.MaSV, source.SoBaoDanh, source.HoTen, source.NgaySinh, source.GioiTinh, source.NoiSinh,
        source.CCCD, source.SDT, source.Email, source.DC_ThuongTru, source.DC_TamTru,
        source.NamTotNghiep, source.SoTheSV, source.Doanvien, source.NgayVaoDoan,
        source.Dangvien, source.NgayVaoDang, source.MaLop, source.MaTonGiao, source.MaQT,
        source.MaDT, source.MaTP, source.MaKhuVuc, source.KyHieuTruong, source.MaMon,
        source.Diem, source.DiemThuong, source.TongDiem
    );

-- 7. Kiểm tra kết quả
select MaLop, count(*) as SoLuong
from SINHVIEN
where MaLop in ('DA24TTA', 'DA24TTB', 'DA24TTC', 'DA24TTD')
group by MaLop
order by MaLop;

select count(*) as TongSinhVienKhoa24
from SINHVIEN
where MaSV like '110124%';

select MaSV, HoTen, Email, SDT, MaLop
from SINHVIEN
where MaLop in ('DA24TTA', 'DA24TTB', 'DA24TTC', 'DA24TTD')
order by MaLop, MaSV;

use QuanLy_LLSV;
go

-- tạo hàm bỏ dấu tiếng Việt để làm email
create or alter function dbo.BoDauTiengViet (@text nvarchar(200))
returns varchar(200)
as
begin
    declare @s nvarchar(200);
    set @s = lower(@text);

    set @s = replace(@s, N'á', 'a');
    set @s = replace(@s, N'à', 'a');
    set @s = replace(@s, N'ả', 'a');
    set @s = replace(@s, N'ã', 'a');
    set @s = replace(@s, N'ạ', 'a');
    set @s = replace(@s, N'ă', 'a');
    set @s = replace(@s, N'ắ', 'a');
    set @s = replace(@s, N'ằ', 'a');
    set @s = replace(@s, N'ẳ', 'a');
    set @s = replace(@s, N'ẵ', 'a');
    set @s = replace(@s, N'ặ', 'a');
    set @s = replace(@s, N'â', 'a');
    set @s = replace(@s, N'ấ', 'a');
    set @s = replace(@s, N'ầ', 'a');
    set @s = replace(@s, N'ẩ', 'a');
    set @s = replace(@s, N'ẫ', 'a');
    set @s = replace(@s, N'ậ', 'a');

    set @s = replace(@s, N'é', 'e');
    set @s = replace(@s, N'è', 'e');
    set @s = replace(@s, N'ẻ', 'e');
    set @s = replace(@s, N'ẽ', 'e');
    set @s = replace(@s, N'ẹ', 'e');
    set @s = replace(@s, N'ê', 'e');
    set @s = replace(@s, N'ế', 'e');
    set @s = replace(@s, N'ề', 'e');
    set @s = replace(@s, N'ể', 'e');
    set @s = replace(@s, N'ễ', 'e');
    set @s = replace(@s, N'ệ', 'e');

    set @s = replace(@s, N'í', 'i');
    set @s = replace(@s, N'ì', 'i');
    set @s = replace(@s, N'ỉ', 'i');
    set @s = replace(@s, N'ĩ', 'i');
    set @s = replace(@s, N'ị', 'i');

    set @s = replace(@s, N'ó', 'o');
    set @s = replace(@s, N'ò', 'o');
    set @s = replace(@s, N'ỏ', 'o');
    set @s = replace(@s, N'õ', 'o');
    set @s = replace(@s, N'ọ', 'o');
    set @s = replace(@s, N'ô', 'o');
    set @s = replace(@s, N'ố', 'o');
    set @s = replace(@s, N'ồ', 'o');
    set @s = replace(@s, N'ổ', 'o');
    set @s = replace(@s, N'ỗ', 'o');
    set @s = replace(@s, N'ộ', 'o');
    set @s = replace(@s, N'ơ', 'o');
    set @s = replace(@s, N'ớ', 'o');
    set @s = replace(@s, N'ờ', 'o');
    set @s = replace(@s, N'ở', 'o');
    set @s = replace(@s, N'ỡ', 'o');
    set @s = replace(@s, N'ợ', 'o');

    set @s = replace(@s, N'ú', 'u');
    set @s = replace(@s, N'ù', 'u');
    set @s = replace(@s, N'ủ', 'u');
    set @s = replace(@s, N'ũ', 'u');
    set @s = replace(@s, N'ụ', 'u');
    set @s = replace(@s, N'ư', 'u');
    set @s = replace(@s, N'ứ', 'u');
    set @s = replace(@s, N'ừ', 'u');
    set @s = replace(@s, N'ử', 'u');
    set @s = replace(@s, N'ữ', 'u');
    set @s = replace(@s, N'ự', 'u');

    set @s = replace(@s, N'ý', 'y');
    set @s = replace(@s, N'ỳ', 'y');
    set @s = replace(@s, N'ỷ', 'y');
    set @s = replace(@s, N'ỹ', 'y');
    set @s = replace(@s, N'ỵ', 'y');

    set @s = replace(@s, N'đ', 'd');

    -- bỏ khoảng trắng trong họ tên
    set @s = replace(@s, N' ', '');

    return cast(@s as varchar(200));
end;
go

-- cập nhật email theo họ tên cho sinh viên khóa 24
update SINHVIEN
set Email = dbo.BoDauTiengViet(HoTen) + '@gmail.com'
where MaSV like '110124%';
go

-- kiểm tra lại email khóa 24
select MaSV, HoTen, Email, SDT, MaLop
from SINHVIEN
where MaSV like '110124%'
order by MaLop, MaSV;

use QuanLy_LLSV;
go

update LOP
set 
    TenLop = N'Đại học CNTT Khóa 24 Lớp A',
    KhoaHoc = N'2024-2028'
where MaLop = 'DA24TTA';

update LOP
set 
    TenLop = N'Đại học CNTT Khóa 24 Lớp B',
    KhoaHoc = N'2024-2028'
where MaLop = 'DA24TTB';

update LOP
set 
    TenLop = N'Đại học CNTT Khóa 24 Lớp C',
    KhoaHoc = N'2024-2028'
where MaLop = 'DA24TTC';

update LOP
set 
    TenLop = N'Đại học CNTT Khóa 24 Lớp D',
    KhoaHoc = N'2024-2028'
where MaLop = 'DA24TTD';

select MaLop, TenLop, KhoaHoc
from LOP
where MaLop in ('DA24TTA', 'DA24TTB', 'DA24TTC', 'DA24TTD')
order by MaLop;


use QuanLy_LLSV;
go

-- ==========================================
-- TẠO 5 LỚP CÔNG NGHỆ THÔNG TIN KHÓA 25
-- DA25TTA: 30
-- DA25TTB: 31
-- DA25TTC: 32
-- DA25TTD: 33
-- DA25TTE: 34
-- ==========================================

declare @MaNganhCNTT char(10);

select top 1 @MaNganhCNTT = MaNganh
from NGANH
where TenNganh like N'%Công nghệ thông tin%' 
   or TenNganh like N'%CNTT%';

if @MaNganhCNTT is null
begin
    print N'Chưa tìm thấy ngành Công nghệ thông tin trong bảng NGANH';
    return;
end

-- danh sách lớp khóa 25
declare @lop table
(
    MaLop char(10),
    TenLop nvarchar(100),
    KhoaHoc nvarchar(20),
    SoLuong int,
    SoBatDau int
);

insert into @lop (MaLop, TenLop, KhoaHoc, SoLuong, SoBatDau)
values
('DA25TTA', N'Đại học CNTT Khóa 25 Lớp A', N'2025-2029', 30, 1),
('DA25TTB', N'Đại học CNTT Khóa 25 Lớp B', N'2025-2029', 31, 31),
('DA25TTC', N'Đại học CNTT Khóa 25 Lớp C', N'2025-2029', 32, 62),
('DA25TTD', N'Đại học CNTT Khóa 25 Lớp D', N'2025-2029', 33, 94),
('DA25TTE', N'Đại học CNTT Khóa 25 Lớp E', N'2025-2029', 34, 127);

-- thêm hoặc cập nhật lớp
merge LOP as target
using @lop as source
on target.MaLop = source.MaLop
when matched then
    update set
        target.TenLop = source.TenLop,
        target.KhoaHoc = source.KhoaHoc,
        target.MaNganh = @MaNganhCNTT
when not matched then
    insert (MaLop, TenLop, KhoaHoc, MaNganh)
    values (source.MaLop, source.TenLop, source.KhoaHoc, @MaNganhCNTT);

-- tự sinh sinh viên khóa 25
;with so as
(
    select top (200)
        row_number() over (order by object_id) as STT
    from sys.all_objects
),
nguon as
(
    select
        l.MaLop,
        l.SoBatDau + so.STT - 1 as STTToanKhoa,
        so.STT as STTTrongLop
    from @lop l
    join so on so.STT <= l.SoLuong
),
duLieu as
(
    select
        n.MaLop,
        n.STTToanKhoa,
        n.STTTrongLop,

        cast('110125' + right('000' + cast(n.STTToanKhoa as varchar(3)), 3) as char(10)) as MaSV,
        'SBD25' + right('000' + cast(n.STTToanKhoa as varchar(3)), 3) as SoBaoDanh,

        ho.Ho + N' ' + dem.TenDem + N' ' + ten.Ten as HoTen,

        cast(
            ho.HoEmail + dem.TenDemEmail + ten.TenEmail + '@gmail.com'
            as varchar(100)
        ) as Email,

        case when n.STTToanKhoa % 2 = 0 then 0 else 1 end as GioiTinh
    from nguon n

    cross apply
    (
        select
            ((n.STTToanKhoa - 1) % 15) + 1 as HoIndex,
            (((n.STTToanKhoa - 1) / 15) % 8) + 1 as DemIndex,
            (((n.STTToanKhoa - 1) * 7 + ((n.STTToanKhoa - 1) / 120)) % 15) + 1 as TenIndex
    ) idx

    cross apply
    (
        select
            choose(idx.HoIndex,
                N'Nguyễn', N'Trần', N'Lê', N'Phạm', N'Võ',
                N'Huỳnh', N'Đặng', N'Bùi', N'Ngô', N'Hồ',
                N'Lâm', N'Trương', N'Đỗ', N'Mai', N'Châu'
            ) as Ho,

            choose(idx.HoIndex,
                'nguyen', 'tran', 'le', 'pham', 'vo',
                'huynh', 'dang', 'bui', 'ngo', 'ho',
                'lam', 'truong', 'do', 'mai', 'chau'
            ) as HoEmail
    ) ho

    cross apply
    (
        select
            case when n.STTToanKhoa % 2 = 0 then
                choose(idx.DemIndex,
                    N'Văn', N'Minh', N'Quốc', N'Hoàng',
                    N'Thành', N'Thanh', N'Gia', N'Anh'
                )
            else
                choose(idx.DemIndex,
                    N'Thị', N'Ngọc', N'Thanh', N'Mỹ',
                    N'Bảo', N'Kim', N'Phương', N'Khánh'
                )
            end as TenDem,

            case when n.STTToanKhoa % 2 = 0 then
                choose(idx.DemIndex,
                    'van', 'minh', 'quoc', 'hoang',
                    'thanh', 'thanh', 'gia', 'anh'
                )
            else
                choose(idx.DemIndex,
                    'thi', 'ngoc', 'thanh', 'my',
                    'bao', 'kim', 'phuong', 'khanh'
                )
            end as TenDemEmail
    ) dem

    cross apply
    (
        select
            case when n.STTToanKhoa % 2 = 0 then
                choose(idx.TenIndex,
                    N'An', N'Khang', N'Huy', N'Phúc', N'Đạt',
                    N'Bảo', N'Nam', N'Khoa', N'Quân', N'Long',
                    N'Thịnh', N'Triết', N'Tùng', N'Duy', N'Nhật'
                )
            else
                choose(idx.TenIndex,
                    N'Ngọc', N'Thảo', N'Hân', N'Trúc', N'Linh',
                    N'Trâm', N'Tiên', N'Vy', N'Mai', N'Duyên',
                    N'Chi', N'Trang', N'Thư', N'Nhã', N'Tuyền'
                )
            end as Ten,

            case when n.STTToanKhoa % 2 = 0 then
                choose(idx.TenIndex,
                    'an', 'khang', 'huy', 'phuc', 'dat',
                    'bao', 'nam', 'khoa', 'quan', 'long',
                    'thinh', 'triet', 'tung', 'duy', 'nhat'
                )
            else
                choose(idx.TenIndex,
                    'ngoc', 'thao', 'han', 'truc', 'linh',
                    'tram', 'tien', 'vy', 'mai', 'duyen',
                    'chi', 'trang', 'thu', 'nha', 'tuyen'
                )
            end as TenEmail
    ) ten
)

merge SINHVIEN as target
using
(
    select
        MaSV,
        SoBaoDanh,
        HoTen,
        dateadd(day, STTToanKhoa * 4, cast('2006-01-01' as date)) as NgaySinh,
        GioiTinh,

        case STTToanKhoa % 5
            when 0 then N'Trà Vinh'
            when 1 then N'Vĩnh Long'
            when 2 then N'Bến Tre'
            when 3 then N'Cần Thơ'
            else N'Sóc Trăng'
        end as NoiSinh,

        cast('084207' + right('000000' + cast(STTToanKhoa as varchar(6)), 6) as char(12)) as CCCD,
        cast('0935' + right('000000' + cast(STTToanKhoa as varchar(6)), 6) as char(10)) as SDT,
        Email,

        case STTToanKhoa % 5
            when 0 then N'Phường 5, thành phố Trà Vinh, tỉnh Trà Vinh'
            when 1 then N'Phường 1, thành phố Vĩnh Long, tỉnh Vĩnh Long'
            when 2 then N'Xã Phú Hưng, thành phố Bến Tre, tỉnh Bến Tre'
            when 3 then N'Phường Ninh Kiều, thành phố Cần Thơ'
            else N'Phường 2, thành phố Sóc Trăng, tỉnh Sóc Trăng'
        end as DC_ThuongTru,

        N'Ký túc xá Trường Đại học Trà Vinh' as DC_TamTru,

        2025 as NamTotNghiep,
        cast('K25' + right('000' + cast(STTToanKhoa as varchar(3)), 3) as char(10)) as SoTheSV,

        cast(1 as bit) as Doanvien,
        dateadd(day, STTToanKhoa * 3, cast('2021-03-01' as date)) as NgayVaoDoan,
        cast(0 as bit) as Dangvien,
        cast(null as date) as NgayVaoDang,

        MaLop,
        cast('TG00' as char(10)) as MaTonGiao,
        cast('VN' as char(10)) as MaQT,
        cast('DT01' as char(10)) as MaDT,
        cast('TP02' as char(10)) as MaTP,
        cast('KV2' as char(10)) as MaKhuVuc,
        cast('TV' + right('00' + cast((STTToanKhoa % 17) + 1 as varchar(2)), 2) as char(10)) as KyHieuTruong,
        cast('A00' as char(10)) as MaMon,

        20 + (STTToanKhoa % 8) + case when STTToanKhoa % 2 = 0 then 0.5 else 0 end as Diem,
        case when STTToanKhoa % 3 = 0 then 1 else 0.5 end as DiemThuong,
        20 + (STTToanKhoa % 8)
           + case when STTToanKhoa % 2 = 0 then 0.5 else 0 end
           + case when STTToanKhoa % 3 = 0 then 1 else 0.5 end as TongDiem
    from duLieu
) as source
on target.MaSV = source.MaSV

when matched then
    update set
        target.SoBaoDanh = source.SoBaoDanh,
        target.HoTen = source.HoTen,
        target.NgaySinh = source.NgaySinh,
        target.GioiTinh = source.GioiTinh,
        target.NoiSinh = source.NoiSinh,
        target.CCCD = source.CCCD,
        target.SDT = source.SDT,
        target.Email = source.Email,
        target.DC_ThuongTru = source.DC_ThuongTru,
        target.DC_TamTru = source.DC_TamTru,
        target.NamTotNghiep = source.NamTotNghiep,
        target.SoTheSV = source.SoTheSV,
        target.Doanvien = source.Doanvien,
        target.NgayVaoDoan = source.NgayVaoDoan,
        target.Dangvien = source.Dangvien,
        target.NgayVaoDang = source.NgayVaoDang,
        target.MaLop = source.MaLop,
        target.MaTonGiao = source.MaTonGiao,
        target.MaQT = source.MaQT,
        target.MaDT = source.MaDT,
        target.MaTP = source.MaTP,
        target.MaKhuVuc = source.MaKhuVuc,
        target.KyHieuTruong = source.KyHieuTruong,
        target.MaMon = source.MaMon,
        target.Diem = source.Diem,
        target.DiemThuong = source.DiemThuong,
        target.TongDiem = source.TongDiem

when not matched then
    insert
    (
        MaSV, SoBaoDanh, HoTen, NgaySinh, GioiTinh, NoiSinh,
        CCCD, SDT, Email, DC_ThuongTru, DC_TamTru,
        NamTotNghiep, SoTheSV, Doanvien, NgayVaoDoan,
        Dangvien, NgayVaoDang, MaLop, MaTonGiao, MaQT,
        MaDT, MaTP, MaKhuVuc, KyHieuTruong, MaMon,
        Diem, DiemThuong, TongDiem
    )
    values
    (
        source.MaSV, source.SoBaoDanh, source.HoTen, source.NgaySinh, source.GioiTinh, source.NoiSinh,
        source.CCCD, source.SDT, source.Email, source.DC_ThuongTru, source.DC_TamTru,
        source.NamTotNghiep, source.SoTheSV, source.Doanvien, source.NgayVaoDoan,
        source.Dangvien, source.NgayVaoDang, source.MaLop, source.MaTonGiao, source.MaQT,
        source.MaDT, source.MaTP, source.MaKhuVuc, source.KyHieuTruong, source.MaMon,
        source.Diem, source.DiemThuong, source.TongDiem
    );
go

-- kiểm tra số lượng từng lớp khóa 25
select MaLop, count(*) as SoLuong
from SINHVIEN
where MaLop in ('DA25TTA', 'DA25TTB', 'DA25TTC', 'DA25TTD', 'DA25TTE')
group by MaLop
order by MaLop;

-- kiểm tra tổng sinh viên khóa 25
select count(*) as TongSinhVienKhoa25
from SINHVIEN
where MaSV like '110125%';

-- kiểm tra danh sách sinh viên khóa 25
select MaSV, HoTen, Email, SDT, MaLop
from SINHVIEN
where MaSV like '110125%'
order by MaLop, MaSV;

use QuanLy_LLSV;
go

if not exists (select * from sys.tables where name = 'KHENTHUONG')
begin
    create table KHENTHUONG
    (
        MaKT int identity(1,1) primary key,
        MaSV char(10) not null,
        NoiDung nvarchar(255) not null,
        NgayKhenThuong date not null,
        GhiChu nvarchar(255) null,

        constraint FK_KHENTHUONG_SINHVIEN
        foreign key (MaSV) references SINHVIEN(MaSV)
    );
end
go

select * from KHENTHUONG;


use QuanLy_LLSV;
go

if object_id('dbo.KHENTHUONG', 'U') is not null
begin
    drop table dbo.KHENTHUONG;
end
go





use QuanLy_LLSV;
go

-- tạo bảng mới để lưu sinh viên được khen thưởng trên web
if object_id('dbo.KHENTHUONG_SV', 'U') is null
begin
    create table dbo.KHENTHUONG_SV
    (
        MaKT int identity(1,1) primary key,
        MaSV char(10) not null,
        NoiDung nvarchar(255) not null,
        NgayKhenThuong date not null,
        GhiChu nvarchar(255) null
    );
end
go

-- xóa dữ liệu cũ trong bảng khen thưởng web nếu có
delete from dbo.KHENTHUONG_SV;
go

-- thêm 132 sinh viên được khen thưởng
;with ds as
(
    select top (132)
        MaSV,
        row_number() over (order by MaLop, MaSV) as STT
    from dbo.SINHVIEN
    order by MaLop, MaSV
)
insert into dbo.KHENTHUONG_SV (MaSV, NoiDung, NgayKhenThuong, GhiChu)
select
    MaSV,
    case STT % 5
        when 1 then N'Sinh viên 5 tốt'
        when 2 then N'Đoàn viên ưu tú'
        when 3 then N'Học bổng xuất sắc'
        when 4 then N'Học bổng loại giỏi'
        else N'Học và làm theo Bác'
    end as NoiDung,
    dateadd(day, STT * 3, cast('2026-01-10' as date)) as NgayKhenThuong,
    case STT % 5
        when 1 then N'Đạt danh hiệu sinh viên 5 tốt cấp khoa'
        when 2 then N'Có thành tích tốt trong công tác Đoàn và phong trào sinh viên'
        when 3 then N'Đạt học bổng xuất sắc trong học kỳ'
        when 4 then N'Đạt học bổng loại giỏi trong học kỳ'
        else N'Tích cực học tập và làm theo tư tưởng, đạo đức, phong cách Hồ Chí Minh'
    end as GhiChu
from ds;
go

-- kiểm tra tổng số khen thưởng
select count(*) as TongKhenThuong
from dbo.KHENTHUONG_SV;

-- kiểm tra theo từng mục
select NoiDung, count(*) as SoLuong
from dbo.KHENTHUONG_SV
group by NoiDung
order by NoiDung;

-- xem danh sách sinh viên được khen thưởng
select 
    kt.MaKT,
    kt.MaSV,
    sv.HoTen,
    sv.MaLop,
    kt.NoiDung,
    kt.NgayKhenThuong,
    kt.GhiChu
from dbo.KHENTHUONG_SV kt
join dbo.SINHVIEN sv on kt.MaSV = sv.MaSV
order by kt.MaKT;

use QuanLy_LLSV;
go

insert into dbo.KHENTHUONG_SV (MaSV, NoiDung, NgayKhenThuong, GhiChu)
values
('110123201', N'Sinh viên 5 tốt', '2026-06-17', N'Đạt danh hiệu sinh viên 5 tốt cấp khoa'),
('110123305', N'Đoàn viên ưu tú', '2026-06-17', N'Tích cực tham gia công tác Đoàn'),
('110124050', N'Học bổng loại giỏi', '2026-06-17', N'Đạt kết quả học tập loại giỏi');
go

select 
    kt.MaKT,
    kt.MaSV,
    sv.HoTen,
    sv.MaLop,
    kt.NoiDung,
    kt.NgayKhenThuong,
    kt.GhiChu
from dbo.KHENTHUONG_SV kt
join dbo.SINHVIEN sv on kt.MaSV = sv.MaSV
order by kt.MaKT desc;

use QuanLy_LLSV;
go

select 
    MaSV,
    HoTen,
    NgaySinh,
    GioiTinh,
    Email,
    SDT,
    MaLop
from SINHVIEN
where MaLop like 'DA23TT%'
   or MaLop like 'DA24TT%'
   or MaLop like 'DA25TT%'
order by MaLop, MaSV;

use QuanLy_LLSV;
go

select count(*) as TongKhenThuong
from KHENTHUONG_SV;

SELECT MaLop, TenLop, KhoaHoc, MaNganh, MaGV
FROM LOP
WHERE MaLop IN ('DA23TTA', 'DA23TTB', 'DA23TTC', 'DA23TTD')
ORDER BY MaLop;

SELECT MaLop, COUNT(MaSV) AS SiSo
FROM SINHVIEN
WHERE MaLop IN ('DA23TTA', 'DA23TTB', 'DA23TTC', 'DA23TTD')
GROUP BY MaLop
ORDER BY MaLop;

SELECT MaLop, MaSV, HoTen, NgaySinh, GioiTinh, Email, SDT
FROM SINHVIEN
WHERE MaLop IN ('DA23TTA', 'DA23TTB', 'DA23TTC', 'DA23TTD')
ORDER BY MaLop ASC, MaSV ASC;


SELECT MaLop, TenLop, KhoaHoc, MaNganh
FROM LOP
WHERE MaLop LIKE 'DA23TT%' 
   OR MaLop LIKE 'DA24TT%' 
   OR MaLop LIKE 'DA25TT%'
ORDER BY MaLop;

SELECT MaLop, COUNT(MaSV) AS SiSo
FROM SINHVIEN
WHERE MaLop LIKE 'DA23TT%' 
   OR MaLop LIKE 'DA24TT%' 
   OR MaLop LIKE 'DA25TT%'
GROUP BY MaLop
ORDER BY MaLop;

SELECT COUNT(*) AS TongSinhVien
FROM SINHVIEN
WHERE MaLop LIKE 'DA23TT%' 
   OR MaLop LIKE 'DA24TT%' 
   OR MaLop LIKE 'DA25TT%';

   SELECT MaLop, MaSV, HoTen, NgaySinh, GioiTinh, Email, SDT
FROM SINHVIEN
WHERE MaLop LIKE 'DA23TT%' 
   OR MaLop LIKE 'DA24TT%' 
   OR MaLop LIKE 'DA25TT%'
ORDER BY MaLop ASC, MaSV ASC;