-- Not Exist
SELECT s.email
FROM Students AS s
WHERE NOT EXISTS (
    SELECT 1
    FROM Payments AS p
    WHERE p.student_id = s.id
      AND YEAR(p.payment_date) = 2024
);
-- SELECT 1: chỉ cần kiểm tra sự tồn tại, không cần lấy dữ liệu thật.
-- NOT EXISTS: loại bỏ ngay học viên nào có giao dịch trong năm 2024.