-----------/* INNER JOIN */-----------
SELECT
	Goods.name,
	Goods.price,
	Goods.count,
	Furnishers.furnishers_id,
	Furnishers.name,
	Furnishers.address,
	Furnishers.contacts,
	Promotions.promotions_id,
	Promotions.name,
	Promotions.info,
	Promotions.bonuses,
	Storage.storage_id,
	Storage.name
FROM Goods
INNER JOIN Furnishers ON Furnishers.furnishers_id = Goods.furnishers_id
INNER JOIN Promotions ON Promotions.promotions_id = Goods.promotions_id
INNER JOIN Storage ON Storage.storage_id = Goods.storage_id

----------/* LEFT JOIN */----------
SELECT Goods.name,
       Goods.price,
       Furnishers.name,
       Furnishers.contacts,
       Promotions.name,
	   Storage.name
FROM Goods 
LEFT JOIN Furnishers ON Furnishers.furnishers_id = Goods.furnishers_id 
LEFT JOIN Promotions ON Promotions.name LIKE '2%'
LEFT JOIN Storage ON Storage.storage_id BETWEEN 11 AND 13
WHERE Furnishers.furnishers_id < 45;

---------/* RIGHT JOIN */----------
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

----------/* FULL JOIN */-----------
SELECT
	Goods.name,
	count,
	price,
	Promotions.name,
	Promotions.info,
	Furnishers.name,
	Storage.address
FROM Goods
	FULL JOIN Promotions
		ON Promotions.promotions_id = Goods.promotions_id
	FULL JOIN Furnishers
		ON price > 50
	FULL JOIN Storage
		ON count > 2000
WHERE Goods.goods_id IS NOT NULL OR
Promotions.promotions_id IS NOT NULL OR 
Storage.storage_id IS NOT NULL


----------/* CROSS JOIN */------------

SELECT
	Goods.name,
	count,
	price

FROM Goods
CROSS JOIN Promotions


SELECT * FROM Employees
CROSS JOIN Post

------------/* UNION */-------------

SELECT name, count
FROM Goods
UNION SELECT name, bonuses FROM Promotions

SELECT name + ' / ' + address AS 'Название и адрес'
FROM Employees
UNION SELECT name + ' / ' + address AS 'Название и адрес'  FROM Storage

-----------/* UNION ALL */-------------

SELECT name, address
FROM Furnishers
UNION ALL SELECT name, address FROM Storage

-----------/* EXCEPT */---------
SELECT name, count
FROM Goods
EXCEPT
SELECT name, storage_id
FROM Storage



CREATE DATABASE joins
use joins
CREATE TABLE Post (
	post_id INT IDENTITY (1, 1) PRIMARY KEY,
	name VARCHAR (18) NOT NULL,
	salary MONEY NOT NULL
);

CREATE TABLE Employees (
	employees_id INT IDENTITY (1, 1) PRIMARY KEY,
	post_id INT,
	surname VARCHAR (18) NOT NULL,
	name VARCHAR (18) NOT NULL,
	second_name VARCHAR (18) NULL,
	date_of_birth DATE NOT NULL,
	address VARCHAR (45) NOT NULL,
	FOREIGN KEY (post_id) REFERENCES Post (post_id)
);

CREATE TABLE Storage (
	storage_id INT IDENTITY (1, 1) PRIMARY KEY,
	employees_id INT,
	name VARCHAR (35) NOT NULL,
	address VARCHAR (35) NOT NULL,
	FOREIGN KEY (employees_id) REFERENCES Employees (employees_id)
);

CREATE TABLE Furnishers (
	furnishers_id INT IDENTITY (1, 1) PRIMARY KEY,
	name VARCHAR (47) NOT NULL,
	contacts VARCHAR (40) NOT NULL,
	address VARCHAR (60) NOT NULL
);

CREATE TABLE Promotions (
	promotions_id INT IDENTITY (1, 1) PRIMARY KEY,
	name VARCHAR (45) NOT NULL,
	info VARCHAR (35) NOT NULL,
	bonuses REAL NOT NULL
);

CREATE TABLE Goods (
	goods_id INT IDENTITY (1, 1) PRIMARY KEY,
	storage_id INT,
	furnishers_id INT,
	promotions_id INT,
	name VARCHAR (50) NOT NULL,
	count INT NOT NULL,
	price MONEY NOT NULL,
	FOREIGN KEY (storage_id) REFERENCES Storage (storage_id),
	FOREIGN KEY (furnishers_id) REFERENCES Furnishers (furnishers_id),
	FOREIGN KEY (promotions_id) REFERENCES Promotions (promotions_id)
);

CREATE TABLE Client (
	client_id INT IDENTITY (1, 1) PRIMARY KEY,
	address VARCHAR (35) NOT NULL,
	contacts VARCHAR (50) NOT NULL,
);

CREATE TABLE Order_ (
	order_id INT IDENTITY (1, 1) PRIMARY KEY,
	number INT NOT NULL
);

CREATE TABLE Delivery (
	delivery_id INT IDENTITY (1, 1) PRIMARY KEY,
	client_id INT,
	goods_id INT,
	order_id INT,
	number INT NOT NULL,
	FOREIGN KEY (client_id) REFERENCES Client (client_id),
	FOREIGN KEY (goods_id) REFERENCES Goods (goods_id),
	FOREIGN KEY (order_id) REFERENCES Order_ (order_id)
);