----/* Встроенные и агрегатные функции */----
----/* ПУНКТ 1. */-----
USE praktikaMain
--/*Строки*/--
SELECT UPPER(REVERSE(name)) AS Товар,
		CONCAT(price, ' - ', amount) AS [Цена - количество]

FROM Goods
ORDER BY Товар

SELECT RIGHT(name, 6) AS [Название товара],
		REPLACE (price, 5, 1) AS Цена

FROM Goods
ORDER BY Цена

--/*Числа*/--
SELECT ROUND(price, -1) AS Цена,
		SQUARE (amount) AS [Количество в квадрате]

FROM Goods

SELECT CEILING(price) AS Цена,
		SQRT (amount) AS [Количество в квадратном корне],
		RAND (goods_id) AS [Случайный ключ таблицы]

FROM Goods
--/*Дата и время*/--
SELECT surname AS Фамилия,
		CONCAT(YEAR(dateBirth), ' / ',
		MONTH(dateBirth), ' / ',
		DAY(dateBirth)) AS 'Год / месяц / день'

FROM Usеr

SELECT surname AS Фамилия,
	    name AS Имя,
		DATENAME(MONTH, dateBirth) AS [Месяц рождения],
		DATEDIFF(YEAR, dateBirth, GETDATE()) AS [Возраст в годах]

FROM Usеr

--/*CASE и IIF*/--
SELECT name as [Товар], amount [Количество],
	CASE price
		WHEN 86.5 THEN 'Дёшево'
		WHEN 500 THEN 'Средне'
		ELSE 'Дорого'
	END AS [Цена товара]
FROM Goods

SELECT name as [Товар], amount [Количество],
	IIF(price > 500, 'Дорого', 'Дешево')
FROM Goods
---/* ПУНКТ 2. */----
CREATE DATABASE chernovik
use chernovik

CREATE TABLE Employees (
	employees_id INT IDENTITY (1, 1) PRIMARY KEY,
	surname VARCHAR (18) NOT NULL,
	name_employees VARCHAR (18) NOT NULL,
	second_name VARCHAR (18) NULL,
	date_of_birth DATE NOT NULL,
	date_of_job DATE NOT NULL,
	salary DECIMAL(7,2)
);

INSERT INTO Employees (
	surname,
	name_employees,
	second_name,
	date_of_birth,
	date_of_job,
	salary
) 
VALUES
	('Test01', 'Test02', NULL, '1994-06-03', '2001-12-03', 87272.54),
	('Test03', 'Test04', 'Test05', '1996-05-26', '2013-10-03', 90592.24),
	('Test06', 'Test07', NULL, '1999-04-20', '1900-07-28', 165746.76),
	('Test08', 'Test09', 'Test10', '1983-04-02', '1991-05-18', 87696.81),
	('Test11', 'Test12', 'Test13', '1995-10-20', '2018-11-01', 30034.98),
	('Test14', 'Test15', NULL, '1995-03-03', '1996-03-03', 162911.22),
	('Test16', 'Test17', NULL, '1994-06-14', '2007-05-16', 94978.75),
	('Test18', 'Test19', 'Test20', '1975-05-22', '2020-07-03', 100395.98),
	('Test21', 'Test22', 'Test23', '1901-01-10', '1996-03-07', 125423.68),
	('Test24', 'Test25', NULL, '1989-10-07', '2002-07-05', 63067.30);
GO

SELECT CONCAT(surname, ' ', name_employees, ' ', second_name) AS ФИО,
		DATEDIFF(YEAR, date_of_birth, GETDATE()) AS Возраст,
		DATEDIFF(YEAR, date_of_job, GETDATE()) AS Стаж,
		salary* 12 AS Заработок
FROM Employees
ORDER BY Стаж DESC

---/* ПУНКТ 3. */----
---/* Задание № 1 */----
CREATE TABLE Contracts (
	contract_id INT IDENTITY (1, 1) PRIMARY KEY,
	date_of_start DATE NOT NULL,
	days_ending INT NOT NULL,
	summary DECIMAL(10,2)
);

INSERT INTO Contracts (
	date_of_start,
	days_ending,
	summary
) OUTPUT 
inserted.date_of_start,
inserted.days_ending,
inserted.summary
VALUES
	('2022-07-22', 265, 87272.54),
	('2021-09-18', 900, 90592.24),
	('2022-03-22', 853, 15746.76),
	('2023-04-05', 56, 87696.81),
	('2019-11-19', 1200, 30034.98),
	('2022-01-22', 458, 62911.22),
	('2020-11-20', 770, 94978.75)
GO

SELECT 
	IIF (DATEADD(DAY, days_ending, date_of_start) > GETDATE(),'Действующий','Просроченный') AS Статус,
	COUNT(*) AS Количество,
	AVG(summary) AS [Средняя стоимость],
	MIN(summary) AS [Минимальная стоимость],
	MAX(summary) AS [Максимальная стоимость],
	SUM(IIF(DATEADD(DAY, days_ending, date_of_start) > GETDATE(), summary, -summary)) AS [Прибыль/убыток],
	SUM(IIF(DATEADD(DAY, days_ending, date_of_start) > GETDATE(), summary, -summary) - IIF(DATEADD(DAY, days_ending, date_of_start) > GETDATE(), summary,-summary) * 0.13)  AS [Прибыль/убыток с вычетом НДС (13%)],
	( (SELECT MAX(summary) FROM
 (SELECT top 50 percent summary FROM Contracts ORDER BY summary) AS bottomhalf)
 + (SELECT MIN(summary) FROM
  (SELECT top 50 percent summary FROM Contracts ORDER BY summary DESC) AS tophalf)) / 2 AS Медиана
FROM Contracts
GROUP BY 
  IIF (DATEADD(DAY, days_ending, date_of_start) > GETDATE(),'Действующий','Просроченный')

---/* Задание № 2 */----
CREATE TABLE PROCENT (
	procent_id INT IDENTITY (1, 1) PRIMARY KEY,
	surname VARCHAR (18) NOT NULL,
	name VARCHAR (18) NOT NULL,
	bet FLOAT  NOT NULL,
	first_sum DECIMAL(12,2),
	month_sum DECIMAL(12,2),
	years INT
);
INSERT INTO PROCENT(
	surname,
	name,
	bet,
	first_sum,
	month_sum,
	years
) 
VALUES
	('Test01', 'Test02',  0.3, 5000,250,45),
	('Test03', 'Test04', 0.5, 12750,571,10),
	('Test06', 'Test07', 7, 45000,2750,8),
	('Test08', 'Test09', 0.2, 250,20,2),
	('Test11', 'Test12', 0.1, 76314,4000,4),
	('Test14', 'Test15', 0.3, 19780,1700,6),
	('Test16', 'Test17', 0.45, 5342,950,15),
	('Test18', 'Test19', 0.65, 9560,1100,12),
	('Test21', 'Test22', 0.2, 1542,325,10),
	('Test24', 'Test25', 0.12, 1257,500,5);
GO

SELECT
	surname,
	name,
	years,
	bet,
	first_sum,
	month_sum,
	ROUND(month_sum * (((POWER((1 + bet / 100 / 12), years * 12)) - 1) / (bet / 100 / 12)) + 
    first_sum * POWER((1 + bet / 100 / 12), years * 12), 2) AS [Сложный процент],
	ROUND(month_sum * (((POWER((1 + bet / 100 / 12), years * 12)) - 1) / (bet / 100 / 12)) + 
    first_sum * POWER((1 + bet / 100 / 12), years * 12), 2) - first_sum AS [Заработано с самого начала],
	SUM((ROUND(month_sum * (((POWER((1 + bet / 100 / 12), years * 12)) - 1) / (bet / 100 / 12)) + first_sum * POWER((1 + bet / 100 / 12), years * 12), 2) + ROUND(month_sum * (((POWER((1 + bet / 100 / 12), years * 12)) - 1) / (bet / 100 / 12)) + 
    first_sum * POWER((1 + bet / 100 / 12), years * 12), 2) - first_sum)/2) AS [Среднее значение]
FROM PROCENT
GROUP BY surname, name, years, bet, first_sum,month_sum