/* Использование INSERT для заполнения таблиц информацией */
INSERT INTO Post (
	name,
	salary
) OUTPUT inserted.post_id,
inserted.name,
inserted.salary
VALUES
	('Администратор', 120590),
	('Кассир', 50690),
	('Консультант', 45543),
	('Грузчик', 41680),
	('Уборщик', 35750),
	('Супервайзер', 95250);
GO

INSERT INTO Employees (
	post_id,
	surname,
	name,
	second_name,
	date_of_birth,
	address
) OUTPUT 
inserted.employees_id,
inserted.post_id,
inserted.surname,
inserted.name,
inserted.second_name,
inserted.date_of_birth,
inserted.address
VALUES
	(1,'Test01', 'Test02', NULL, '19940603', 'Учебный адрес cba8'),
	(2,'Test03', 'Test04', 'Test05', '19960526', 'Учебный адрес 49fe'),
	(3,'Test06', 'Test07', NULL, '19990420', 'Учебный адрес 1762'),
	(5,'Test08', 'Test09', 'Test10', '19830402', 'Учебный адрес b087'),
	(4,'Test11', 'Test12', 'Test13', '19951020', 'Учебный адрес 70a9'),
	(5,'Test14', 'Test15', NULL, '19950303', 'Учебный адрес 5e26');
GO

INSERT INTO [dbo].[Storage](
	[employees_id],
	[name],
	[address]
) OUTPUT inserted.storage_id,
inserted.employees_id,
inserted.name,
inserted.address
VALUES
	(4, 'СкладТраст', 'Учебный адрес 4b87'),
	(3, 'СкладАльфа', 'Учебный адрес 74ce'),
	(2, 'СкладПолюс', 'Учебный адрес edd0'),
	(1, 'ГУДСКЛАД', 'Учебный адрес c19c'),
	(5, 'ВиоСклад', 'Учебный адрес 55b4'),
	(6, 'Инфин', 'Учебный адрес 68d4');
GO


INSERT INTO Furnishers(
	name,
	contacts,
	address
) OUTPUT inserted.furnishers_id,
inserted.name,
inserted.contacts,
inserted.address
VALUES
	('Комион', 'example.invalid', 'Учебный адрес 3133'),
	('Микитко', 'example.invalid', 'Учебный адрес ad4a'),
	('Поставщикват', 'example.invalid', 'Учебный адрес bbf1'),
	('Кассия', 'example.invalid', 'Учебный адрес 2267'),
	('ЛУана', 'example.invalid', 'Учебный адрес 7535'),
	('Аурика', 'example.invalid', 'Учебный адрес 85a6');
GO

INSERT INTO Promotions (
	name,
	info,
	bonuses
) OUTPUT inserted.promotions_id,
inserted.name,
inserted.info,
inserted.bonuses
VALUES
	('2+2 = 5', '4 йогурт + 1', 5.4),
	('2+1', '2 напитка + 1 булочка', 43.1),
	('РАСПРОДАЖА НА ВСЁ', 'скидка 10% до конца марта', 37.5),
	('Вечер на славу', 'После 20:00 -30%', 0),
	('Татьянин день', 'Скидка 50 %', 14.6),
	('8 марта', '15% на косметику', 60.2);
GO

INSERT INTO Client (
	address,
	contacts
) OUTPUT inserted.client_id,
inserted.address,
inserted.contacts
VALUES
	('Учебный адрес 24a1', '00000000000'),
	('Учебный адрес 26bf', '00000000000'),
	('Учебный адрес 507b', '00000000000'),
	('Учебный адрес a31a', '00000000000'),
	('Учебный адрес ff90', '00000000000'),
	('Учебный адрес 2c25', '00000000000');
GO

INSERT INTO Order_ (
	number
) OUTPUT inserted.order_id,
inserted.number
VALUES
	(702218),
	(034814),
	(244365),
	(575433),
	(060015),
	(554101);
GO

INSERT INTO [dbo].[Goods](
	[storage_id],
	[furnishers_id],
	[promotions_id],
	[name],
	[count],
	[price]
) OUTPUT inserted.goods_id,
inserted.storage_id,
inserted.furnishers_id,
inserted.promotions_id,
inserted.name,
inserted.count,
inserted.price
VALUES
	(1, 6, 1, 'Йогурт', 3513, 37.5),
	(2, 5, 2, 'Молоко', 7512, 69.9),
	(3, 3, 3, 'Колбаса', 956, 245.7),
	(4, 4, 4, 'Гречка', 4159, 39.5),
	(5, 1, 5, 'Напитки', 6301, 89),
	(6, 2, 6,'Рыба', 1995, 340.1);
GO

INSERT INTO Delivery(
	client_id,
	goods_id,
	order_id,
	number
) OUTPUT inserted.delivery_id,
inserted.client_id,
inserted.goods_id,
inserted.order_id,
inserted.number
VALUES
	(1, 3, 5, 5630),	
	(2, 3, 4, 7070),
	(4, 2, 3, 1510),
	(3, 1, 2, 5624),
	(5, 4, 1, 1953),
	(3, 5, 6, 0957);
GO

/* Использование оператора SELECT для запроса данных */
/* Вывод всей информации по каждой таблице */
SELECT * FROM Post;
SELECT * FROM Employees;
SELECT * FROM Storage;
SELECT * FROM Furnishers;
SELECT * FROM Promotions;
SELECT * FROM Client;
SELECT * FROM Order_;
SELECT * FROM Delivery;
GO

/* Использование SELECT для вывода разными способами */

SELECT goods_name FROM goods;
GO
SELECT * FROM goods where goods_name = 'Гречка';
GO
SELECT surname, name_employees, second_name FROM Employees;
GO
SELECT client_address, client_contacts FROM Client 
GO
SELECT * FROM Employees
WHERE date_of_birth BETWEEN '01.01.1980' AND '01.01.1995';
GO
SELECT * FROM Promotions
WHERE promotions_name LIKE '2%'
GO
SELECT * FROM Client
WHERE client_contacts LIKE '89651______'
GO
SELECT * FROM Goods
Order by goods_name ASC;
GO
SELECT * FROM Goods
Order by goods_name DESC;
GO

/* Обновление данных в таблице путем UPDATE */

UPDATE Post
SET salary = 50000
WHERE salary > 44000;
SELECT * FROM Post;

UPDATE Goods
SET goods_name = 'Чипсы',
goods_price = 59.9;
SELECT * FROM Goods

UPDATE Employees
SET second_name = 'Test47'
SELECT * FROM Employees

/* Удаление данных с помощью DELETE */

DELETE TOP(1) FROM Post
WHERE name_post LIKE 'К%'
SELECT * FROM Post

DELETE TOP(2) PERCENT FROM Furnishers
WHERE furnishers_id LIKE '4%'
SELECT * FROM Furnishers

DELETE TOP(5) FROM Delivery
WHERE number_delivery LIKE '5%'
SELECT * FROM Delivery

TRUNCATE TABLE Post;
TRUNCATE TABLE Employees;
TRUNCATE TABLE Storage;
TRUNCATE TABLE Furnishers;
TRUNCATE TABLE Promotions;
TRUNCATE TABLE Goods;
TRUNCATE TABLE Client;
TRUNCATE TABLE Order_;
TRUNCATE TABLE Delivery;