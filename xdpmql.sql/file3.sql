-- ============================================================================
-- FILE 3: VIEW, FUNCTION, STORED PROCEDURE VA TRIGGER
-- He thong: Quan ly phong tro cho thue dai ngay (Quy mo 15 phong)
-- ============================================================================

USE QuanLyPhongTro_15Phong;
GO

-- ============================================================================
-- 1. VIEW: Tong hop cong no va tinh trang thanh toan hoa don
-- ============================================================================
CREATE OR ALTER VIEW vw_CongNoHoaDon AS
SELECT 
    hd.maHoaDon,
    hd.ky,
    p.maPhong,
    p.tenPhong,
    kt.hoTen AS tenKhachThue,
    kt.dienThoai,
    hd.tongPhaiThu,
    ISNULL(SUM(tt.soTien), 0) AS daThanhToan,
    (hd.tongPhaiThu - ISNULL(SUM(tt.soTien), 0)) AS conNo,
    hd.hanThanhToan,
    hd.trangThai
FROM HOADON hd
JOIN HOPDONG hdong ON hd.maHD = hdong.maHD
JOIN PHONG p ON hdong.maPhong = p.maPhong
JOIN KHACHTHUE kt ON hdong.maKhach = kt.maKhach
LEFT JOIN THANHTOAN tt ON hd.maHoaDon = tt.maHoaDon AND tt.trangThai = N'Thành công'
GROUP BY hd.maHoaDon, hd.ky, p.maPhong, p.tenPhong, kt.hoTen, kt.dienThoai, hd.tongPhaiThu, hd.hanThanhToan, hd.trangThai;
GO

-- ============================================================================
-- 2. FUNCTION: Tinh tong cong no hien tai cua mot phong
-- ============================================================================
CREATE OR ALTER FUNCTION fn_TinhCongNoTheoPhong (@maPhong VARCHAR(10))
RETURNS DECIMAL(18, 0)
AS
BEGIN
    DECLARE @tongNo DECIMAL(18, 0);
    SELECT @tongNo = ISNULL(SUM(conNo), 0)
    FROM vw_CongNoHoaDon
    WHERE maPhong = @maPhong AND conNo > 0;
    RETURN @tongNo;
END;
GO

-- ============================================================================
-- 3. STORED PROCEDURE: Tu dong tinh va lap hoa don dinh ky (F07)
-- ============================================================================
CREATE OR ALTER PROCEDURE sp_LapHoaDonDinhKy
    @maHoaDon VARCHAR(15),
    @maHD VARCHAR(10),
    @ky VARCHAR(10),
    @tienDichVu DECIMAL(18, 0),
    @phatSinh DECIMAL(18, 0),
    @giamTru DECIMAL(18, 0),
    @hanThanhToan DATE
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @maPhong VARCHAR(10), @tienPhong DECIMAL(18, 0);
    DECLARE @tienDien DECIMAL(18, 0), @tienNuoc DECIMAL(18, 0), @tongPhaiThu DECIMAL(18, 0);

    SELECT @maPhong = maPhong, @tienPhong = giaThue
    FROM HOPDONG
    WHERE maHD = @maHD AND trangThai = N'Đang hiệu lực';

    IF @maPhong IS NULL
    BEGIN
        RAISERROR(N'Hợp đồng không tồn tại hoặc không còn hiệu lực!', 16, 1);
        RETURN;
    END

    SELECT 
        @tienDien = (chiSoDienMoi - chiSoDienCu) * donGiaDien,
        @tienNuoc = (chiSoNuocMoi - chiSoNuocCu) * donGiaNuoc
    FROM CHISODIENNUOC
    WHERE maPhong = @maPhong AND ky = @ky;

    IF @tienDien IS NULL
    BEGIN
        RAISERROR(N'Chưa ghi chỉ số điện nước cho phòng trong kỳ này!', 16, 1);
        RETURN;
    END

    SET @tongPhaiThu = @tienPhong + @tienDien + @tienNuoc + @tienDichVu + @phatSinh - @giamTru;

    INSERT INTO HOADON (maHoaDon, maHD, ky, tienPhong, tienDien, tienNuoc, tienDichVu, phatSinh, giamTru, tongPhaiThu, hanThanhToan, trangThai)
    VALUES (@maHoaDon, @maHD, @ky, @tienPhong, @tienDien, @tienNuoc, @tienDichVu, @phatSinh, @giamTru, @tongPhaiThu, @hanThanhToan, N'Chưa thanh toán');
END;
GO

-- ============================================================================
-- 4. TRIGGER 1: Kiem tra quy mo toi da 15 phong (QT01)
-- ============================================================================
CREATE OR ALTER TRIGGER trg_GioiHan15Phong
ON PHONG
AFTER INSERT
AS
BEGIN
    IF (SELECT COUNT(*) FROM PHONG) > 15
    BEGIN
        RAISERROR(N'QT01: Hệ thống chỉ quản lý tối đa 15 phòng!', 16, 1);
        ROLLBACK TRANSACTION;
    END
END;
GO

-- ============================================================================
-- 5. TRIGGER 2: Kiem tra chong lan hop dong & cap nhat trang thai phong (QT02-QT06)
-- ============================================================================
CREATE OR ALTER TRIGGER trg_KiemTraVaCapNhatHopDong
ON HOPDONG
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    -- Kiem tra chong lan thoi gian hop dong dang hieu luc tren cung phong (QT02, QT03)
    IF EXISTS (
        SELECT 1
        FROM inserted i
        JOIN HOPDONG h ON i.maPhong = h.maPhong
        WHERE h.maHD <> i.maHD
          AND h.trangThai = N'Đang hiệu lực'
          AND i.ngayBatDau <= h.ngayKetThuc
          AND i.ngayKetThuc >= h.ngayBatDau
    )
    BEGIN
        RAISERROR(N'QT02/QT03: Phòng đã có hợp đồng hiệu lực trong khoảng thời gian này!', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END

    -- Cap nhat trang thai phong sang Dang thue & ghi nhat ky (QT06, QT11)
    UPDATE PHONG
    SET trangThai = N'Đang thuê'
    FROM PHONG p
    JOIN inserted i ON p.maPhong = i.maPhong
    WHERE i.trangThai = N'Đang hiệu lực';

    INSERT INTO NHATKY (nguoiThaoTac, hanhDong, doiTuong, chiTiet)
    SELECT 'chutro', N'Tạo hợp đồng mới', i.maHD, N'Thuê phòng ' + i.maPhong
    FROM inserted i;
END;
GO

-- ============================================================================
-- 6. TRIGGER 3: Kiem tra thanh toan khong vuot cong no & cap nhat trang thai hoa don (QT10)
-- ============================================================================
CREATE OR ALTER TRIGGER trg_CapNhatThanhToanHoaDon
ON THANHTOAN
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    -- Kiem tra tong tien thanh toan khong vuot qua tongPhaiThu (QT10)
    IF EXISTS (
        SELECT 1
        FROM HOADON hd
        JOIN (
            SELECT maHoaDon, SUM(soTien) AS tongDaTra
            FROM THANHTOAN
            WHERE maHoaDon IN (SELECT DISTINCT maHoaDon FROM inserted)
              AND trangThai = N'Thành công'
            GROUP BY maHoaDon
        ) t ON hd.maHoaDon = t.maHoaDon
        WHERE t.tongDaTra > hd.tongPhaiThu
    )
    BEGIN
        RAISERROR(N'QT10: Số tiền thanh toán vượt quá tổng tiền phải thu của hóa đơn!', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END

    -- Cap nhat trang thai hoa don
    UPDATE hd
    SET trangThai = CASE
        WHEN ISNULL(t.tongDaTra, 0) >= hd.tongPhaiThu THEN N'Đã thanh toán'
        WHEN ISNULL(t.tongDaTra, 0) > 0 THEN N'Thanh toán một phần'
        ELSE N'Chưa thanh toán'
    END
    FROM HOADON hd
    JOIN (
        SELECT maHoaDon, SUM(soTien) AS tongDaTra
        FROM THANHTOAN
        WHERE maHoaDon IN (SELECT DISTINCT maHoaDon FROM inserted)
          AND trangThai = N'Thành công'
        GROUP BY maHoaDon
    ) t ON hd.maHoaDon = t.maHoaDon;
END;
GO