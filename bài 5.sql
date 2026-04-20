-- công cụ sql CASE WHEN ... THEN ... ELSE ... END cho phép rẽ nhánh logic và tạo giá trị động ngay trong câu truy vấn
select 
    full_name as Ten_Khach_Hang,
    case
        when coalesce(total_orders, 0) > 500 then 'Kim Cương'
        when coalesce(total_orders, 0) >= 100 then 'Vàng'
        -- coalesce dùng để thay thế giá trị NULL bằng giá trị mặc định nhằm đảm bảo các phép so sánh và logic CASE hoạt động chính xác.
        else 'Bạc'
    end as Xep_Hang
from Users;