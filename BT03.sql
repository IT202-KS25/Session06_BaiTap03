SELECT user_id, COUNT(*) AS total_bookings, SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END) AS cancelled_count
FROM Bookings
GROUP BY user_id
HAVING COUNT(*) >= 10 AND SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END) > 5;

--  Đếm 2 thứ khác nhau trên cùng 1 nhóm user_id: Tổng số booking -> COUNT(*)
-- Số booking bị hủy -> chỉ đếm khi status = 'CANCELLED'
-- Biến điều kiện thành số: "CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END" -> sau đó SUM lên