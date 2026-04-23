
create database bai2;
use bai2;

-- giải thích: bảng dẫn xuất = một subquery trong from hoạt động như bảng tạm.


SELECT SUM(total_spent)
FROM (
    SELECT student_id, SUM(amount) AS total_spent
    FROM Payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
);