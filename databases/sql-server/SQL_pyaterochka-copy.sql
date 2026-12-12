/* Создаем базу данных и используем ее */
CREATE DATABASE pyaterochka
ON
( NAME = pyaterochka_dat,
	FILENAME = 'C:\SQLData\pyaterochka2.mdf',
	SIZE = 12,
	MAXSIZE = 50,
	FILEGROWTH = 5
)
LOG ON
( NAME = pyaterochka_log,
	FILENAME = 'C:\SQLData\pyaterochka1.ldf',
	SIZE = 6MB,
	MAXSIZE = 5025MB,
	FILEGROWTH = 5MB ) ;
USE pyaterochka;
GO

/* Создаем таблицы для базы данных и реализуем межтабличные связи */
CREATE TABLE Post (
	post_id INT IDENTITY (1, 1) PRIMARY KEY,
	name_post VARCHAR (18) NOT NULL,
	salary MONEY NOT NULL
);

CREATE TABLE Employees (
	employees_id INT IDENTITY (1, 1) PRIMARY KEY,
	post_id INT,
	surname VARCHAR (18) NOT NULL,
	name_employees VARCHAR (18) NOT NULL,
	second_name VARCHAR (18) NULL,
	date_of_birth DATE NOT NULL,
	address_employees VARCHAR (45) NOT NULL,
	FOREIGN KEY (post_id) REFERENCES Post (post_id)
);

CREATE TABLE Storage (
	storage_id INT IDENTITY (1, 1) PRIMARY KEY,
	employees_id INT,
	storage_name VARCHAR (35) NOT NULL,
	storage_address VARCHAR (35) NOT NULL,
	FOREIGN KEY (employees_id) REFERENCES Employees (employees_id)
);

CREATE TABLE Furnishers (
	furnishers_id INT IDENTITY (1, 1) PRIMARY KEY,
	furnishers_name VARCHAR (47) NOT NULL,
	furnishers_contacts VARCHAR (40) NOT NULL,
	furnishers_address VARCHAR (60) NOT NULL
);

CREATE TABLE Promotions (
	promotions_id INT IDENTITY (1, 1) PRIMARY KEY,
	promotions_name VARCHAR (45) NOT NULL,
	info VARCHAR (35) NOT NULL,
	bonuses REAL NOT NULL
);

CREATE TABLE Goods (
	goods_id INT IDENTITY (1, 1) PRIMARY KEY,
	storage_id INT,
	furnishers_id INT,
	promotions_id INT,
	goods_name VARCHAR (50) NOT NULL,
	goods_count INT NOT NULL,
	goods_price MONEY NOT NULL,
	FOREIGN KEY (storage_id) REFERENCES Storage (storage_id),
	FOREIGN KEY (furnishers_id) REFERENCES Furnishers (furnishers_id),
	FOREIGN KEY (promotions_id) REFERENCES Promotions (promotions_id)
);

CREATE TABLE Client (
	client_id INT IDENTITY (1, 1) PRIMARY KEY,
	client_address VARCHAR (35) NOT NULL,
	client_contacts VARCHAR (50) NOT NULL,
);

CREATE TABLE Order_ (
	order_id INT IDENTITY (1, 1) PRIMARY KEY,
	number_order INT NOT NULL
);

CREATE TABLE Delivery (
	delivery_id INT IDENTITY (1, 1) PRIMARY KEY,
	client_id INT,
	goods_id INT,
	order_id INT,
	number_delivery INT NOT NULL,
	FOREIGN KEY (client_id) REFERENCES Client (client_id),
	FOREIGN KEY (goods_id) REFERENCES Goods (goods_id),
	FOREIGN KEY (order_id) REFERENCES Order_ (order_id)
);

/* Использование всех функций ALTER в БД и таблицах */
ALTER DATABASE pyaterochka
MODIFY FILE
(
NAME = fiveterochka,
SIZE = 75MB,
FILEGROWTH = 20%
)
GO

ALTER TABLE Post
ADD info VARCHAR (55) NOT NULL;
GO
ALTER TABLE Employees
DROP COLUMN second_name;
GO
ALTER TABLE Storage
ALTER COLUMN storage_name VARCHAR (70) NOT NULL;
GO
ALTER TABLE Furnishers
DROP COLUMN furnishers_address;
GO
ALTER TABLE Promotions
ALTER COLUMN bonuses INT NOT NULL;
GO
ALTER TABLE Goods
ADD FOREIGN KEY (storage_id) REFERENCES Storage (storage_id);
GO
ALTER TABLE Client
ADD client_name VARCHAR (27) NULL;
GO
ALTER TABLE Order_
ADD info VARCHAR (200) NOT NULL;
GO
ALTER TABLE Delivery
ADD PRIMARY KEY (delivery_id);
GO

/* Реализация удаления всех таблиц и БД */
DROP DATABASE pyaterochka;
GO
DROP TABLE Post
GO
DROP TABLE Employees
GO
DROP TABLE Storage
GO
DROP TABLE Furnishers
GO
DROP TABLE Promotions
GO
DROP TABLE Goods
GO
DROP TABLE Client
GO
DROP TABLE Order_
GO
DROP TABLE Delivery
GO