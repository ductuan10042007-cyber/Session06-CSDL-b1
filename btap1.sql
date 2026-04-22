SELECT 
    city,
    SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY city
HAVING SUM(total_price) > 0;
-- Truy vấn lỗi vì WHERE chạy trước GROUP BY, nên tại thời điểm thực thi WHERE
-- hàm tổng hợp SUM(total_price) chưa tồn tại.