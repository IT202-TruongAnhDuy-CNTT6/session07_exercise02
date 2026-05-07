CREATE DATABASE IF NOT EXISTS ss07;
USE ss07;

SELECT SUM(total_spent)
FROM (
    SELECT student_id,
           SUM(amount) AS total_spent
    FROM Payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
) AS vip_students;

/*
Derived Table là bảng tạm được tạo ra từ một subquery trong mệnh đề FROM. SQL bắt buộc phải đặt alias cho bảng để Database Engine có tên tham chiếu khi xử lý truy vấn bên ngoài.
Câu SQL lỗi vì subquery trong FROM chưa có alias.
*/