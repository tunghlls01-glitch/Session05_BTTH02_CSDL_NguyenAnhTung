create database session05_btth02;
use session05_btth02;

CREATE TABLE Employees (
    EmpId INT PRIMARY KEY,
    EmpName VARCHAR(100) NOT NULL,
    Salary INT,
    DeptId INT,
    Phone VARCHAR(15) UNIQUE
);

INSERT INTO Employees (EmpId, EmpName, Salary, DeptId, Phone)
VALUES
(101, 'Nguyễn Thị Mai', 800, 1, '0901112233'),
(102, 'Trần Văn Hùng', 400, 2, '0912223344'),
(103, 'Lê Hoàng Phúc', 1500, 1, '0923334455'),
(104, 'Nguyễn Tuấn Anh', 2500, 3, '0934445566'),
(105, 'Phạm Trà My', 600, 2, '0945556677');
-- B1
SELECT * FROM Employees 
WHERE Salary > 800;
-- B2
SELECT * FROM Employees
WHERE Salary BETWEEN 500 AND 1500;
-- B3 
SELECT * FROM Employees
WHERE DeptId IN (1,3);
-- B4 
SELECT * FROM Employees
WHERE EmpName LIKE 'Nguyễn%';
-- B5
SELECT EmpId, EmpName, Salary,
CASE
	WHEN Salary < 500 THEN 'Thực tập'
    WHEN Salary < 1000 THEN 'Nhân viên'
    WHEN Salary < 2000 THEN 'Trưởng nhóm'
    ELSE 'Quản lý'
END AS SalaryLevel
FROM Employees;

