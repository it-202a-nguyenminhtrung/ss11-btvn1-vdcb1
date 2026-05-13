CREATE DATABASE clinic_db;
USE clinic_db;

CREATE TABLE Patients (
    patient_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE NOT NULL,
    date_of_birth DATE
);

CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    position VARCHAR(50) NOT NULL,
    salary DECIMAL(18,2) NOT NULL
);

CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    appointment_date DATETIME NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Pending', -- 'Pending', 'Completed', 'Cancelled'
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Employees(employee_id)
);

INSERT INTO Patients (patient_id, full_name, phone, date_of_birth) VALUES
(1, 'Nguyen Van An', '0901111222', '1990-05-15'),
(2, 'Tran Thi Binh', '0912222333', '1985-08-20'),
(3, 'Le Hoang Cuong', '0923333444', '2000-12-01');

INSERT INTO Employees (employee_id, full_name, position, salary) VALUES
(101, 'Dr. Hoang Minh', 'Doctor', 20000.00),
(102, 'Dr. Lan Anh', 'Doctor', 25000.00),
(103, 'Nurse Thu Ha', 'Nurse', 12000.00);
 
INSERT INTO Appointments (appointment_id, patient_id, doctor_id, appointment_date, status) VALUES
(104, 1, 101, '2026-06-10 08:30:00', 'Pending'),
(105, 2, 102, '2026-05-01 09:00:00', 'Completed'),
(106, 3, 101, '2026-05-02 10:00:00', 'Cancelled');

-- Phần A: Phân tích 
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
SELECT * FROM appointments; 
-- Sau khi viết câu lệnh CALL để tía hiện lỗi hệ thống thì lý do xảy ra lỗi đổi một lịch khám hoàn tất cũng chuyển thành hủy vì bản chất chỉ nhận một người dùng
-- nhưng không kiểm tra lại trạng thái đó có phải pending hay không thì bất id nào tìm đc cũng đều sẽ đổi thành cancelled kể cả lịch khám đã hoàn tất vì thế xảy 
-- ra lỗi chênh lệch dữ liệu lịch khám hoàn thành cũng đổi thành hủy.

-- Phần B: Sửa chữa mã nguồn
-- Viết mã lệnh SQL để xóa (DROP) thủ tục CancelAppointment cũ đang bị lỗi.
DROP PROCEDURE IF EXISTS CancelAppointment;
-- Viết lại mã lệnh tạo mới (CREATE) thủ tục CancelAppointment đã được sửa logic. 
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
