-- TẠO CƠ SỞ DỮ LIỆU
CREATE DATABASE ShoppingDB;
GO

USE ShoppingDB;
GO

-- ===================================
-- TẠO CÁC BẢNG
-- ===================================

-- Bảng Loại sản phẩm
CREATE TABLE tbl_Loai (
    MaLoai INT PRIMARY KEY,
    TenLoai NVARCHAR(50)
);

-- Bảng Nhà sản xuất
CREATE TABLE tbl_NhaSanXuat (
    MaNSX INT PRIMARY KEY,
    TenNSX NVARCHAR(50)
);

-- Bảng Khách hàng
CREATE TABLE tbl_KhachHang (
    MaKhachHang INT PRIMARY KEY,
    TenKhachHang NVARCHAR(50),
    SoDienThoai NCHAR(10),
    MatKhau NVARCHAR(50)
);

-- Bảng Sản phẩm
CREATE TABLE tbl_SanPham (
    MaSanPham INT PRIMARY KEY,
    TenSP NVARCHAR(50),
    MaL INT,
    MaSX INT,
    Gia DECIMAL(18, 0),
    GhiChu NVARCHAR(150),
    Hinh NVARCHAR(150),
    FOREIGN KEY (MaL) REFERENCES tbl_Loai(MaLoai),
    FOREIGN KEY (MaSX) REFERENCES tbl_NhaSanXuat(MaNSX)
);

-- Bảng Hóa đơn
CREATE TABLE tbl_HoaDon (
    MaHoaDon INT PRIMARY KEY,
    NgayTao DATETIME,
    MaKH INT,
    FOREIGN KEY (MaKH) REFERENCES tbl_KhachHang(MaKhachHang)
);

-- Bảng Chi tiết hóa đơn
CREATE TABLE tbl_ChiTiet (
    MaHD INT,
    MaSP INT,
    SoLuong INT,
    PRIMARY KEY (MaHD, MaSP),
    FOREIGN KEY (MaHD) REFERENCES tbl_HoaDon(MaHoaDon),
    FOREIGN KEY (MaSP) REFERENCES tbl_SanPham(MaSanPham)
);

-- ===================================
-- THÊM DỮ LIỆU MẪU
-- ===================================

-- Thêm Loại sản phẩm
INSERT INTO tbl_Loai (MaLoai, TenLoai) VALUES 
(1, N'Sach giao khoa'),
(2, N'Ngoai ngu'),
(3, N'Tin hoc');

-- Thêm Nhà sản xuất
INSERT INTO tbl_NhaSanXuat (MaNSX, TenNSX) VALUES 
(1, N'Phuong Nam'),
(2, N'Kim Dong');

-- Thêm Khách hàng
INSERT INTO tbl_KhachHang (MaKhachHang, TenKhachHang, SoDienThoai, MatKhau) VALUES 
(1, N'Nguyen Van A', N'0923451656', N'123456'),
(2, N'Le Thi Kim C', N'0923607050', N'123456');

-- Thêm Sản phẩm
INSERT INTO tbl_SanPham (MaSanPham, TenSP, MaL, MaSX, Gia, GhiChu, Hinh) VALUES 
(1, N'Toan 1', 1, 2, 15000, N'Sách giáo khoa lớp 1', N'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRpOlBz1o7vg5nzyUQbNjAR0UXQVqx0-9CXKg&s'),
(2, N'Tieng Viet 1', 1, 2, 17000, N'Sách giáo khoa lớp 1', N'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRpOlBz1o7vg5nzyUQbNjAR0UXQVqx0-9CXKg&s'),
(3, N'Luyen thi IELTS 6.0', 2, 1, 80000, N'Sách luyện thi IELTS 6.0', N'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRpOlBz1o7vg5nzyUQbNjAR0UXQVqx0-9CXKg&s')

-- ===================================
-- TẠO STORED PROCEDURES
-- ===================================

-- Lấy danh sách loại sản phẩm
GO
CREATE PROCEDURE Pro_DanhSachLoaiSanPham
AS
BEGIN
    SELECT MaLoai AS MaL, TenLoai AS TenL 
    FROM tbl_Loai;
END;
GO

-- Lọc sản phẩm theo loại
CREATE PROCEDURE Pro_LocDanhSachSanPhamTheoLoai
    @MaLoai INT
AS
BEGIN
    SELECT * 
    FROM tbl_SanPham 
    WHERE MaL = @MaLoai;
END;
GO

Drop table tbl_KhachHang
Drop table tbl_Loai
Drop table tbl_SanPham
Drop table tbl_NhaSanXuat

