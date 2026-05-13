# Phân tích và giải thích code Bài Vân Dụng Cơ Bản 1 - Session 11

## Phần A: Phân tích

1. Viết một câu lệnh CALL để tái hiện lỗi hệ thống

```sql
DELIMITER //
CREATE PROCEDURE CancelAppointment (IN p_appointment_id INT)
BEGIN
    UPDATE appointments
    SET status = 'Cancelled'
    WHERE p_appointment_id = appointment_id;
END //
DELIMITER ;
-- Viết một câu lệnh CALL để tái hiện lỗi hệ thống
CALL CancelAppointment(105);
```

2. Giải thích ngắn gọn (2–3 dòng) vì sao lỗi xảy ra
   Sau khi viết câu lệnh CALL để tía hiện lỗi hệ thống thì lý do xảy ra lỗi đổi một lịch khám hoàn tất cũng chuyển thành hủy vì bản chất chỉ nhận một người dùng
   nhưng không kiểm tra lại trạng thái đó có phải pending hay không thì bất id nào tìm đc cũng đều sẽ đổi thành cancelled kể cả lịch khám đã hoàn tất vì thế xảy
   ra lỗi chênh lệch dữ liệu lịch khám hoàn thành cũng đổi thành hủy.

## Phần B: Sửa chữa mã nguồn

1. Viết mã lệnh SQL để xóa (DROP) thủ tục CancelAppointment cũ đang bị lỗi.

```sql
DROP PROCEDURE IF EXISTS CancelAppointment;
```

2. Viết lại mã lệnh tạo mới (CREATE) thủ tục CancelAppointment đã được sửa logic.

```sql
DELIMITER //
CREATE PROCEDURE CancelAppointment (IN p_appointment_id INT)
BEGIN
	UPDATE appointments
    SET status = 'Cancelled'
    WHERE p_appointment_id = appointment_id AND status = 'Pending';
END //
DELIMITER ;
-- Viết một câu lệnh CALL để tái hiện lỗi hệ thống
CALL CancelAppointment(105);
SELECT * FROM appointments;
```
