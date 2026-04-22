SELECT SUM(total_spent)
FROM (
    SELECT student_id, SUM(amount) AS total_spent
    FROM Payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
) AS vip_students;
-- Lỗi do subquery trong FROM là bảng tạm nhưng chưa được đặt alias (tên), nên SQL không thể xử lý.
-- đặt một alias (tên) cho bảng tạm (subquery) trong FROM để SQL có thể sử dụng nó.