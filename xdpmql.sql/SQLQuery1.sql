-- ============================================================================
-- FILE 1: TAO LAP CAU TRUC CSDL (DDL)
-- He thong: Quan ly phong tro cho thue dai ngay (Quy mo 15 phong)
-- ============================================================================

CREATE DATABASE QuanLyPhongTro_15Phong;
GO

USE QuanLyPhongTro_15Phong;
GO

-- 1. Bang PHONG (QT01: Toi da 15 phong, ma phong duy nhat)
CREATE TABLE PHONG (
    maPhong VARCHAR(10) PRIMARY KEY,
    tenPhong NVARCHAR(50) NOT NULL,
    loaiPhong NVARCHAR(50) NOT NULL,
    dienTich FLOAT CHECK (dienTich > 0),
    giaNiemYet DECIMAL(18, 0) NOT NULL CHECK (giaNiemYet >= 0),
    trangThai NVARCHAR(30) NOT NULL DEFAULT N'Trống'
        CHECK (trangThai IN (N'Trống', N'Đang thuê', N'Đã đặt', N'Bảo trì', N'Ngừng sử dụng')),
    moTa NVARCHAR(255)
);
GO

-- 2. Bang KHACHTHUE
CREATE TABLE KHACHTHUE (
    maKhach VARCHAR(10) PRIMARY KEY,
    hoTen NVARCHAR(100) NOT NULL,
    cccd VARCHAR(12) NOT NULL UNIQUE,
    dienThoai VARCHAR(15) NOT NULL,
    ngaySinh DATE,
    queQuan NVARCHAR(150),
    diaChi NVARCHAR(255)
);
GO

-- 3. Bang HOPDONG (QT04: Ngay bat dau, gia thue, tien coc, khach thue)
CREATE TABLE HOPDONG (
    maHD VARCHAR(10) PRIMARY KEY,
    maPhong VARCHAR(10) NOT NULL,
    maKhach VARCHAR(10) NOT NULL,
    ngayBatDau DATE NOT NULL,
    ngayKetThuc DATE NOT NULL,
    giaThue DECIMAL(18, 0) NOT NULL CHECK (giaThue >= 0),
    tienCoc DECIMAL(18, 0) NOT NULL CHECK (tienCoc >= 0),
    dieuKhoan NVARCHAR(500),
    trangThai NVARCHAR(30) NOT NULL DEFAULT N'Đang hiệu lực'
        CHECK (trangThai IN (N'Đang hiệu lực', N'Đã kết thúc', N'Đã hủy')),
    CONSTRAINT FK_HopDong_Phong FOREIGN KEY (maPhong) REFERENCES PHONG(maPhong),
    CONSTRAINT FK_HopDong_KhachThue FOREIGN KEY (maKhach) REFERENCES KHACHTHUE(maKhach),
    CONSTRAINT CK_HopDong_Ngay CHECK (ngayKetThuc >= ngayBatDau)
);
GO

-- 4. Bang NGUOIO (Nguoi o cung trong hop dong)
CREATE TABLE NGUOIO (
    maNguoiO VARCHAR(10) PRIMARY KEY,
    maHD VARCHAR(10) NOT NULL,
    hoTen NVARCHAR(100) NOT NULL,
    quanHe NVARCHAR(50),
    cccd VARCHAR(12),
    dienThoai VARCHAR(15),
    CONSTRAINT FK_NguoiO_HopDong FOREIGN KEY (maHD) REFERENCES HOPDONG(maHD)
);
GO

-- 5. Bang CHISODIENNUOC (QT07: Chi so moi >= chi so cu)
CREATE TABLE CHISODIENNUOC (
    maChiSo VARCHAR(10) PRIMARY KEY,
    maPhong VARCHAR(10) NOT NULL,
    ky VARCHAR(10) NOT NULL, -- Dinh dang YYYY-MM (VD: 2026-11)
    chiSoDienCu INT NOT NULL CHECK (chiSoDienCu >= 0),
    chiSoDienMoi INT NOT NULL,
    donGiaDien DECIMAL(18, 0) NOT NULL CHECK (donGiaDien >= 0),
    chiSoNuocCu INT NOT NULL CHECK (chiSoNuocCu >= 0),
    chiSoNuocMoi INT NOT NULL,
    donGiaNuoc DECIMAL(18, 0) NOT NULL CHECK (donGiaNuoc >= 0),
    ngayGhi DATE NOT NULL DEFAULT GETDATE(),
    CONSTRAINT FK_ChiSo_Phong FOREIGN KEY (maPhong) REFERENCES PHONG(maPhong),
    CONSTRAINT UQ_ChiSo_Phong_Ky UNIQUE (maPhong, ky),
    CONSTRAINT CK_ChiSo_Dien CHECK (chiSoDienMoi >= chiSoDienCu),
    CONSTRAINT CK_ChiSo_Nuoc CHECK (chiSoNuocMoi >= chiSoNuocCu)
);
GO

-- 6. Bang DICHVU
CREATE TABLE DICHVU (
    maDichVu VARCHAR(10) PRIMARY KEY,
    tenDichVu NVARCHAR(100) NOT NULL,
    donViTinh NVARCHAR(30) NOT NULL,
    donGia DECIMAL(18, 0) NOT NULL CHECK (donGia >= 0)
);
GO

-- 7. Bang HOADON (QT08: Moi ky thanh toan cua 1 hop dong chi lap 1 hoa don chinh)
CREATE TABLE HOADON (
    maHoaDon VARCHAR(15) PRIMARY KEY,
    maHD VARCHAR(10) NOT NULL,
    ky VARCHAR(10) NOT NULL,
    tienPhong DECIMAL(18, 0) NOT NULL DEFAULT 0,
    tienDien DECIMAL(18, 0) NOT NULL DEFAULT 0,
    tienNuoc DECIMAL(18, 0) NOT NULL DEFAULT 0,
    tienDichVu DECIMAL(18, 0) NOT NULL DEFAULT 0,
    phatSinh DECIMAL(18, 0) NOT NULL DEFAULT 0,
    giamTru DECIMAL(18, 0) NOT NULL DEFAULT 0,
    tongPhaiThu DECIMAL(18, 0) NOT NULL DEFAULT 0,
    hanThanhToan DATE NOT NULL,
    trangThai NVARCHAR(30) NOT NULL DEFAULT N'Chưa thanh toán'
        CHECK (trangThai IN (N'Chưa thanh toán', N'Thanh toán một phần', N'Đã thanh toán')),
    CONSTRAINT FK_HoaDon_HopDong FOREIGN KEY (maHD) REFERENCES HOPDONG(maHD),
    CONSTRAINT UQ_HoaDon_HD_Ky UNIQUE (maHD, ky)
);
GO

-- 8. Bang THANHTOAN (QT09: Luu ngay, so tien va phuong thuc)
CREATE TABLE THANHTOAN (
    maThanhToan VARCHAR(15) PRIMARY KEY,
    maHoaDon VARCHAR(15) NOT NULL,
    soTien DECIMAL(18, 0) NOT NULL CHECK (soTien > 0),
    ngayThanhToan DATE NOT NULL DEFAULT GETDATE(),
    phuongThuc NVARCHAR(50) NOT NULL,
    trangThai NVARCHAR(30) NOT NULL DEFAULT N'Thành công',
    CONSTRAINT FK_ThanhToan_HoaDon FOREIGN KEY (maHoaDon) REFERENCES HOADON(maHoaDon)
);
GO

-- 9. Bang SUCO (QT12: Theo doi trang thai va chi phi sua chua)
CREATE TABLE SUCO (
    maSuCo VARCHAR(10) PRIMARY KEY,
    maPhong VARCHAR(10) NOT NULL,
    noiDung NVARCHAR(255) NOT NULL,
    ngayBao DATE NOT NULL DEFAULT GETDATE(),
    mucDo NVARCHAR(30) NOT NULL DEFAULT N'Trung bình'
        CHECK (mucDo IN (N'Thấp', N'Trung bình', N'Cao', N'Khẩn cấp')),
    trangThai NVARCHAR(30) NOT NULL DEFAULT N'Mới tiếp nhận'
        CHECK (trangThai IN (N'Mới tiếp nhận', N'Đang xử lý', N'Hoàn thành')),
    chiPhi DECIMAL(18, 0) NOT NULL DEFAULT 0 CHECK (chiPhi >= 0),
    CONSTRAINT FK_SuCo_Phong FOREIGN KEY (maPhong) REFERENCES PHONG(maPhong)
);
GO

-- 10. Bang CHIPHI (Chi phi van hanh khu tro)
CREATE TABLE CHIPHI (
    maChiPhi VARCHAR(10) PRIMARY KEY,
    loaiChiPhi NVARCHAR(50) NOT NULL,
    soTien DECIMAL(18, 0) NOT NULL CHECK (soTien >= 0),
    ngayPhatSinh DATE NOT NULL DEFAULT GETDATE(),
    noiDung NVARCHAR(255),
    chungTu VARCHAR(100)
);
GO

-- 11. Bang TAIKHOAN
CREATE TABLE TAIKHOAN (
    tenDangNhap VARCHAR(50) PRIMARY KEY,
    matKhauMaHoa VARCHAR(255) NOT NULL,
    vaiTro NVARCHAR(30) NOT NULL CHECK (vaiTro IN (N'Quản lý', N'Khách thuê', N'Admin')),
    trangThai NVARCHAR(30) NOT NULL DEFAULT N'Hoạt động'
);
GO

-- 12. Bang NHATKY (QT11: Luu lich su thay doi quan trong)
CREATE TABLE NHATKY (
    maNhatKy INT IDENTITY(1,1) PRIMARY KEY,
    nguoiThaoTac VARCHAR(50) NOT NULL,
    hanhDong NVARCHAR(100) NOT NULL,
    doiTuong NVARCHAR(100) NOT NULL,
    chiTiet NVARCHAR(500),
    thoiDiem DATETIME NOT NULL DEFAULT GETDATE()
);
GO