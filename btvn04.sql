USE Session10_DB;
CREATE TABLE employees (
    employee_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    position VARCHAR(50),
    salary DECIMAL(12,2) NOT NULL
);

CREATE TABLE salary_logs (
     oldSalary DECIMAL(12,2) NOT NULL,
     newSalary DECIMAL(12,2) NOT NULL,
     change_time date,
     employee_id int,
     FOREIGN KEY ( employee_id) REFERENCES employees(employee_id)
     );
INSERT INTO employees (full_name, position, salary)
VALUES
('Nguyen Van An', 'Developer', 15000000),
('Tran Thi Binh', 'Tester', 12000000),
('Le Hoang Cuong', 'Project Manager', 25000000),
('Pham Minh Duc', 'Designer', 14000000),
('Vo Thi Lan', 'HR', 13000000);

-- Tạo Trigger có tên trg_after_update_salary
-- Trigger được kích hoạt SAU KHI UPDATE bảng employees
/* Trong Trigger:
sử dụng OLD.salary để lấy lương cũ
sử dụng NEW.salary để lấy lương mới
Lưu thông tin thay đổi vào bảng salary_logs
Không thay đổi câu lệnh UPDATE ban đầu */
DELIMITER //
CREATE TRIGGER trg_after_update_salary
AFTER UPDATE
ON employees
FOR EACH ROW
BEGIN 
	IF OLD.salary <> NEW.salary THEN 
      INSERT INTO salary_logs (oldSalary, newSalary, change_time, employee_id)
	  VALUES (OLD.salary, NEW.salary, NOW(), OLD.employee_id);
	END IF;
END // 
DELIMITER ;

UPDATE employees
SET salary = 16000000
WHERE employee_id = 1;

