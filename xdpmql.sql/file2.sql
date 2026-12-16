-- FILE 2: CHEN DU LIEU MAU (DML)
-- He thong: Quan ly phong tro cho thue dai ngay (Quy mo 15 phong)
-- ============================================================================

USE QuanLyPhongTro_15Phong;
GO

-- 1. Du lieu 15 phong tro (P101 - P305)
INSERT INTO PHONG (maPhong, tenPhong, loaiPhong, dienTich, giaNiemYet, trangThai, moTa) VALUES
('P101', N'Phòng 101', N'Phòng đơn tiêu chuẩn', 20, 3000000, N'Đang thuê', N'Tầng 1, có điều hòa, nóng lạnh'),
('P102', N'Phòng 102', N'Phòng có ban công', 25, 3500000, N'Đang thuê', N'Tầng 1, có ban công, điều hòa, kệ bếp'),
('P103', N'Phòng 103', N'Phòng đơn tiêu chuẩn', 20, 3000000, N'Đang thuê', N'Tầng 1, full nội thất cơ bản'),
('P104', N'Phòng 104', N'Phòng khép kín gác xép', 24, 3300000, N'Trống', N'Tầng 1, có gác xép rộng'),
('P105', N'Phòng 105', N'Phòng khép kín gác xép', 24, 3300000, N'Đã đặt', N'Tầng 1, khách đã cọc giữ chỗ'),
('P201', N'Phòng 201', N'Phòng có ban công', 25, 3600000, N'Đang thuê', N'Tầng 2, thoáng mát, ban công hướng Nam'),
('P202', N'Phòng 202', N'Phòng đơn tiêu chuẩn', 22, 3200000, N'Đang thuê', N'Tầng 2, có điều hòa, tủ quần áo'),
('P203', N'Phòng 203', N'Phòng đơn tiêu chuẩn', 22, 3200000, N'Trống', N'Tầng 2, sẵn sàng bàn giao'),
('P204', N'Phòng 204', N'Phòng gia đình nhỏ', 30, 4200000, N'Đang thuê', N'Tầng 2, 1 phòng ngủ riêng, bếp riêng'),
('P205', N'Phòng 205', N'Phòng đơn tiêu chuẩn', 22, 3200000, N'Bảo trì', N'Tầng 2, đang sơn lại tường'),
('P301', N'Phòng 301', N'Phòng có ban công', 25, 3600000, N'Đang thuê', N'Tầng 3, view thoáng, đầy đủ tiện nghi'),
('P302', N'Phòng 302', N'Phòng khép kín gác xép', 24, 3400000, N'Trống', N'Tầng 3, có gác xép và cửa sổ lớn'),
('P303', N'Phòng 303', N'Phòng đơn tiêu chuẩn', 20, 3000000, N'Trống', N'Tầng 3, yên tĩnh'),
('P304', N'Phòng 304', N'Phòng gia đình nhỏ', 30, 4200000, N'Đang thuê', N'Tầng 3, phù hợp ở 2-3 người'),
('P305', N'Phòng 305', N'Phòng đơn tiêu chuẩn', 20, 2900000, N'Ngừng sử dụng', N'Tầng 3, dùng làm kho chứa đồ khu trọ');
GO

-- 2. Du lieu Khach thue
INSERT INTO KHACHTHUE (maKhach, hoTen, cccd, dienThoai, ngaySinh, queQuan, diaChi) VALUES
('KH01', N'Nguyễn Văn Tiến', '038095001234', '0912345678', '1999-05-12', N'Thanh Hóa', N'Thanh Xuân, Hà Nội'),
('KH02', N'Trần Gia Khánh', '001098002345', '0923456789', '2000-08-20', N'Hà Nội', N'Cầu Giấy, Hà Nội'),
('KH03', N'Bùi Đức Trọng', '034097003456', '0934567890', '1998-11-02', N'Thái Bình', N'Đống Đa, Hà Nội'),
('KH04', N'Lê Văn Quân', '036099004567', '0945678901', '2001-02-15', N'Nam Định', N'Hai Bà Trưng, Hà Nội'),
('KH05', N'Phạm Thị Minh Anh', '030199005678', '0956789012', '2001-09-10', N'Hải Dương', N'Thanh Xuân, Hà Nội'),
('KH06', N'Hoàng Quốc Bảo', '024096006789', '0967890123', '1997-04-25', N'Bắc Giang', N'Hoàng Mai, Hà Nội'),
('KH07', N'Đỗ Thu Hà', '035198007890', '0978901234', '2000-12-05', N'Hà Nam', N'Thanh Xuân, Hà Nội'),
('KH08', N'Vũ Hải Nam', '031095008901', '0989012345', '1996-07-18', N'Hải Phòng', N'Ba Đình, Hà Nội');
GO

-- 3. Du lieu Hop dong
INSERT INTO HOPDONG (maHD, maPhong, maKhach, ngayBatDau, ngayKetThuc, giaThue, tienCoc, dieuKhoan, trangThai) VALUES
('HD001', 'P101', 'KH02', '2026-05-01', '2027-04-30', 3000000, 3000000, N'Thanh toán trước ngày 05 hàng tháng', N'Đang hiệu lực'),
('HD002', 'P102', 'KH01', '2026-06-01', '2027-05-31', 3500000, 3500000, N'Thanh toán trước ngày 05 hàng tháng, giữ gìn vệ sinh chung', N'Đang hiệu lực'),
('HD003', 'P103', 'KH03', '2026-07-01', '2027-06-30', 3000000, 3000000, N'Không nuôi thú cưng', N'Đang hiệu lực'),
('HD004', 'P201', 'KH04', '2026-06-15', '2027-06-14', 3600000, 3600000, N'Thanh toán chuyển khoản hoặc tiền mặt', N'Đang hiệu lực'),
('HD005', 'P202', 'KH05', '2026-08-01', '2027-07-31', 3200000, 3200000, N'Báo trước 30 ngày nếu trả phòng sớm', N'Đang hiệu lực'),
('HD006', 'P204', 'KH06', '2026-04-01', '2027-03-31', 4200000, 4200000, N'Hợp đồng thuê dài hạn 12 tháng', N'Đang hiệu lực'),
('HD007', 'P301', 'KH07', '2026-09-01', '2027-08-31', 3600000, 3600000, N'Thanh toán trước ngày 05 hàng tháng', N'Đang hiệu lực'),
('HD008', 'P304', 'KH08', '2026-03-01', '2027-02-28', 4200000, 4200000, N'Hợp đồng thuê gia đình', N'Đang hiệu lực');
GO

-- 4. Du lieu Nguoi o cung
INSERT INTO NGUOIO (maNguoiO, maHD, hoTen, quanHe, cccd, dienThoai) VALUES
('NO01', 'HD002', N'Nguyễn Văn Hùng', N'Em trai', '038203001122', '0911222333'),
('NO02', 'HD006', N'Lê Thị Lan', N'Vợ', '024198002233', '0922333444'),
('NO03', 'HD008', N'Vũ Minh Quân', N'Em trai', '031202003344', '0933444555');
GO

-- 5. Du lieu Dich vu
INSERT INTO DICHVU (maDichVu, tenDichVu, donViTinh, donGia) VALUES
('DV01', N'Dịch vụ rác & vệ sinh chung', N'Phòng/tháng', 50000),
('DV02', N'Internet & Wifi tốc độ cao', N'Phòng/tháng', 100000),
('DV03', N'Gửi xe máy', N'Xe/tháng', 80000);
GO

-- 6. Du lieu Chi so dien nuoc ky 2026-11
INSERT INTO CHISODIENNUOC (maChiSo, maPhong, ky, chiSoDienCu, chiSoDienMoi, donGiaDien, chiSoNuocCu, chiSoNuocMoi, donGiaNuoc, ngayGhi) VALUES
('CS001', 'P101', '2026-11', 1200, 1340, 3500, 310, 320, 15000, '2026-11-30'),
('CS002', 'P102', '2026-11', 1842, 2015, 3500, 425, 438, 15000, '2026-11-30'),
('CS003', 'P103', '2026-11', 980, 1090, 3500, 215, 224, 15000, '2026-11-30'),
('CS004', 'P201', '2026-11', 1510, 1660, 3500, 380, 392, 15000, '2026-11-30');
GO

-- 7. Du lieu Hoa don ky 2026-11
INSERT INTO HOADON (maHoaDon, maHD, ky, tienPhong, tienDien, tienNuoc, tienDichVu, phatSinh, giamTru, tongPhaiThu, hanThanhToan, trangThai) VALUES
('HD-202611-P101', 'HD001', '2026-11', 3000000, 490000, 150000, 150000, 0, 0, 3790000, '2026-12-05', N'Đã thanh toán'),
('HD-202611-P102', 'HD002', '2026-11', 3500000, 605500, 195000, 150000, 0, 100000, 4350500, '2026-12-05', N'Thanh toán một phần'),
('HD-202611-P103', 'HD003', '2026-11', 3000000, 385000, 135000, 150000, 0, 0, 3670000, '2026-12-05', N'Chưa thanh toán');
GO

-- 8. Du lieu Thanh toan
INSERT INTO THANHTOAN (maThanhToan, maHoaDon, soTien, ngayThanhToan, phuongThuc, trangThai) VALUES
('TT001', 'HD-202611-P101', 3790000, '2026-12-03', N'Chuyển khoản', N'Thành công'),
('TT002', 'HD-202611-P102', 3000000, '2026-12-04', N'Chuyển khoản', N'Thành công');
GO

-- 9. Du lieu Su co & Chi phi van hanh
INSERT INTO SUCO (maSuCo, maPhong, noiDung, ngayBao, mucDo, trangThai, chiPhi) VALUES
('SC001', 'P102', N'Sửa chữa vòi nước bồn rửa bị rò rỉ', '2026-11-20', N'Trung bình', N'Hoàn thành', 150000),
('SC002', 'P205', N'Sơn lại tường và chống thấm trần', '2026-12-01', N'Cao', N'Đang xử lý', 1200000);
GO

INSERT INTO CHIPHI (maChiPhi, loaiChiPhi, soTien, ngayPhatSinh, noiDung, chungTu) VALUES
('CP001', N'Internet tổng', 650000, '2026-11-25', N'Cước Internet cáp quang toàn khu trọ tháng 11/2026', 'HD-VNPT-1126'),
('CP002', N'Vệ sinh & Rác', 450000, '2026-11-28', N'Phí thu gom rác sinh hoạt 15 phòng tháng 11/2026', 'PT-RC-1126');
GO

-- 10. Du lieu Tai khoan
INSERT INTO TAIKHOAN (tenDangNhap, matKhauMaHoa, vaiTro, trangThai) VALUES
('admin', 'e10adc3949ba59abbe56e057f20f883e', N'Admin', N'Hoạt động'),
('chutro', 'e10adc3949ba59abbe56e057f20f883e', N'Quản lý', N'Hoạt động'),
('khach_p102', 'e10adc3949ba59abbe56e057f20f883e', N'Khách thuê', N'Hoạt động');
GO