-- 1. Tạo bảng Khoa
CREATE TABLE Departments (
    Department_ID INT PRIMARY KEY,
    Department_Name VARCHAR(100)
);

-- 2. Tạo bảng Bệnh nhân (có liên kết với Khoa)
CREATE TABLE Patients (
    Patient_ID INT PRIMARY KEY,
    Full_Name VARCHAR(100),
    Department_ID INT,
    FOREIGN KEY (Department_ID) REFERENCES Departments(Department_ID)
);

-- 3. Tạo bảng Hóa đơn (liên kết với Bệnh nhân)
CREATE TABLE Invoices (
    Invoice_ID INT PRIMARY KEY,
    Patient_ID INT,
    Amount DECIMAL(10, 2),
    FOREIGN KEY (Patient_ID) REFERENCES Patients(Patient_ID)
);

-- Chèn dữ liệu mẫu
INSERT INTO Departments VALUES (1, 'Nội'), (2, 'Ngoại'), (3, 'Nhi');

INSERT INTO Patients VALUES 
(1, 'Bệnh nhân A', 1), (2, 'Bệnh nhân B', 1), 
(3, 'Bệnh nhân C', 2), (4, 'Bệnh nhân D', 3);

INSERT INTO Invoices VALUES 
(1, 1, 500.00), (2, 2, 300.00), 
(3, 3, 1200.00), (4, 4, 150.00);
CREATE VIEW Department_Revenue_View AS
SELECT 
    d.Department_Name,
    COUNT(p.Patient_ID) AS Total_Patients,
    SUM(i.Amount) AS Total_Revenue
FROM Departments d
LEFT JOIN Patients p ON d.Department_ID = p.Department_ID
LEFT JOIN Invoices i ON p.Patient_ID = i.Patient_ID
GROUP BY d.Department_Name;
SELECT * FROM Department_Revenue_View;
UPDATE Department_Revenue_View 
SET Total_Revenue = 1000.00 
WHERE Department_Name = 'Nội';