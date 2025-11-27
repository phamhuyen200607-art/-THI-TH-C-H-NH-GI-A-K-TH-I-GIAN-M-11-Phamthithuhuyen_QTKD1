Create database QuanLyGiaoDoAn;
Use QuanLyGiaoDoAn;
Create table KhachHang(
   MaKH VARCHAR(10) primary key,
   HoTen VARCHAR(100) not null ,
   Email VARCHAR(100) unique,
   SoDienThoai VARCHAR(15)
);
Create table MonAn(
   MaMon VARCHAR(10) primary key,
   TenMon VARCHAR(100) NOT NULL,
   LoaiMon ENUM('DoAn','DoUong','TrangMieng'),
   GiaTien DECIMAL(10, 2)
);
Create table DonHang(
   MaKH VARCHAR(10), 
   MaMon VARCHAR(10), 
   NgayDat DATE,
   TongTien DECIMAL(10, 2),
   primary key(MaKH,MaMon),
   FOREIGN KEY (MaKH) REFERENCES KhachHang(MaKH),
   FOREIGN KEY (MaMon) REFERENCES MonAn(MaMon)
);
-- PHẦN 2: THAO TÁC DỮ LIỆU
-- Câu 2: Thêm dữ liệu
    INSERT INTO KhachHang VALUES
       ('KH01', 'Nguyen Van Tuan', 'tuan.nguyen@email.com', '0901111111'),
      ('KH02', 'Tran Thi Huong', 'huong.tran@email.com', '0902222222'),
      ('KH03', 'Le Van Binh', 'binh.le@email.com', '0903333333'),
	 ('KH04', 'Pham Thi Duyen', 'duyen.pham@email.com', '0904444444'),
      ('KH05', 'Hoang Van Nam', 'nam.hoang@email.com', '0905555555');
INSERT INTO MonAN VALUES
    ('M01', 'Pho Bo', 'DoAn', 50.00),
     ('M02', 'Tra Sua Tran Chau', 'DoUong', 30.00),
     ('M03', 'Banh Flan', 'TrangMieng', 15.00);
INSERT INTO DonHang VALUES
	('KH01', 'M01', '2023-11-01', 2, 100.00),
    ('KH01', 'M02', '2023-11-01', 1, 30.00),
    ('KH02', 'M01', '2023-11-02', 1, 50.00),
    ('KH03', 'M02', '2023-11-03', 5, 150.00),
    ('KH03', 'M03', '2023-11-03', 2, 30.00),
    ('KH04', 'M01', '2023-11-05', 1, 50.00),
    ('KH05', 'M02', '2023-11-10', 3, 90.00);

-- Câu 3: Cập nhật dữ liệu
-- 1.Cập nhật giá tiền (GiaTien) của món 'M01' thành 55.00.
       Update Giatien
       set MonAn = 55.00
       where MaMon = 'M01';
-- Sửa số lượng (SoLuong) trong đơn hàng của khách 'KH03' đặt món 'M02' thành 6 và cập nhật lại TongTien tương ứng thành 180.00.
        Update DonHang
        set  TongTien = 180.00 
        where  MaKH = 'KH03' and MaMon = 'M02' = 6 ;
-- Hủy đơn đặt món 'M03' của khách hàng 'KH03'.
        Delete from MonAn
        where  MaMon ='M03'and  MaKH = 'KH03' ;
-- PHẦN 3: TRUY VẤN DỮ LIỆU
-- Câu 4: Truy vấn cơ bả
-- 1.Lấy danh sách các món ăn (MaMon, TenMon, GiaTien) thuộc loại 'DoAn'.
       Select MaMon, TenMon, GiaTien
       From  MonAn
       where  LoaiMon = 'DoAn';
-- 2.Lấy danh sách các khách hàng (HoTen, Email) có địa chỉ email kết thúc bằng '@email.com'.
        Select HoTen, Email
        From KhachHang
        where email like '%@email.com';
-- 3.Lấy danh sách các đơn hàng (MaKH, MaMon, TongTien) có tổng tiền lớn hơn hoặc bằng 100.00.
       Select MaKH, MaMon, TongTien
       From DonHang
       where TongTien >= 100.00;
-- 4.Tìm kiếm các món ăn có TenMon chứa chữ "Sua".
	 select *
	 From MonAn
     where TenMon like "%Sua%";
-- 5.Lấy danh sách đơn hàng, sắp xếp theo NgayDat giảm dần.
     select *
	 From DonHang
	 Order by NgayDat desc;
-- 6.Lấy ra thông tin của 1 khách hàng đầu tiên trong danh sách.
      select *
	  From KhachHang
      limit 1;
-- Câu 5: Truy vấn nâng cao
-- 1.Thống kê tổng doanh thu thu được từ mỗi món ăn (MaMon) dựa trên bảng DonHang.
      select MaMon, SUM(TongTien) AS TotalDonHang
      from  DonHang
      group by Mamon;
 

    


     

    

