CREATE TEMP TABLE phieu_cu AS
SELECT 1000 + row_number() OVER (ORDER BY n, g) AS id, n, g,
       date_trunc('month', localtimestamp) - n * interval '1 month' + (0.5 + 26.0 * g / 30) * interval '1 day' AS ngay
FROM generate_series(2, extract(month FROM localtimestamp)::integer - 1) n
CROSS JOIN generate_series(1, 30) g;

INSERT INTO tblAppointment (appointmentID, customerID, time, status)
SELECT id, 130 + (id % 15) + 1, ngay, 'Đã tiếp nhận' FROM phieu_cu;

INSERT INTO tblAppointmentDetail (appointmentDetailID, appointmentID, carID)
SELECT id, id, 130 + (id % 15) + 1 FROM phieu_cu;

INSERT INTO tblServiceSlip (serviceSlipID, appointmentDetailID, slotID, time, status)
SELECT id, id, (id % 20) + 1, ngay, 'Đã hoàn thành' FROM phieu_cu;

INSERT INTO tblServiceDetail (serviceSlipID, serviceID, staffID, price, laborContent, startedAt, finishedAt)
WITH nv AS (SELECT array_agg(userID ORDER BY userID) AS ds, count(*)::integer AS n FROM tblStaff)
SELECT v.id, s.serviceID, nv.ds[v.k % nv.n + 1], s.price, s.laborContent,
       v.ngay + interval '1 hour', v.ngay + interval '4 hours'
FROM (
    SELECT id, ngay, id % 15 + 1 AS svc, id AS k FROM phieu_cu
    UNION ALL
    SELECT id, ngay, (id + 6) % 15 + 1, id * 7 + n FROM phieu_cu
) v
CROSS JOIN nv
JOIN tblService s ON s.serviceID = v.svc;

INSERT INTO tblComponentDetail (serviceSlipID, componentID, qty, price)
SELECT p.id, c.componentID, 1 + p.id % 2, c.price
FROM phieu_cu p
JOIN tblComponent c ON c.componentID = p.id % 12 + 1
WHERE p.g % 3 = 0;

UPDATE tblServiceSlip ss
SET totalCost = (SELECT coalesce(sum(d.price), 0) FROM tblServiceDetail d WHERE d.serviceSlipID = ss.serviceSlipID)
              + (SELECT coalesce(sum(c.qty * c.price), 0) FROM tblComponentDetail c WHERE c.serviceSlipID = ss.serviceSlipID)
WHERE ss.serviceSlipID IN (SELECT id FROM phieu_cu);

INSERT INTO tblSlipHandling (serviceSlipID, managerID, role, handledAt)
SELECT id, 1 + id % 2, 'Tiếp nhận', ngay FROM phieu_cu
UNION ALL
SELECT id, 2 - id % 2, 'Phân công', ngay + interval '30 minutes' FROM phieu_cu;

INSERT INTO tblSalaryTable (staffID, managerID, month, year, laborUnitPrice, paymentMethod, isReceived, status)
SELECT st.userID, 1 + t.n % 2,
       extract(month FROM t.thang)::integer, extract(year FROM t.thang)::integer,
       420000 + t.n % 3 * 15000,
       CASE WHEN st.bankAccount = '' THEN 'Tiền mặt' ELSE 'Chuyển khoản' END,
       true, 'Hoàn tất'
FROM (SELECT n, date_trunc('month', localtimestamp) - n * interval '1 month' AS thang
      FROM generate_series(2, extract(month FROM localtimestamp)::integer - 1) n) t
CROSS JOIN tblStaff st
WHERE NOT EXISTS (SELECT 1 FROM tblSalaryTable x
                  WHERE x.month = extract(month FROM t.thang) AND x.year = extract(year FROM t.thang));

SELECT setval(pg_get_serial_sequence('tblappointment', 'appointmentid'), (SELECT max(appointmentID) FROM tblAppointment));
SELECT setval(pg_get_serial_sequence('tblappointmentdetail', 'appointmentdetailid'), (SELECT max(appointmentDetailID) FROM tblAppointmentDetail));
SELECT setval(pg_get_serial_sequence('tblserviceslip', 'serviceslipid'), (SELECT max(serviceSlipID) FROM tblServiceSlip));
SELECT setval(pg_get_serial_sequence('tblsalarytable', 'salarytableid'), (SELECT max(salaryTableID) FROM tblSalaryTable));
