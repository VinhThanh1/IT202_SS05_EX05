create database session05_ex5;
use session05_ex5;

-- Giải pháp kiến trúc:
-- Sử dụng CASE WHEN THEN END để rẽ nhánh logic trong câu select.
-- Dùng AS để tạo cột ảo tên Xep_Hang.

-- Xử lý ngoại lệ NULL:
-- Một số khách hàng mới có total_orders = NULL.
-- Nếu không xử lý riêng, các phép so sánh >, <, BETWEEN sẽ không trả về TRUE/FALSE.
-- Vì vậy cần bắt riêng bằng:
-- WHEN total_orders IS NULL
-- để tránh xếp hạng sai hoặc làm lỗi báo cáo.

select 
    full_name as Ten_Khach_Hang,

    case
        when total_orders is null then 'Chưa có dữ liệu'
        when total_orders > 500 then 'Kim Cương'
        when total_orders between 100 and 500 then 'Vàng'
        else 'Bạc'
    end as Xep_Hang

FROM Users;

