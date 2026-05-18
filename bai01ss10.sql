CREATE DATABASE IF NOT EXISTS rikkei_clinic_db;
USE rikkei_clinic_db;
-- Bảng khoa
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL
);

-- Bảng bệnh nhân
CREATE TABLE patients (
    patient_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    age INT NOT NULL CHECK (age > 0),
    phone VARCHAR(15) NOT NULL,
    room_number VARCHAR(10),
    hiv_status VARCHAR(20),
    mental_health_history TEXT,
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

-- Bảng hóa đơn
CREATE TABLE invoices (
    invoice_id INT PRIMARY KEY,
    patient_id INT,
    amount DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id)
);

-- Kho dược
CREATE TABLE pharmacy_inventory (
    inventory_id INT PRIMARY KEY AUTO_INCREMENT,
    drug_name VARCHAR(255) NOT NULL,
    batch_number VARCHAR(50) NOT NULL,
    expiry_date DATE NOT NULL,
    quantity INT NOT NULL
);

-- Bệnh án
CREATE TABLE medical_records (
    record_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_name VARCHAR(100) NOT NULL,
    diagnosis TEXT NOT NULL,
    total_cost DECIMAL(10,2) NOT NULL,
    paid_amount DECIMAL(10,2) DEFAULT 0
);

CREATE TABLE vitals_logs (
    log_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    heart_rate INT CHECK (heart_rate > 0),
    record_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id)
);

-- Khoa
INSERT INTO departments VALUES 
(1, 'Khoa Noi'),
(2, 'Khoa Ngoai');

-- Bệnh nhân
INSERT INTO patients VALUES
(1, 'Nguyen Van A', 45, '0901234567', '101A', 'Negative', 'None', 1),
(2, 'Tran Thi B', 30, '0912345678', '102B', 'Positive', 'Depression 2020', 1),
(3, 'Le Hoang C', 50, '0923456789', '103A', 'Negative', 'Anxiety', 2);

-- Hóa đơn
INSERT INTO invoices VALUES
(101, 1, 500000),
(102, 2, 300000),
(103, 3, 1000000);

-- Kho thuốc
INSERT INTO pharmacy_inventory (drug_name, batch_number, expiry_date, quantity) VALUES
('Paracetamol', 'B001', '2026-12-31', 500),
('Amoxicillin', 'B002', '2025-10-15', 300),
('Ibuprofen', 'B003', '2027-01-20', 1000),
('Paracetamol', 'B004', '2025-08-01', 200);

-- Bệnh án
INSERT INTO medical_records (patient_name, diagnosis, total_cost, paid_amount) VALUES
('Nguyen Van A', 'Nhiem trung duong ruot', 1500000, 500000),
('Tran Thi B', 'Giai phau tham my', 50000000, 50000000),
('Le Hoang C', 'Viem da co dia', 2000000, 0);

INSERT INTO vitals_logs (patient_id, heart_rate, record_time) VALUES
(1, 80, '2026-05-14 08:00'),
(1, 130, '2026-05-14 08:15'),
(2, 75, '2026-05-14 08:10');


-- Xóa view cũ
DROP VIEW IF EXISTS reception_patient_view;

-- Tạo view mới đúng chuẩn bảo mật + validate
CREATE VIEW nw_reception_patient_view AS
SELECT 
    patient_id,
    full_name,
    age,
    room_number
FROM patients
WHERE age > 0
WITH CASCADED CHECK OPTION;
--  TEST
-- Xem dữ liệu
SELECT * FROM reception_patient_view;

-- Test cập nhật sai (phải bị lỗi)
UPDATE reception_patient_view
SET age = -5
WHERE patient_id = 1;

/*
Sử dụng các câu lệnh CREATE DATABASE, USE, CREATE TABLE
Xây dựng các bảng chính như: patients, doctors, appointments, prescriptions
Mỗi bảng có khóa chính để định danh dữ liệu
Thiết lập khóa ngoại để liên kết giữa các bảng (ví dụ: appointments liên kết bệnh nhân và bác sĩ)
Logic: đảm bảo dữ liệu có cấu trúc chặt chẽ, tránh trùng lặp và đảm bảo toàn vẹn dữ liệu
*/