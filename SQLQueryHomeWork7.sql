-- USE master

USE Homework

CREATE TABLE Departments
(
	DepartmentID INT PRIMARY KEY IDENTITY,
	[Name] NVARCHAR(50)
)

CREATE TABLE Employees -- Key to Departments
(
	EmployeeId INT PRIMARY KEY IDENTITY,
	FirstName NVARCHAR(50) NOT NULL,
	LastName NVARCHAR(50) NOT NULL,
	Salary MONEY NOT NULL,
	DepartmentID INT NOT NULL,
	FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
)

DROP TABLE Departments
DROP TABLE Employees

INSERT INTO Departments ([Name]) VALUES
('Marketing'),
('Development'),
('IT'),
('Manegment')

INSERT INTO Employees (FirstName,LastName,Salary,DepartmentID) VALUES
('Yutaka','Daphnée',39626.02,1),
('Ginevra','Daigo',77371.80,2),
('Onyebuchi','Ursel',39359.43,4),
('Koenraad','Rayan',79254.91,1),
('Chandra','Jéferson',47902.80,3),
('Masud','Tayeb',54430.65,4),
('Rubens','Norair',5675.31,3),
('Chadwick','Kristoffer',62118.34,2),
('Petar','Chuks',34139.26,2)

-- # 1
DECLARE @departmentId INT
DECLARE @percentraise DECIMAL

SET @departmentId = 3
SET @percentraise = 10

SELECT * FROM Employees
UPDATE Employees
SET Salary = Salary + Salary * (@percentraise / 100)
WHERE DepartmentID = @departmentId
SELECT * FROM Employees
-- # 2
DECLARE @counter INT

SET @counter = 0

WHILE 1 = 1
BEGIN
	SET @counter +=1
	IF EXISTS(SELECT * FROM Employees WHERE EmployeeId = @counter)
		SELECT CONCAT(FirstName,' ',LastName) FROM Employees WHERE EmployeeId = @counter
	ELSE 
		BREAK
END
-- # 3
SELECT FirstName, LastName, Salary,
CASE
WHEN Salary < 65000 THEN 'Underworker'
WHEN Salary >= 65000 THEN 'Worker'
END
FROM Employees
-- # 4
DECLARE @moneyVariable MONEY

SET @moneyVariable = 50000.00

SELECT FirstName, LastName, Salary FROM Employees WHERE Salary > @moneyVariable

-- # 5
DECLARE @counter INT
SET @counter = 0

SELECT * FROM Employees
WHILE 1 = 1
BEGIN
	SET @counter +=1
	IF EXISTS(SELECT * FROM Employees WHERE EmployeeId = @counter)
		IF (SELECT Salary FROM Employees WHERE EmployeeId = @counter) > 6000
			UPDATE Employees
			SET Salary = Salary + (Salary * 0.05)
			WHERE EmployeeId = @counter
		ELSE 
			UPDATE Employees
			SET Salary = Salary + (Salary * 0.03)
			WHERE EmployeeId = @counter
	ELSE 
		BREAK
END
SELECT * FROM Employees
-- # 6
DECLARE @departmentCounter INT
DECLARE @departmentSalarySum MONEY
DECLARE @departmentName NVARCHAR(50)

SET @departmentCounter = 0
SET @departmentSalarySum = 0

WHILE 1 = 1
BEGIN
	SET @departmentCounter +=1
	IF EXISTS(SELECT * FROM Departments WHERE DepartmentId = @departmentCounter)
		BEGIN
			SET @departmentSalarySum = (SELECT SUM(Salary) FROM Employees WHERE DepartmentId = @departmentCounter);
			SET @departmentName = (SELECT [Name] FROM Departments WHERE DepartmentId = @departmentCounter);
			print(CONCAT(@departmentName, ': Total salary - ',TRIM(CAST(@departmentSalarySum AS CHAR))))
		END
	ELSE 
		BREAK
END
-- # 7
SELECT [Name], AVG(Salary) FROM Departments
JOIN Employees ON Employees.DepartmentID = Departments.DepartmentID
GROUP BY [Name]

SELECT * FROM Employees
JOIN Departments ON Employees.DepartmentID = Departments.DepartmentID
WHERE Salary > 
	(SELECT [AvgSalaryColumn] FROM
		(SELECT Departments.DepartmentID, AVG(Salary) AS [AvgSalaryColumn] FROM Departments
		JOIN Employees ON Employees.DepartmentID = Departments.DepartmentID
		GROUP BY Departments.DepartmentID HAVING AVG(Salary) > 55000)
	AS AvgSalary WHERE DepartmentID = Employees.DepartmentID) 
-- # 8
DECLARE @MinSalary MONEY
SET @MinSalary = 50000.00

SELECT * FROM Employees
DELETE Employees
FROM Employees
JOIN Departments ON Employees.DepartmentID = Departments.DepartmentID
WHERE [Name] = 'Manegment' AND Salary < @MinSalary
SELECT * FROM Employees
-- # 9
SELECT [Name], SUM(Salary) FROM Departments
JOIN Employees ON Employees.DepartmentID = Departments.DepartmentID
GROUP BY [Name]
-- # 10
DECLARE @companyAverage MONEY
SET @companyAverage = 50000.00

UPDATE Employees
SET Salary = @companyAverage
WHERE Salary IS NULL

-- Aditional Work --

-- USE master

CREATE DATABASE PCShop

-- DROP DATABASE PCShop

USE PCShop

/*
DROP TABLE Laptop
DROP TABLE PC
*/

CREATE TABLE Laptop
(
	id int IDENTITY PRIMARY KEY, 
	[model] varchar(60) NOT NULL, 
	processor_speed int NOT NULL, 
	price money NOT NULL, 
	[count] int NOT NULL 
)

insert into Laptop values 
('ASUS FX54', 10, 7500, 3), 
('Fila SLC1', 4, 2500, 5), 
('Lenovo C4554', 12, 15000, 12), 
('MAC PRO 13.3', 16, 23000, 1), 
('Xiamoi Note M13', 8, 12000, 7) 

create table PC 
( 
	id int IDENTITY PRIMARY KEY, 
	[model] varchar(60) NOT NULL, 
	processor_speed int NOT NULL, 
	price money NOT NULL, 
	[count] int NOT NULL 
) 

insert into PC values 
('PC ASUS FM12', 16, 6200, 11), 
('PC Lenovo ASXK12', 24, 4500, 2), 
('PC Apple 17.5', 18, 12500, 3), 
('PC Xiamoi PROBLOCK', 32, 28000, 9), 
('PC Hireson m123', 14, 11000, 15), 
('PC Hireson c111', 14, 1800, 15)

DECLARE @MODEL_NAME VARCHAR (20)
SET @MODEL_NAME = (SELECT [model] FROM Laptop
WHERE Price = (SELECT MAX(Price) FROM Laptop))
PRINT @MODEL_NAME

GO

DECLARE @LP_ID INT
DECLARE @MODEL_NAME VARCHAR (20)
SET @LP_ID = (SELECT id FROM Laptop
WHERE Price = (SELECT MIN(Price) FROM Laptop))
SET @MODEL_NAME = (SELECT [model] FROM Laptop WHERE id = @LP_ID)
PRINT @LP_ID
PRINT @MODEL_NAME

UPDATE Laptop SET Price = Price + Price * 0.10 WHERE Id = @LP_ID
