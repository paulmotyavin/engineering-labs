--/* Процедуры */--
--/* Пункт 1. */--
--/* № 1. 4 Процедуры для вывода */--
--/* 1 */--
USE joins
GO
CREATE PROCEDURE ProductInfo AS
SELECT
	Goods.name,
	count,
	price
FROM Goods
CROSS JOIN Promotions

EXEC ProductInfo
--/* 2 */--
CREATE PROCEDURE FullInfoProduct AS
SELECT 
	Goods.name,
	Goods.price,
	Storage.name,
	Promotions.bonuses,
	Furnishers.name
FROM
	Goods
	RIGHT JOIN Storage
		ON Goods.storage_id = Storage.storage_id
	RIGHT JOIN Promotions
		ON Goods.price > 100
	RIGHT JOIN Furnishers
		ON Furnishers.address LIKE 'Т%'
WHERE Storage.name = 'СкладПолюс'

EXEC FullInfoProduct
--/* 3 */--
USE praktikaMain
CREATE PROCEDURE FurnisherInfo AS
SELECT CONCAT(REPLACE(name, 'Поставщик', ''), ' ', address) AS [Полная информация о поставщике]
FROM Furnishers

EXEC FurnisherInfo
--/* 4 */--
CREATE PROCEDURE LoginDetailsInfo AS
SELECT CONCAT(login, ' / ', password) AS [Логин / пароль],
	Role.name AS Роль
FROM LoginDetails
LEFT JOIN ROLE ON Role.role_id = LoginDetails.role_id

EXEC LoginDetailsInfo
--/* № 2. Процедуры для 4 практической работы */--
--/* Post */--
--/* Add */--
USE pyaterochka;
GO
CREATE PROCEDURE AddPost
	@namePost VARCHAR(18),
	@salary MONEY
AS
INSERT INTO Post(name_post, salary)
VALUES(@namePost, @salary)

EXEC AddPost @namePost = 'Директор', @salary = '97000'
--/* Update */--
CREATE PROCEDURE UpdatePost
	@namePost VARCHAR(18),
	@salary MONEY
AS
UPDATE Post
SET name_post = @namePost,
salary = @salary

EXEC UpdatePost 'Владелец', 1500000
--/* Delete */--
CREATE PROCEDURE DeletePost
	@namePost VARCHAR(18)
AS
DELETE TOP(1) FROM Post
WHERE name_post = @namePost

EXEC DeletePost 'Владелец'

--/* Employees */--
--/* Add */--
CREATE PROCEDURE AddEmployee
	@post_id INT,
	@surname VARCHAR(18),
	@name_employees VARCHAR(18),
	@second_name VARCHAR (18),
	@date_of_birth DATE,
	@address_employees VARCHAR (45)
AS
INSERT INTO Employees(post_id, surname, name_employees, second_name, date_of_birth, address_employees)
VALUES(@post_id, @surname, @name_employees, @second_name, @date_of_birth, @address_employees)

EXEC AddEmployee @post_id = 4,
	@surname = 'Test11',
	@name_employees = 'Test12',
	@second_name = 'Test13',
	@date_of_birth = '19951020',
	@address_employees = 'Учебный адрес 70a9'
--/* Update */--
CREATE PROCEDURE UpdateEmployee
	@surname VARCHAR(18)
AS
UPDATE Employees
SET surname = @surname
WHERE name_employees LIKE 'а%'
EXEC UpdateEmployee 'Test43'
--/* Delete */--
CREATE PROCEDURE DeleteEmployee
	@date_of_birth DATE
AS
DELETE TOP(10) FROM Employees
WHERE date_of_birth = @date_of_birth

EXEC DeleteEmployee'19951020'
--/* Storage */--
--/* Add */--
CREATE PROCEDURE AddStorage
	@employees_id INT,
	@storage_name VARCHAR(35),
	@storage_address VARCHAR(35)
AS
INSERT INTO Storage(employees_id, name, storage_address)
VALUES(@employees_id, @storage_name, @storage_address)

EXEC AddStorage 145, 'СкладМпт', 'Учебный адрес f0bd'
--/* Update */--
CREATE PROCEDURE UpdateStorage
	@name VARCHAR(35),
	@address VARCHAR(35)
AS
UPDATE Storage
SET name = @name,
	storage_address = @address
WHERE name LIKE 'Склад%'

EXEC UpdateStorage 'СкладМПТ', 'Учебный адрес 83cd'
--/* Delete */--
CREATE PROCEDURE DeleteStorage
	@name VARCHAR(35)
AS
DELETE TOP(10) FROM Storage
WHERE name = @name
EXEC DeleteStorage 'Инфин'
--/* Furnishers */--
--/* Add */--
CREATE PROCEDURE AddFurnisher
	@name VARCHAR(47),
	@contacts VARCHAR(40),
	@address VARCHAR (60)
AS
INSERT INTO Furnishers(furnishers_name, furnishers_contacts, furnishers_address)
VALUES(@name, @contacts, @address)

EXEC AddFurnisher @name = 'ПоставщикМПТ',
	@contacts = 'example.invalid',
	@address = 'Учебный адрес ee4e'
--/* Update */--
CREATE PROCEDURE UpdateFurnisher
	@contacts VARCHAR(47),
	@name VARCHAR(40)
AS
UPDATE Furnishers
SET furnishers_contacts = @contacts
WHERE furnishers_name = 'ПоставщикМПТ'

EXEC UpdateFurnisher 'example.invalid','ПоставщикМПТ'
--/* Delete */--
CREATE PROCEDURE DeleteFurnisher
	@name VARCHAR(47)
AS
DELETE TOP(3) FROM Furnishers
WHERE furnishers_name = @name

EXEC DeleteFurnisher 'ПоставщикМПТ'
--/* Promotions */--
CREATE PROCEDURE AddPromotion
	@name VARCHAR(45),
	@info VARCHAR(35),
	@bonuses REAL
AS
INSERT INTO Promotions(promotions_name, info, bonuses)
VALUES(@name, @info, @bonuses)

EXEC AddPromotion 'То, что надо', 'Скидка на все молочные товары', 105
--/* Update */--
CREATE PROCEDURE UpdatePromotion
	@name VARCHAR(45),
	@bonuses VARCHAR(35)
AS
UPDATE Promotions
SET bonuses = @bonuses
WHERE promotions_name = @name

EXEC UpdatePromotion 'То, что надо', 1500
--/* Delete */--
CREATE PROCEDURE DeletePromotion
	@name VARCHAR(45),
	@bonuses REAL
AS
DELETE TOP(5) FROM Promotions
WHERE promotions_name = @name AND @bonuses < bonuses
EXEC DeletePromotion '8 марта', 5
--/* Goods */--
--/* Add */--
CREATE PROCEDURE AddGood
	@storage INT,
	@furnisher INT,
	@promotion INT,
	@name VARCHAR(50),
	@count INT,
	@price MONEY
AS
INSERT INTO Goods(storage_id, furnishers_id, promotions_id, goods_name, goods_count, goods_price)
VALUES(@storage, @furnisher, @promotion, @name, @count, @price)

EXEC AddGood @storage = 11,
	@furnisher = 48,
	@promotion = 59,
	@name = 'Мясо',
	@count = 1020,
	@price = 450.14
--/* Update */--
CREATE PROCEDURE UpdateGoods
	@name VARCHAR(50),
	@count INT,
	@price MONEY
AS
UPDATE Goods
SET goods_name = @name,
	goods_count = @count,
	goods_price = @price
WHERE goods_price > 60

EXEC UpdateGoods 'Квас', 750, 50
--/* Delete */--
CREATE PROCEDURE DeleteGood
	@name VARCHAR(50)
AS
DELETE TOP(2) FROM Goods
WHERE @name LIKE 'ч%'

EXEC DeletePromotion 'Чипсы'
--/* Client */--
--/* Add */--
CREATE PROCEDURE AddClient
	@address VARCHAR(35),
	@contacts VARCHAR(50)
AS
INSERT INTO Client(client_address, client_contacts)
VALUES(@address, @contacts)

EXEC AddClient 'Учебный адрес a5c2', '@demo'
--/* Update */--
CREATE PROCEDURE UpdateClient
	@contacts VARCHAR(50) 
AS
UPDATE Client
SET client_contacts = @contacts
WHERE client_contacts LIKE '@%'

EXEC UpdateClient 'example.invalid'
--/* Delete */--
CREATE PROCEDURE DeleteClient
	@address VARCHAR(35)
AS
DELETE TOP(2) FROM Client
WHERE @address != client_address
EXEC DeleteClient [Можайск, пер. Балканская, 40]
--/* Order_ */--
--/* Add */--
CREATE PROCEDURE AddOrder
	@number_order INT
AS
INSERT INTO Order_(number_order)
VALUES(@number_order)

EXEC AddOrder 150141
--/* Update */--
CREATE PROCEDURE UpdateOrder
	@number INT 
AS
UPDATE Order_
SET number_order = @number
WHERE number_order < 70000

EXEC UpdateOrder 153462
--/* Delete */--
CREATE PROCEDURE DeleteOrder
	@number INT
AS
DELETE TOP(4) FROM Order_
WHERE @number = number_order

EXEC DeleteOrder @number = 60015
--/* Delivery */--
--/* Add */--
CREATE PROCEDURE AddDelivery
	@client INT,
	@goods INT,
	@order INT,
	@number INT
AS

INSERT INTO Delivery(client_id, goods_id, order_id, number_delivery)
VALUES(@client, @goods, @order, @number)

EXEC AddDelivery 69, 94, 79, 463524475
--/* Update */--
CREATE PROCEDURE UpdateDelivery
	@client INT,
	@goods INT,
	@order INT,
	@number INT 
AS
UPDATE Delivery
SET client_id = @client,
	goods_id = @goods,
	order_id = @order,
	number_delivery = @number
WHERE number_delivery > 5600
select * from Delivery
EXEC UpdateDelivery 69, 94, 79, 777
--/* Delete */--
CREATE PROCEDURE DeleteDelivery
	@number INT
AS
DELETE TOP(7) FROM Delivery
WHERE @number < number_delivery

EXEC DeleteClient 5
--/* № 3. Таблица с ролью "Истории" */--
use chernovik
CREATE TABLE Goods (
	goods_id INT IDENTITY (1, 1) PRIMARY KEY,
	name VARCHAR (30) NOT NULL,
	amount INT NOT NULL,
	price REAL NOT NULL,
	date DATE NOT NULL
);

CREATE TABLE History (
	goods_id INT IDENTITY (1, 1) PRIMARY KEY,
	name VARCHAR (30) NOT NULL,
	amount INT NOT NULL,
	price REAL NOT NULL,
	date DATE NOT NULL
);

CREATE TRIGGER HistoryTrigger
ON Goods
AFTER INSERT
AS
BEGIN
INSERT INTO History
SELECT name, amount, price, date
FROM inserted
END

ENABLE TRIGGER HistoryTrigger ON Goods

CREATE PROCEDURE AddGood
	@name VARCHAR(30),
	@amount INT,
	@price REAL,
	@date DATE
AS
INSERT INTO Goods(name, amount, price, date)
VALUES(@name, @amount, @price, @date)

EXEC AddGood 'Гречка1278', 750, 11, '20230405'

SELECT * from History
--/* № 4. Возврат общей суммы товаров RETURN */--
USE chernovik
GO
CREATE PROCEDURE GetGeneralPrice
@date DATE
AS
BEGIN
DECLARE @price MONEY
SELECT @price = SUM (price)
FROM History
WHERE DATEPART(month, @date) = DATEPART(month, date) 
RETURN @price
END;

DECLARE @GeneralPrice MONEY
EXEC @GeneralPrice = GetGeneralPrice '1963-05-05'
PRINT CONCAT('Общая сумма за определенный месяц: ', @GeneralPrice, 'руб.')

--/* Пункт 2. */--
--/* Таблица Удаленных товаров */--
CREATE TABLE Removing (
	goods_id INT IDENTITY (1, 1) PRIMARY KEY,
	name VARCHAR (30) NOT NULL,
	amount INT NOT NULL,
	price REAL NOT NULL,
	date DATE NOT NULL
);

CREATE TRIGGER RemovingGoods
ON Goods
INSTEAD OF DELETE
AS
BEGIN
SET IDENTITY_INSERT Removing ON
	INSERT INTO Removing (goods_id, name, amount, price, date)
	SELECT goods_id, name, amount, price, date FROM deleted;
SET IDENTITY_INSERT Removing OFF
END

ENABLE TRIGGER RemovingGoods ON Goods

DELETE FROM Goods where name = 'Гречка1278'

CREATE TRIGGER RemovingDeleted
ON Removing
INSTEAD OF DELETE
AS
BEGIN
ALTER TABLE Goods DISABLE TRIGGER RemovingGoods;
	DELETE FROM Goods
WHERE goods_id = (SELECT goods_id FROM deleted)
ALTER TABLE Goods ENABLE TRIGGER RemovingGoods;
END

ENABLE TRIGGER RemovingDeleted ON Removing

DELETE FROM Removing where name = 'Гречка1278'
select * from goods
CREATE TRIGGER UpdateGoodsRemove
ON Goods
AFTER UPDATE
AS
BEGIN
  SET IDENTITY_INSERT Removing ON;
  INSERT INTO Removing (goods_id, name, amount, price, date)
  SELECT goods_id, name, amount = (amount - (SELECT amount from deleted))* -1, price, date FROM inserted
  WHERE (amount < (SELECT amount FROM deleted WHERE deleted.goods_id = inserted.goods_id))
  OR (price < (SELECT price FROM deleted WHERE deleted.goods_id = inserted.goods_id));
  SET IDENTITY_INSERT Removing OFF;
END;
DROP TRIGGER UpdateGoodsRemove
ENABLE TRIGGER UpdateGoodsRemove ON Goods

UPDATE Goods
SET name = 'Гречка1278',
amount = 300,
price = 3
WHERE goods_id = 36
SELECT * from removing
SELECT * from Goods

CREATE PROCEDURE GoodBack
	@id INT
AS
BEGIN
ALTER TABLE Removing DISABLE TRIGGER RemovingDeleted;
ALTER TABLE Goods DISABLE TRIGGER UpdateGoodsRemove;
    DECLARE @GoodsId INT
    SELECT @GoodsId = goods_id
    FROM Removing
    WHERE @id = goods_id

IF @GoodsId = @id
BEGIN
	UPDATE Goods
    SET amount = amount + (SELECT amount from Removing WHERE goods_id = @id)
    WHERE goods_id = @id
END
ELSE 
BEGIN
	INSERT INTO Goods
    (name, amount, price, date)
    SELECT name, amount, price, date FROM Removing
END
DELETE FROM Removing
WHERE goods_id = @id
ALTER TABLE Goods ENABLE TRIGGER UpdateGoodsRemove;
ALTER TABLE Removing ENABLE TRIGGER RemovingDeleted;
END

EXEC GoodBack 36
select * from removing
SELECT * from goods