create database Thiet_Ke_Bang_Dieu_Khien_Cap_Cuu;
use Thiet_Ke_Bang_Dieu_Khien_Cap_Cuu;

-- Tạo bảng Patients
CREATE TABLE Patients (
    Patient_ID VARCHAR(5) PRIMARY KEY,
    Full_Name VARCHAR(100) NOT NULL,
    Admission_Time DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Tạo bảng Vitals_Logs
CREATE TABLE Vitals_Logs (
    Log_ID INT AUTO_INCREMENT PRIMARY KEY,
    Patient_ID VARCHAR(5),
    Heart_Rate INT CHECK (Heart_Rate > 0),
    Blood_Pressure VARCHAR(20),
    Record_Time DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (Patient_ID) REFERENCES Patients(Patient_ID)
);

-- 1. Thêm dữ liệu 4 bệnh nhân vào bảng Patients
INSERT INTO Patients (Patient_ID, Full_Name, Admission_Time) VALUES
('BN001', 'Nguyễn Văn An', '2026-05-04 08:00:00'),
('BN002', 'Trần Thị Bình', '2026-05-04 08:15:00'),
('BN003', 'Lê Văn Cường', '2026-05-04 08:30:00'),
('BN004', 'Phạm Thị Dung', '2026-05-04 09:00:00'); 

-- 2. Thêm dữ liệu sinh tồn vào bảng Vitals_Logs
INSERT INTO Vitals_Logs (Patient_ID, Heart_Rate, Blood_Pressure, Record_Time) VALUES
('BN001', 135, '140/90', '2026-05-04 08:10:00'),
('BN001', 140, '145/95', '2026-05-04 08:25:00'), 
('BN002', 75, '120/80', '2026-05-04 08:20:00'),
('BN002', 78, '118/79', '2026-05-04 08:40:00'),
('BN003', 45, '90/60', '2026-05-04 08:35:00');

-- Thao tác 2
-- Tạo Composite Index trên cột Patient_ID và Record_Time
CREATE INDEX idx_patient_time ON Vitals_Logs (Patient_ID, Record_Time);


-- Thao tác 3
CREATE VIEW ER_Dashboard_View AS
SELECT 
    p.Patient_ID,
    p.Full_Name,
    p.Admission_Time,
    -- Nếu chưa có nhịp tim, hiển thị 'Pending'
    COALESCE(CAST(v.Heart_Rate AS CHAR), 'Pending') AS Current_Heart_Rate,
    -- Phân loại mức độ khẩn cấp
    CASE 
        WHEN v.Heart_Rate > 120 OR v.Heart_Rate < 50 THEN 'CRITICAL'
        WHEN v.Heart_Rate IS NULL THEN 'PENDING' 
        ELSE 'STABLE'
    END AS Urgency_Level,
    v.Record_Time
FROM 
    Patients p
LEFT JOIN 
    Vitals_Logs v ON p.Patient_ID = v.Patient_ID;
    
-- Thao tác 4
UPDATE ER_Dashboard_View
SET Current_Heart_Rate = '80'
WHERE Patient_ID = 'BN001';