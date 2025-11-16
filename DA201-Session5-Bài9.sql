use sakila;
-- 1.Nhiệm vụ 1: Xác định Danh sách Phim Áp dụng Khuyến mãi.
select film_id, title, rating, length, rental_rate
from sakila.film
where (rating = 'PG' or rating = 'G') and length > 100 and rental_rate >= '2.99'
order by rental_rate DESC;
-- 2.Nhiệm vụ 2: Thực thi Chiến dịch Giảm giá.
update sakila.film
set rental_rate = rental_rate * 0.5
where (rating = 'PG' or rating = 'G') and length > 100 and rental_rate >= '2.99';
-- 3.Nhiệm vụ 3: Thiết kế Kế hoạch "Hoàn tác" và Phân tích Rủi ro (trong comment).
/*
1. RỦI RO:
   - Nếu chạy UPDATE không có WHERE: toàn bộ rental_rate sẽ giảm 50%, gây thiệt hại doanh thu lớn.
   - Nếu WHERE sai logic: có thể giảm giá nhầm các phim không thuộc diện khuyến mãi.
   - Không thể khôi phục chính xác giá gốc nếu không lưu trữ trước.
2. KẾ HOẠCH HOÀN TÁC:
   - Trước khi UPDATE, chạy lệnh backup:
     CREATE TABLE film_backup AS SELECT * FROM film;
   - Câu lệnh hoàn tác (nếu phát hiện sai sót):
     UPDATE film
     SET rental_rate = rental_rate * 2
     WHERE (rating = 'PG' OR rating = 'G')
       AND length > 100
       AND rental_rate >= 1.495;  -- Điều kiện sau khi giảm 50%
3. ĐỀ XUẤT CẢI TIẾN:
   - Thêm cột original_rental_rate:
     ALTER TABLE film ADD COLUMN original_rental_rate DECIMAL(4,2);
     UPDATE film SET original_rental_rate = rental_rate;
   - Sử dụng TRANSACTION:
     BEGIN TRANSACTION;
     UPDATE film SET rental_rate = rental_rate * 0.5 WHERE ...;
     -- Kiểm tra kết quả, nếu ok thì COMMIT, nếu sai thì ROLLBACK;
   - Tạo bảng tạm chứa danh sách film_id sẽ update trước khi thực thi.
*/