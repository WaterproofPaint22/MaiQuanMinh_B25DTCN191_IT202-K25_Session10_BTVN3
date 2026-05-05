CREATE TABLE Departments (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(100)
);

CREATE TABLE Invoices (
    Invoice_ID INT PRIMARY KEY,
    Patient_ID INT,
    Dept_ID INT,
    Amount DECIMAL(10, 2)
);

INSERT INTO Departments VALUES (1, 'Nội'), (2, 'Ngoại');
INSERT INTO Invoices VALUES (101, 1, 1, 500.00), (102, 2, 1, 300.00), (103, 3, 2, 1000.00);

CREATE VIEW Patient_Invoice_View AS
SELECT 
    p.Patient_ID,
    p.Full_Name,
    d.Dept_Name,
    i.Amount
FROM Patients p
JOIN Invoices i ON p.Patient_ID = i.Patient_ID
JOIN Departments d ON i.Dept_ID = d.Dept_ID;

SELECT * FROM Patient_Invoice_View;

CREATE VIEW Department_Revenue_View AS
SELECT 
    d.Dept_Name,
    COUNT(DISTINCT p.Patient_ID) AS Total_Patients,
    SUM(i.Amount) AS Total_Revenue
FROM Departments d
LEFT JOIN Invoices i ON d.Dept_ID = i.Dept_ID
LEFT JOIN Patients p ON i.Patient_ID = p.Patient_ID
GROUP BY d.Dept_Name;

SELECT * FROM Department_Revenue_View;

UPDATE Department_Revenue_View
SET Total_Revenue = Total_Revenue + 100
WHERE Dept_Name = 'Nội';