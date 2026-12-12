--/* VIEW для таблиц из прошлой практической */--
--/* 1 /*--
USE praktikaMain
CREATE VIEW LoginInfoView
AS
SELECT CONCAT(login, ' / ', password) AS [Логин / пароль],
	Role.name AS Роль
FROM LoginDetails
LEFT JOIN ROLE ON Role.role_id = LoginDetails.role_id

SELECT * FROM LoginInfoView ORDER BY Роль
GO
--/* 2 /*-- 
CREATE VIEW FurnisherView
AS
SELECT
	name AS Название,
	address AS Адрес
FROM Furnishers

SELECT * FROM FurnisherView ORDER BY Адрес
GO
--/* 3 /*-- 
USE chernovik
CREATE VIEW HistoryView
AS
SELECT
	name AS [Название товара],
	amount AS Количество,
	price AS Цена,
	date AS Дата
FROM History

SELECT * FROM HistoryView
GO
--/* 4 /*-- 
use chernovik
CREATE VIEW EmployeesView
AS
SELECT
	surname AS Фамилия,
	name_employees AS Имя,
	second_name AS Отчество,
	date_of_birth AS [Дата рождения],
	date_of_job AS [Дата начала работы],
	salary AS Зарплата
FROM Employees

SELECT * FROM EmployeesView
GO
--/* 5 /*-- 
CREATE VIEW ProcentView
AS
SELECT
	surname AS Фамилия,
	name AS Имя,
	bet AS Ставка,
	first_sum AS [Начальная сумма],
	month_sum AS [Месячная сумма],
	years AS [Лет/Год]
FROM PROCENT

SELECT * FROM ProcentView ORDER BY [Лет/Год]
GO
--/* DML запросы над каждой из виртуальных таблиц /*--
--/* № 1 /*--
--/* 1 /*--
USE praktikaMain
INSERT INTO FurnisherView(Название, Адрес)
VALUES ('АбобаСклад', 'Дома')

SELECT * from FurnisherView
--/* 2 /*-- 
UPDATE FurnisherView
SET Адрес = 'МПТ' WHERE Название = 'АбобаСклад'

SELECT * from FurnisherView
--/* № 2 /*--
--/* 3 /*--
SELECT * from History

USE chernovik
DELETE FROM HistoryView
WHERE [Название товара] = 'Гречка'
--/* 4 /*-- 
UPDATE HistoryView
SET Цена = 60 WHERE Количество < 150

SELECT * from History
--/* № 3 /*--
--/* 5 /*--
use chernovik
INSERT INTO EmployeesView(Фамилия, Имя,
	[Дата рождения], [Дата начала работы], Зарплата)
VALUES ('Test26', 'Test33',
	'1994-07-05', '2020-10-07', 67500)

SELECT * from EmployeesView
--/* 6 /*--
DELETE FROM EmployeesView
WHERE Фамилия LIKE 'с%'

SELECT * from EmployeesView
--/* № 4 /*--
--/* 7 /*--
UPDATE ProcentView
SET Ставка = 3.5
WHERE Ставка < 0.5

SELECT * FROM ProcentView
--/* 8 /*-- 
DELETE ProcentView
WHERE [Лет/Год] > 9

SELECT * FROM ProcentView
--/* Пользовательские функции /*--
--/* Скалярные функции /*--
--/* № 1 /*--
USE chernovik
CREATE OR ALTER FUNCTION NoTaxPrice (@price MONEY)
	RETURNS MONEY
	AS
	BEGIN
		DECLARE @GeneralPrice MONEY
		SELECT @GeneralPrice = SUM (@price * 0.87)
		RETURN @GeneralPrice
	END
GO

SELECT dbo.NoTaxPrice(57500.12);
--/* № 2 /*--
CREATE OR ALTER FUNCTION EndDateContract (@BeginDate DATE, @Days INT)
RETURNS VARCHAR(100)
AS
BEGIN
	DECLARE @Status VARCHAR(100)
	SET @Status = IIF (DATEADD(DAY, @Days, @BeginDate) > GETDATE(),'Действующий','Просроченный')
	RETURN @Status
END
GO

SELECT dbo.EndDateContract('1992-05-05', 500)
--/* Табличные функции /*--
--/* № 1 /*--
USE praktikaMain
CREATE FUNCTION Goods_info()
RETURNS TABLE
AS
RETURN(SELECT * FROM Goods)
GO

SELECT * FROM Goods_info()
--/* № 2 /*--
use chernovik
CREATE FUNCTION ContractsInfo()
RETURNS TABLE
AS
RETURN(
SELECT 
	IIF (DATEADD(DAY, days_ending, date_of_start) > GETDATE(),'Действующий','Просроченный') AS Статус,
	COUNT(*) AS Количество,
	AVG(summary) AS [Средняя стоимость],
	MIN(summary) AS [Минимальная стоимость],
	MAX(summary) AS [Максимальная стоимость],
	SUM(IIF(DATEADD(DAY, days_ending, date_of_start) > GETDATE(), summary, -summary)) AS [Прибыль/убыток],
	SUM(IIF(DATEADD(DAY, days_ending, date_of_start) > GETDATE(), summary, -summary) - IIF(DATEADD(DAY, days_ending, date_of_start) > GETDATE(), summary,-summary) * 0.13)
	AS [Прибыль/убыток с вычетом НДС (13%)],
	( (SELECT MAX(summary) FROM
 (SELECT top 50 percent summary FROM Contracts ORDER BY summary) AS bottomhalf)
 + (SELECT MIN(summary) FROM
  (SELECT top 50 percent summary FROM Contracts ORDER BY summary DESC) AS tophalf)) / 2 AS Медиана
FROM Contracts
GROUP BY 
  IIF (DATEADD(DAY, days_ending, date_of_start) > GETDATE(),'Действующий','Просроченный')
)
SELECT * FROM ContractsInfo()
