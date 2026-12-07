CREATE FUNCTION pg_temp.trong_thang(f double precision) RETURNS timestamp LANGUAGE sql AS $$
    SELECT date_trunc('month', localtimestamp) + (localtimestamp - date_trunc('month', localtimestamp)) * f
$$;

CREATE FUNCTION pg_temp.thang_truoc(n integer, ngay double precision) RETURNS timestamp LANGUAGE sql AS $$
    SELECT date_trunc('month', localtimestamp) - n * interval '1 month' + ngay * interval '1 day'
$$;

CREATE FUNCTION pg_temp.ten_khach(g integer) RETURNS text LANGUAGE sql AS $$
    SELECT (ARRAY['Nguyễn', 'Trần', 'Lê', 'Phạm', 'Hoàng', 'Vũ', 'Đặng', 'Bùi', 'Ngô', 'Đỗ'])[g % 10 + 1]
        || ' ' || (ARRAY['Văn', 'Thị', 'Minh', 'Quốc', 'Thu', 'Đức'])[g % 6 + 1]
        || ' ' || (ARRAY['An', 'Bảo', 'Chi', 'Duy', 'Giang', 'Hiếu', 'Khoa', 'Linh', 'Mạnh', 'Ngân', 'Phúc', 'Quyên',
                         'Sơn', 'Tâm', 'Uyên', 'Vinh', 'Xuân', 'Yến', 'Hùng', 'Lan', 'Thảo', 'Trung', 'Hưng',
                         'Nhung', 'Tú'])[g % 25 + 1]
$$;

CREATE FUNCTION pg_temp.them_khach(dau integer, so integer, dien_thoai text, bien_so text) RETURNS void LANGUAGE sql AS $$
    INSERT INTO tblUser (userID, username, password, fullname, phone, email)
    SELECT dau + g, dien_thoai || lpad(g::text, 3, '0'), '', pg_temp.ten_khach(dau + g),
           dien_thoai || lpad(g::text, 3, '0'), 'khach' || (dau + g) || '@gmail.com'
    FROM generate_series(1, so) g;

    INSERT INTO tblCustomer (userID, address)
    SELECT dau + g, (ARRAY['Cầu Giấy', 'Đống Đa', 'Thanh Xuân', 'Hoàng Mai', 'Long Biên', 'Hà Đông'])[g % 6 + 1] || ', Hà Nội'
    FROM generate_series(1, so) g;

    INSERT INTO tblCar (carID, customerID, licensePlate, brand, model, year)
    SELECT dau + g, dau + g, bien_so || lpad(g::text, 5, '0'),
           (ARRAY['Toyota', 'Hyundai', 'Kia', 'Mazda', 'Honda', 'Ford', 'VinFast'])[g % 7 + 1],
           (ARRAY['Vios', 'Accent', 'Morning', 'CX-5', 'City', 'Ranger', 'VF 5'])[g % 7 + 1],
           2014 + g % 11
    FROM generate_series(1, so) g;
$$;

INSERT INTO tblUser (userID, username, password, fullname, phone, email) VALUES
    (101, 'nv004', '123a123@', 'Trần Văn Long', '0902000004', 'long@gara.vn'),
    (102, 'nv005', '123a123@', 'Lê Hoàng Nam', '0902000005', 'nam@gara.vn'),
    (103, 'nv006', '123a123@', 'Đỗ Minh Tuấn', '0902000006', 'tuan@gara.vn'),
    (104, 'nv007', '123a123@', 'Vũ Thị Hạnh', '0902000007', 'hanh@gara.vn'),
    (111, '0912000111', '', 'Nguyễn Thị Hoa', '0912000111', 'hoa@gmail.com'),
    (112, '0912000112', '', 'Trần Văn Bình', '0912000112', 'binh@gmail.com'),
    (113, '0912000113', '', 'Lê Văn Cường', '0912000113', 'cuong@gmail.com'),
    (114, '0912000114', '', 'Phạm Thị Dung', '0912000114', 'dung@gmail.com'),
    (115, '0912000115', '', 'Hoàng Văn Em', '0912000115', 'em@gmail.com'),
    (116, '0912000116', '', 'Vũ Thị Giang', '0912000116', 'giang@gmail.com'),
    (117, '0912000117', '', 'Đặng Văn Hải', '0912000117', 'hai@gmail.com'),
    (118, '0912000118', '', 'Bùi Thị Khánh', '0912000118', 'khanh@gmail.com'),
    (119, '0912000119', '', 'Ngô Văn Lâm', '0912000119', 'lam@gmail.com'),
    (120, '0912000120', '', 'Đỗ Thị Minh', '0912000120', 'minh@gmail.com'),
    (121, '0912000121', '', 'Phan Văn Nghĩa', '0912000121', 'nghia@gmail.com'),
    (122, '0912000122', '', 'Lý Thị Oanh', '0912000122', 'oanh@gmail.com');

INSERT INTO tblStaff (userID, employeeCode, specialization, bankAccount) VALUES
    (101, 'NV004', 'Điện và điều hòa ô tô', '0451000123456'),
    (102, 'NV005', 'Bảo dưỡng định kỳ', '1903456789012'),
    (103, 'NV006', 'Sơn và làm đồng', ''),
    (104, 'NV007', 'Chăm sóc và vệ sinh xe', '0011002233445');

INSERT INTO tblUser (userID, username, password, fullname, phone, email) VALUES
    (241, 'nv008', '123a123@', 'Phạm Quốc Bảo', '0902000008', 'bao@gara.vn'),
    (242, 'nv009', '123a123@', 'Trịnh Văn Cảnh', '0902000009', 'canh@gara.vn'),
    (243, 'nv010', '123a123@', 'Lương Thị Diệu', '0902000010', 'dieu@gara.vn'),
    (244, 'nv011', '123a123@', 'Hồ Văn Định', '0902000011', 'dinh@gara.vn'),
    (245, 'nv012', '123a123@', 'Tạ Minh Đức', '0902000012', 'duc@gara.vn'),
    (246, 'nv013', '123a123@', 'Cao Thị Hương', '0902000013', 'huong@gara.vn'),
    (247, 'nv014', '123a123@', 'Kiều Văn Khải', '0902000014', 'khai@gara.vn'),
    (248, 'nv015', '123a123@', 'La Thị Loan', '0902000015', 'loan@gara.vn');

INSERT INTO tblStaff (userID, employeeCode, specialization, bankAccount) VALUES
    (241, 'NV008', 'Sửa chữa động cơ', '0332211445566'),
    (242, 'NV009', 'Điện và điều hòa ô tô', '1020304050607'),
    (243, 'NV010', 'Chăm sóc và vệ sinh xe', '2233445566778'),
    (244, 'NV011', 'Lốp và cân chỉnh', '3344556677889'),
    (245, 'NV012', 'Sơn và làm đồng', '4455667788990'),
    (246, 'NV013', 'Bảo dưỡng định kỳ', '5566778899001'),
    (247, 'NV014', 'Gầm và hệ thống treo', ''),
    (248, 'NV015', 'Kiểm tra tổng quát', '6677889900112');

INSERT INTO tblCustomer (userID, address) VALUES
    (111, 'Đống Đa, Hà Nội'),
    (112, 'Hai Bà Trưng, Hà Nội'),
    (113, 'Hoàng Mai, Hà Nội'),
    (114, 'Tây Hồ, Hà Nội'),
    (115, 'Nam Từ Liêm, Hà Nội'),
    (116, 'Bắc Từ Liêm, Hà Nội'),
    (117, 'Gia Lâm, Hà Nội'),
    (118, 'Hà Đông, Hà Nội'),
    (119, 'Thanh Trì, Hà Nội'),
    (120, 'Ba Đình, Hà Nội'),
    (121, 'Hoàn Kiếm, Hà Nội'),
    (122, 'Long Biên, Hà Nội');

INSERT INTO tblCar (carID, customerID, licensePlate, brand, model, year) VALUES
    (101, 111, '30E-11111', 'Hyundai', 'Accent', 2020),
    (102, 112, '30F-22222', 'Kia', 'Seltos', 2022),
    (103, 112, '29A-33333', 'Toyota', 'Innova', 2017),
    (104, 113, '30H-44444', 'Mitsubishi', 'Xpander', 2021),
    (105, 114, '30K-55555', 'VinFast', 'VF 8', 2023),
    (106, 115, '29B-66666', 'Honda', 'CR-V', 2019),
    (107, 116, '30L-77777', 'Mazda', '3', 2018),
    (108, 117, '29C-88888', 'Ford', 'Everest', 2020),
    (109, 117, '29C-88899', 'Ford', 'Transit', 2016),
    (110, 118, '30M-99999', 'Toyota', 'Corolla Cross', 2022),
    (111, 119, '30N-12121', 'Suzuki', 'XL7', 2021),
    (112, 120, '30P-23232', 'Hyundai', 'Tucson', 2021),
    (113, 121, '30S-34343', 'Kia', 'K3', 2019),
    (114, 122, '30T-45454', 'Honda', 'Civic', 2020);

INSERT INTO tblService (serviceID, name, price, laborContent) VALUES
    (8, 'Thay lọc gió điều hòa', 150000, 0.5),
    (9, 'Nạp gas điều hòa', 600000, 1.5),
    (10, 'Kiểm tra hệ thống điện', 300000, 1.0),
    (11, 'Thay ắc quy', 200000, 0.5),
    (12, 'Sơn dặm vết xước', 1200000, 3.0),
    (13, 'Rửa xe và vệ sinh nội thất', 250000, 1.0),
    (14, 'Đảo lốp và cân bằng động', 350000, 1.5),
    (15, 'Thay dầu hộp số', 450000, 1.0);

INSERT INTO tblComponent (componentID, name, price, inventoryQty) VALUES
    (7, 'Lọc gió điều hòa Denso', 320000, 20),
    (8, 'Gas điều hòa R134a', 450000, 12),
    (9, 'Ắc quy Varta 70Ah', 2300000, 5),
    (10, 'Dầu hộp số ATF 1L', 260000, 30),
    (11, 'Bugi Denso Iridium', 280000, 40),
    (12, 'Gạt mưa Bosch', 350000, 3),
    (13, 'Sơn dặm màu bạc', 550000, 7),
    (14, 'Nước làm mát Prestone 4L', 420000, 0);

INSERT INTO tblSlot (slotID, location, status) VALUES
    (5, 'Khoang B3', 'Trống'),
    (6, 'Khoang C1', 'Trống'),
    (7, 'Khoang C2', 'Đang sử dụng'),
    (8, 'Khoang C3', 'Trống');

INSERT INTO tblSlot (slotID, location, status)
SELECT g, 'Khoang ' || chr(68 + (g - 9) / 4) || ((g - 9) % 4 + 1), 'Trống'
FROM generate_series(9, 20) g;

INSERT INTO tblAppointment (appointmentID, customerID, time, status) VALUES
    (101, 111, date_trunc('day', localtimestamp) + interval '9 hours', 'Đã xác nhận'),
    (102, 112, date_trunc('day', localtimestamp) + interval '10 hours 30 minutes', 'Đã xác nhận'),
    (103, 113, date_trunc('day', localtimestamp) + interval '14 hours', 'Đã xác nhận'),
    (104, 114, date_trunc('day', localtimestamp) + interval '1 day 8 hours 30 minutes', 'Đã xác nhận'),
    (105, 115, date_trunc('day', localtimestamp) + interval '1 day 15 hours', 'Đã xác nhận'),
    (106, 116, localtimestamp - interval '1 day', 'Đã tiếp nhận'),
    (107, 117, localtimestamp - interval '6 hours', 'Đã tiếp nhận'),
    (108, 118, localtimestamp - interval '3 hours', 'Đã tiếp nhận'),
    (109, 119, localtimestamp - interval '1 day 2 hours', 'Đã tiếp nhận'),
    (110, 120, pg_temp.trong_thang(0.10), 'Đã tiếp nhận'),
    (111, 111, pg_temp.trong_thang(0.20), 'Đã tiếp nhận'),
    (112, 113, pg_temp.trong_thang(0.30), 'Đã tiếp nhận'),
    (113, 115, pg_temp.trong_thang(0.40), 'Đã tiếp nhận'),
    (114, 116, pg_temp.trong_thang(0.50), 'Đã tiếp nhận'),
    (115, 118, pg_temp.trong_thang(0.60), 'Đã tiếp nhận'),
    (116, 119, pg_temp.trong_thang(0.70), 'Đã tiếp nhận'),
    (117, 114, pg_temp.thang_truoc(1, 12.4), 'Đã tiếp nhận'),
    (118, 112, pg_temp.thang_truoc(1, 17.4), 'Đã tiếp nhận'),
    (119, 117, pg_temp.thang_truoc(1, 22.4), 'Đã tiếp nhận'),
    (120, 120, pg_temp.thang_truoc(2, 6.4), 'Đã tiếp nhận'),
    (121, 111, pg_temp.thang_truoc(2, 14.4), 'Đã tiếp nhận');

INSERT INTO tblAppointmentDetail (appointmentDetailID, appointmentID, carID) VALUES
    (101, 101, 101),
    (102, 102, 102),
    (103, 102, 103),
    (104, 103, 104),
    (105, 104, 105),
    (106, 105, 106),
    (107, 106, 107),
    (108, 107, 108),
    (109, 107, 109),
    (110, 108, 110),
    (111, 109, 111),
    (112, 110, 112),
    (113, 111, 101),
    (114, 112, 104),
    (115, 113, 106),
    (116, 114, 107),
    (117, 115, 110),
    (118, 116, 111),
    (119, 117, 105),
    (120, 118, 102),
    (121, 119, 108),
    (122, 120, 112),
    (123, 121, 101);

INSERT INTO tblServiceSlip (serviceSlipID, appointmentDetailID, slotID, time, status) VALUES
    (101, 107, NULL, localtimestamp - interval '1 day', 'Chờ phân công'),
    (102, 108, NULL, localtimestamp - interval '6 hours', 'Chờ phân công'),
    (103, 109, NULL, localtimestamp - interval '5 hours 40 minutes', 'Chờ phân công'),
    (104, 110, NULL, localtimestamp - interval '3 hours', 'Chờ phân công'),
    (105, 111, 7, localtimestamp - interval '1 day 2 hours', 'Đang thực hiện'),
    (106, 112, 1, pg_temp.trong_thang(0.10), 'Đã hoàn thành'),
    (107, 113, 4, pg_temp.trong_thang(0.20), 'Đã hoàn thành'),
    (108, 114, 2, pg_temp.trong_thang(0.30), 'Đã hoàn thành'),
    (109, 115, 3, pg_temp.trong_thang(0.40), 'Đã hoàn thành'),
    (110, 116, 1, pg_temp.trong_thang(0.50), 'Đã hoàn thành'),
    (111, 117, 4, pg_temp.trong_thang(0.60), 'Đã hoàn thành'),
    (112, 118, 2, pg_temp.trong_thang(0.70), 'Đã hoàn thành'),
    (113, 119, 1, pg_temp.thang_truoc(1, 12.4), 'Đã hoàn thành'),
    (114, 120, 3, pg_temp.thang_truoc(1, 17.4), 'Đã hoàn thành'),
    (115, 121, 4, pg_temp.thang_truoc(1, 22.4), 'Đã hoàn thành'),
    (116, 122, 2, pg_temp.thang_truoc(2, 6.4), 'Đã hoàn thành'),
    (117, 123, 3, pg_temp.thang_truoc(2, 14.4), 'Đã hoàn thành');

INSERT INTO tblServiceDetail (serviceSlipID, serviceID, staffID, price, laborContent, startedAt, finishedAt)
SELECT v.slip, v.svc, v.staff, s.price, s.laborContent, v.started, v.finished
FROM (VALUES
    (101, 1, NULL::integer, NULL::timestamp, NULL::timestamp),
    (101, 8, NULL, NULL, NULL),
    (102, 14, NULL, NULL, NULL),
    (102, 4, NULL, NULL, NULL),
    (103, 10, NULL, NULL, NULL),
    (103, 11, NULL, NULL, NULL),
    (104, 12, NULL, NULL, NULL),
    (104, 13, NULL, NULL, NULL),
    (105, 9, 101, localtimestamp - interval '1 day', NULL),
    (106, 1, 3, pg_temp.trong_thang(0.11), pg_temp.trong_thang(0.13)),
    (106, 15, 4, pg_temp.trong_thang(0.11), pg_temp.trong_thang(0.14)),
    (107, 14, 102, pg_temp.trong_thang(0.21), pg_temp.trong_thang(0.23)),
    (107, 4, 3, pg_temp.trong_thang(0.21), pg_temp.trong_thang(0.24)),
    (108, 7, 102, pg_temp.trong_thang(0.31), pg_temp.trong_thang(0.34)),
    (108, 2, 4, pg_temp.trong_thang(0.31), pg_temp.trong_thang(0.33)),
    (109, 12, 103, pg_temp.trong_thang(0.41), pg_temp.trong_thang(0.45)),
    (109, 13, 104, pg_temp.trong_thang(0.41), pg_temp.trong_thang(0.42)),
    (110, 9, 101, pg_temp.trong_thang(0.51), pg_temp.trong_thang(0.53)),
    (110, 8, 104, pg_temp.trong_thang(0.51), pg_temp.trong_thang(0.52)),
    (111, 6, 5, pg_temp.trong_thang(0.61), pg_temp.trong_thang(0.66)),
    (111, 10, 101, pg_temp.trong_thang(0.61), pg_temp.trong_thang(0.62)),
    (112, 3, 3, pg_temp.trong_thang(0.71), pg_temp.trong_thang(0.75)),
    (112, 13, 104, pg_temp.trong_thang(0.71), pg_temp.trong_thang(0.72)),
    (113, 10, 101, pg_temp.thang_truoc(1, 12.5), pg_temp.thang_truoc(1, 12.7)),
    (113, 11, 101, pg_temp.thang_truoc(1, 12.5), pg_temp.thang_truoc(1, 12.8)),
    (114, 7, 102, pg_temp.thang_truoc(1, 17.5), pg_temp.thang_truoc(1, 17.8)),
    (114, 14, 103, pg_temp.thang_truoc(1, 17.5), pg_temp.thang_truoc(1, 17.7)),
    (115, 12, 103, pg_temp.thang_truoc(1, 22.5), pg_temp.thang_truoc(1, 23.6)),
    (115, 13, 104, pg_temp.thang_truoc(1, 22.5), pg_temp.thang_truoc(1, 22.6)),
    (115, 1, 4, pg_temp.thang_truoc(1, 22.5), pg_temp.thang_truoc(1, 22.7)),
    (116, 1, 3, pg_temp.thang_truoc(2, 6.5), pg_temp.thang_truoc(2, 6.7)),
    (116, 2, 4, pg_temp.thang_truoc(2, 6.5), pg_temp.thang_truoc(2, 6.8)),
    (117, 6, 5, pg_temp.thang_truoc(2, 14.5), pg_temp.thang_truoc(2, 15.6)),
    (117, 9, 101, pg_temp.thang_truoc(2, 14.5), pg_temp.thang_truoc(2, 14.7))
) AS v(slip, svc, staff, started, finished)
JOIN tblService s ON s.serviceID = v.svc;

INSERT INTO tblComponentDetail (serviceSlipID, componentID, qty, price)
SELECT v.slip, v.comp, v.qty, c.price
FROM (VALUES
    (101, 1, 1), (101, 7, 1),
    (103, 9, 1),
    (104, 13, 1),
    (105, 8, 1),
    (106, 1, 1), (106, 10, 2),
    (107, 4, 2),
    (108, 2, 1),
    (109, 13, 1),
    (110, 8, 1), (110, 7, 1),
    (111, 11, 4),
    (113, 9, 1),
    (115, 13, 1),
    (117, 8, 1)
) AS v(slip, comp, qty)
JOIN tblComponent c ON c.componentID = v.comp;

INSERT INTO tblUser (userID, username, password, fullname, phone, email)
SELECT 130 + g, '09130001' || lpad(g::text, 2, '0'), '', ten, '09130001' || lpad(g::text, 2, '0'), 'khach' || g || '@gmail.com'
FROM unnest(ARRAY['Nguyễn Văn An', 'Trần Thị Bích', 'Lê Quang Dũng', 'Phạm Văn Giáp', 'Hoàng Thị Hà',
                  'Vũ Đức Huy', 'Đặng Thị Kim', 'Bùi Văn Lực', 'Ngô Thị Mai Anh', 'Đỗ Văn Nhật',
                  'Phan Thị Phương', 'Lý Văn Quang', 'Trịnh Thị Thu', 'Mai Văn Toàn', 'Đinh Thị Yến'])
     WITH ORDINALITY AS t(ten, g);

INSERT INTO tblCustomer (userID, address)
SELECT 130 + g, (ARRAY['Cầu Giấy', 'Đống Đa', 'Thanh Xuân', 'Hoàng Mai', 'Long Biên'])[(g - 1) % 5 + 1] || ', Hà Nội'
FROM generate_series(1, 15) g;

INSERT INTO tblCar (carID, customerID, licensePlate, brand, model, year)
SELECT 130 + g, 130 + g, '30' || chr(64 + g) || '-' || lpad((500 + g * 37)::text, 5, '0'),
       (ARRAY['Toyota', 'Hyundai', 'Kia', 'Mazda', 'Honda'])[(g - 1) % 5 + 1],
       (ARRAY['Camry', 'Santa Fe', 'Sorento', 'CX-8', 'Accord'])[(g - 1) % 5 + 1],
       2015 + g % 9
FROM generate_series(1, 15) g;

INSERT INTO tblAppointment (appointmentID, customerID, time, status)
SELECT 200 + g, 130 + (g - 1) % 15 + 1, pg_temp.trong_thang(0.02 + 0.9 * g / 90.0), 'Đã tiếp nhận'
FROM generate_series(1, 90) g;

INSERT INTO tblAppointmentDetail (appointmentDetailID, appointmentID, carID)
SELECT 200 + g, 200 + g, 130 + (g - 1) % 15 + 1
FROM generate_series(1, 90) g;

INSERT INTO tblServiceSlip (serviceSlipID, appointmentDetailID, slotID, time, status)
SELECT 200 + g, 200 + g, (g - 1) % 20 + 1, pg_temp.trong_thang(0.02 + 0.9 * g / 90.0), 'Đã hoàn thành'
FROM generate_series(1, 90) g;

INSERT INTO tblServiceDetail (serviceSlipID, serviceID, staffID, price, laborContent, startedAt, finishedAt)
WITH nv AS (SELECT array_agg(userID ORDER BY userID) AS ds, count(*)::integer AS n FROM tblStaff)
SELECT 200 + v.g, s.serviceID, nv.ds[v.k % nv.n + 1], s.price, s.laborContent,
       pg_temp.trong_thang(0.025 + 0.9 * v.g / 90.0), pg_temp.trong_thang(0.04 + 0.9 * v.g / 90.0)
FROM (
    SELECT g, g % 15 + 1 AS svc, g AS k FROM generate_series(1, 90) g
    UNION ALL
    SELECT g, (g + 5) % 15 + 1, g + 7 FROM generate_series(1, 90) g
) v
CROSS JOIN nv
JOIN tblService s ON s.serviceID = v.svc;

INSERT INTO tblComponentDetail (serviceSlipID, componentID, qty, price)
SELECT 200 + g, c.componentID, 1 + g % 2, c.price
FROM generate_series(3, 90, 3) g
JOIN tblComponent c ON c.componentID = g % 12 + 1;

INSERT INTO tblAppointment (appointmentID, customerID, time, status)
SELECT 300 + g, 130 + g, date_trunc('day', localtimestamp) + g * interval '1 day' + interval '8 hours', 'Đã xác nhận'
FROM generate_series(1, 5) g;

INSERT INTO tblAppointmentDetail (appointmentDetailID, appointmentID, carID)
SELECT 300 + g, 300 + g, 130 + g
FROM generate_series(1, 5) g;

SELECT pg_temp.them_khach(150, 25, '0914000', '51G-');

INSERT INTO tblAppointment (appointmentID, customerID, time, status)
SELECT 400 + g, 150 + g, localtimestamp - g * interval '20 minutes', 'Đã tiếp nhận'
FROM generate_series(1, 25) g;

INSERT INTO tblAppointmentDetail (appointmentDetailID, appointmentID, carID)
SELECT 400 + g, 400 + g, 150 + g
FROM generate_series(1, 25) g;

INSERT INTO tblServiceSlip (serviceSlipID, appointmentDetailID, slotID, time, status)
SELECT 400 + g, 400 + g, NULL, localtimestamp - g * interval '20 minutes', 'Chờ phân công'
FROM generate_series(1, 25) g;

INSERT INTO tblServiceDetail (serviceSlipID, serviceID, staffID, price, laborContent, startedAt, finishedAt)
SELECT 400 + v.g, s.serviceID, NULL, s.price, s.laborContent, NULL, NULL
FROM (
    SELECT g, g % 15 + 1 AS svc FROM generate_series(1, 25) g
    UNION ALL
    SELECT g, (g + 4) % 15 + 1 FROM generate_series(1, 25) g
    UNION ALL
    SELECT g, (g + 9) % 15 + 1 FROM generate_series(1, 25) g WHERE g % 3 = 0
) v
JOIN tblService s ON s.serviceID = v.svc;

INSERT INTO tblComponentDetail (serviceSlipID, componentID, qty, price)
SELECT 400 + g, c.componentID, 1, c.price
FROM generate_series(2, 25, 2) g
JOIN tblComponent c ON c.componentID = g % 12 + 1;

SELECT pg_temp.them_khach(180, 15, '0915000', '51H-');

INSERT INTO tblCar (carID, customerID, licensePlate, brand, model, year) VALUES
    (196, 181, '51H-10001', 'Toyota', 'Fortuner', 2019),
    (197, 184, '51H-10002', 'Hyundai', 'Creta', 2022),
    (198, 187, '51H-10003', 'Kia', 'Carnival', 2023);

INSERT INTO tblAppointment (appointmentID, customerID, time, status)
SELECT 500 + g, 180 + g, date_trunc('day', localtimestamp) + (g % 5) * interval '1 day' + (8 + g % 9) * interval '1 hour', 'Đã xác nhận'
FROM generate_series(1, 15) g;

INSERT INTO tblAppointmentDetail (appointmentDetailID, appointmentID, carID)
SELECT 500 + g, 500 + g, 180 + g
FROM generate_series(1, 15) g;

INSERT INTO tblAppointmentDetail (appointmentDetailID, appointmentID, carID) VALUES
    (516, 501, 196),
    (517, 504, 197),
    (518, 507, 198);

SELECT pg_temp.them_khach(200, 10, '0916000', '51K-');

UPDATE tblServiceSlip ss
SET totalCost = (SELECT coalesce(sum(d.price), 0) FROM tblServiceDetail d WHERE d.serviceSlipID = ss.serviceSlipID)
              + (SELECT coalesce(sum(c.qty * c.price), 0) FROM tblComponentDetail c WHERE c.serviceSlipID = ss.serviceSlipID)
WHERE ss.serviceSlipID >= 101;

INSERT INTO tblSlipHandling (serviceSlipID, managerID, role, handledAt)
SELECT ss.serviceSlipID, 1 + ss.serviceSlipID % 2, 'Tiếp nhận', ss.time
FROM tblServiceSlip ss WHERE ss.serviceSlipID >= 101
UNION ALL
SELECT ss.serviceSlipID, 2 - ss.serviceSlipID % 3 % 2, 'Phân công', ss.time + interval '30 minutes'
FROM tblServiceSlip ss WHERE ss.serviceSlipID >= 101 AND ss.status <> 'Chờ phân công';

INSERT INTO tblSalaryTable (staffID, managerID, month, year, laborUnitPrice, paymentMethod, isReceived, status)
SELECT st.userID, 1,
       extract(month FROM pg_temp.thang_truoc(2, 0))::integer,
       extract(year FROM pg_temp.thang_truoc(2, 0))::integer,
       450000,
       CASE WHEN st.bankAccount = '' THEN 'Tiền mặt' ELSE 'Chuyển khoản' END,
       true, 'Hoàn tất'
FROM tblStaff st;

SELECT setval(pg_get_serial_sequence('tbluser', 'userid'), (SELECT max(userID) FROM tblUser));
SELECT setval(pg_get_serial_sequence('tblcar', 'carid'), (SELECT max(carID) FROM tblCar));
SELECT setval(pg_get_serial_sequence('tblappointment', 'appointmentid'), (SELECT max(appointmentID) FROM tblAppointment));
SELECT setval(pg_get_serial_sequence('tblappointmentdetail', 'appointmentdetailid'), (SELECT max(appointmentDetailID) FROM tblAppointmentDetail));
SELECT setval(pg_get_serial_sequence('tblslot', 'slotid'), (SELECT max(slotID) FROM tblSlot));
SELECT setval(pg_get_serial_sequence('tblservice', 'serviceid'), (SELECT max(serviceID) FROM tblService));
SELECT setval(pg_get_serial_sequence('tblcomponent', 'componentid'), (SELECT max(componentID) FROM tblComponent));
SELECT setval(pg_get_serial_sequence('tblserviceslip', 'serviceslipid'), (SELECT max(serviceSlipID) FROM tblServiceSlip));
SELECT setval(pg_get_serial_sequence('tblsalarytable', 'salarytableid'), (SELECT max(salaryTableID) FROM tblSalaryTable));
