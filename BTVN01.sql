-- oke nhìn vào thì bạn fresher có cái logic để làm là đúng 
-- nhưng bạn fresher đặt sai thứ tự nên nó mới lỗi
-- các hàm tổ hợp không được đặt ở where vì ở đó thông tin chưa được lọc và gom lại thành bảng
-- các hàm tổ hợp chỉ có thể thực hiện việc tính toán dữ liệu ở các bảng đã được gom lại nên nó mới báo lỗi

-- ta có cách sửa lại như sau 

select city,sum(total_price) as revenue
from Bookings
where status = 'COMPLETED'
group by city
having sum(total_price) > 0