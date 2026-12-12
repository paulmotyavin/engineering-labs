CREATE DATABASE praktikaMain
USE praktikaMain

CREATE TABLE Role (
	role_id INT IDENTITY (1, 1) PRIMARY KEY,
	name VARCHAR (30) NOT NULL
);

CREATE TABLE LoginDetails (
	loginDetails_id INT IDENTITY (1, 1) PRIMARY KEY,
	role_id INT,
	login VARCHAR (18) NOT NULL,
	password VARCHAR (15) NOT NULL
	FOREIGN KEY (role_id) REFERENCES Role (role_id)
);

CREATE TABLE Usеr (
	user_id INT IDENTITY (1, 1) PRIMARY KEY,
	loginDetails_id INT,
	surname VARCHAR (30) NOT NULL,
	name VARCHAR (30) NOT NULL,
	secondName VARCHAR (30) NULL,
	dateBirth DATE NOT NULL
	FOREIGN KEY (loginDetails_id) REFERENCES LoginDetails (loginDetails_id)
);

CREATE TABLE Ordеr (
	order_id INT IDENTITY (1, 1) PRIMARY KEY,
	user_id INT,
	number INT NOT NULL,
	FOREIGN KEY (user_id) REFERENCES Usеr (user_id)
);

CREATE TABLE Chеck (
	check_id INT IDENTITY (1, 1) PRIMARY KEY,
	order_id INT,
	name VARCHAR (25) NOT NULL,
	date DATE NOT NULL,
	total REAL NOT NULL
	FOREIGN KEY (order_id) REFERENCES Ordеr (order_id)
);

CREATE TABLE Furnishers (
	furnishers_id INT IDENTITY (1, 1) PRIMARY KEY,
	name VARCHAR (40) NOT NULL,
	address VARCHAR (75) NOT NULL
);

CREATE TABLE TypeOfGoods (
	type_id INT IDENTITY (1, 1) PRIMARY KEY,
	name VARCHAR (25) NOT NULL
);


CREATE TABLE Storage (
	storage_id INT IDENTITY (1, 1) PRIMARY KEY,
	user_id INT,
	furnishers_id INT,
	name VARCHAR (35) NOT NULL,
	address VARCHAR (75) NOT NULL,
	FOREIGN KEY (user_id) REFERENCES Usеr (user_id),
	FOREIGN KEY (furnishers_id) REFERENCES Furnishers (furnishers_id)
);

CREATE TABLE Goods (
	goods_id INT IDENTITY (1, 1) PRIMARY KEY,
	type_id INT,
	storage_id INT,
	name VARCHAR (30) NOT NULL,
	amount INT NOT NULL,
	price REAL NOT NULL,
	FOREIGN KEY (type_id) REFERENCES TypeOfGoods (type_id),
	FOREIGN KEY (storage_id) REFERENCES Storage (storage_id)
);

CREATE TABLE Purchase ( 
	purchase_id INT IDENTITY (1, 1) PRIMARY KEY,
	order_id INT,
	goods_id INT
	FOREIGN KEY (order_id) REFERENCES Ordеr (order_id),
	FOREIGN KEY (goods_id) REFERENCES Goods (goods_id)
);

select * from Storage
DROP TABLE Role
DROP TABLE GoodsStorage
DROP TABLE LoginDetails
DROP TABLE Storage
DROP TABLE Chеck
DROP TABLE Ordеr
DROP TABLE Purchase
DROP TABLE Goods
DROP TABLE Furnishers
DROP TABLE TypeOfGoods
DROP TABLE Usеr
DROP DATABASE praktikaMain

INSERT INTO Role (
	name
) VALUES 
	('Администратор'), 
	('Склад-менеджер'), 
	('Продавец'), 
	('Покупатель');

INSERT INTO LoginDetails (
	role_id,
	login,
	password
) VALUES 
	(1, 'demo1', 'demo-only1'), 
	(2, 'demo2', 'demo-only2'), 
	(3, 'demo3', 'demo-only3'), 
	(4, 'demo4', 'demo-only4');

SELECT * from LoginDetails

INSERT INTO Usеr (
	loginDetails_id,
	surname,
	name,
	secondName,
	dateBirth
) VALUES 
	(1, 'Test26', 'Test27', 'Test28', '1997-01-01'), 
	(2, 'Test29', 'Test30', 'Test31', '1902-04-05'), 
	(3, 'Test32', 'Test33', 'Test34', '1927-10-02'), 
	(4, 'Test35', 'Test36', 'Test37', '1996-09-09'), 
	(3, 'Test38', 'Test33', 'Test39', '1998-01-11'), 
	(2, 'Test40', 'Test41', 'Test42', '1992-12-12');


	INSERT INTO [dbo].[Usеr] ([surname], [name], [secondName], [dateBirth], [loginDetails_id], [loginDetails_id]) VALUES (@Фамилия, @Имя, @Отчество, @Дата рождения, @Логин, @Пароль);



INSERT INTO Ordеr (
	user_id,
	number
) VALUES 
	(6, 1), 
	(7, 2), 
	(8, 3), 
	(9, 4), 
	(10, 5), 
	(11, 6);


INSERT INTO Chеck (
	order_id,
	name,
	date,
	total
) VALUES 
	(5, 'Чек 1', '2023-04-01', 2000.50), 
	(6, 'Чек 2', '2023-04-02', 1500.00), 
	(7, 'Чек 3', '2023-04-03', 500.75), 
	(8, 'Чек 4', '2023-04-04', 3000.25), 
	(9, 'Чек 5', '2023-04-05', 100.50), 
	(10, 'Чек 6', '2023-04-06', 50.00);

INSERT INTO Furnishers (
	name,
	address
) VALUES 
	('ПоставщикАшан', 'asd'), 
	('ПоставщикЗавтра', 'gsdf'), 
	('СкладПоставщик 3', 'zxv,jghgdf'), 
	('ПоставщикОкей', 'asdfknbv'), 
	('ПоставщикСегодня', 'asdmnbvc'), 
	('ПоставкиВсегда', 'asdfmn');

INSERT INTO TypeOfGoods (
	name
) VALUES 
	('Продукты'), 
	('Бытовая техника'), 
	('Одежда'), 
	('Электроника'), 
	('Косметика'), 
	('Игрушки');

INSERT INTO Goods (
	type_id,
	storage_id,
	name,
	amount,
	price
)VALUES 
	(1, 6, 'Хлеб', 10, 50.25),  
	(2, 7, 'Холодильник', 5, 15000.00), 
	(3, 8, 'Куртка', 20, 5000.00), 
	(4, 9, 'Ноутбук', 10, 50000.00), 
	(5, 10, 'Шампунь', 100, 500.00), 
	(6, 12, 'Мяч', 40, 500.00);
	Select * from storage

INSERT INTO Storage (
	user_id,
	furnishers_id,
	name,
	address
) VALUES 
	(1, 1, 'Склад 1', 'Учебный адрес 568d'), 
	(2,2, 'Склад 2', 'Учебный адрес 06f6'), 
	(3,3, 'Склад 3', 'Учебный адрес 62d1'), 
	(4,4, 'Склад 4', 'Учебный адрес e56b'), 
	(8,5, 'Склад 5', 'Учебный адрес fcc5'), 
	(6,6, 'Склад 6', 'Учебный адрес fdd0');

	Select * from TypeOfGoods
	Select * from TypeOfGoods


INSERT INTO Purchase
(
	order_id,
	goods_id
) VALUES

	(1,16), 
	(2,2), 
	(3,3), 
	(4,6), 
	(5,7), 
	(6,15);

	Select * from Ordеr

	SELECT LoginDetails.loginDetails_id AS "ID", login AS "Логин", password AS "Пароль", Role.name "Роль" FROM dbo.LoginDetails  LEFT JOIN Role ON  LoginDetails.role_id = Role.role_id

	SELECT Storage.storage_id, Employees.surname,  Storage.storage_name, Storage.storage_address FROM Storage LEFT JOIN Employees ON Employees.employees_id = Storage.employees_id



SELECT user_id AS "ID", surname AS "Фамилия", name AS "Имя", secondName AS "Отчество", dateBirth AS "Дата рождения", LoginDetails.login AS "Логин", LoginDetails.password AS "Пароль"  FROM dbo.Usеr LEFT JOIN LoginDetails ON LoginDetails.loginDetails_id = Usеr.loginDetails_id

SELECT storage_id AS "ID", Storage.name AS "Название", Storage.address AS "Адрес", Usеr.surname AS "Фамилия", Furnishers.name AS "Поставщик" FROM dbo.Storage LEFT JOIN Usеr ON Usеr.user_id = Storage.user_id LEFT JOIN Furnishers ON Furnishers.furnishers_id = Storage.furnishers_id

SELECT goods_id, Goods.name, amount, price, TypeOfGoods.name, Storage.name FROM dbo.Goods LEFT JOIN TypeOfGoods ON Goods.type_id = TypeOfGoods.type_id LEFT JOIN Storage ON Storage.storage_id = Goods.storage_id


SELECT * FROM Goods


SELECT Goods.goods_id AS "ID", Goods.name AS "Название", Goods.amount AS "Количество", Goods.price AS "Цена", Ordеr.number AS "Заказ" FROM dbo.Purchase LEFT JOIN Ordеr ON Ordеr.order_id = Purchase.order_id LEFT JOIN Goods ON Goods.goods_id = Purchase.goods_id