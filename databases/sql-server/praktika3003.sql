CREATE DATABASE praktika
USE praktika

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
	address_employees VARCHAR (50) NOT NULL,
	FOREIGN KEY (post_id) REFERENCES Post (post_id)
);

CREATE TABLE Storage (
	storage_id INT IDENTITY (1, 1) PRIMARY KEY,
	employees_id INT,
	storage_name VARCHAR (35) NOT NULL,
	storage_address VARCHAR (50) NOT NULL,
	FOREIGN KEY (employees_id) REFERENCES Employees (employees_id)
);



INSERT INTO Post (
	name_post,
	salary
) OUTPUT inserted.post_id,
inserted.name_post,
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
	name_employees,
	second_name,
	date_of_birth,
	address_employees
) OUTPUT 
inserted.employees_id,
inserted.post_id,
inserted.surname,
inserted.name_employees,
inserted.second_name,
inserted.date_of_birth,
inserted.address_employees
VALUES
	(1, 'Test01', 'Test02', NULL, '19940603', 'Учебный адрес cba8'),
	(2, 'Test03', 'Test04', 'Test05', '19960526', 'Учебный адрес 49fe'),
	(1, 'Test06', 'Test07', NULL, '19990420', 'Учебный адрес 1762'),
	(1, 'Test08', 'Test09', 'Test10', '19830402', 'Учебный адрес b087'),
	(4, 'Test11', 'Test12', 'Test13', '19951020', 'Учебный адрес 70a9'),
	(5, 'Test14', 'Test15', NULL, '19950303', 'Учебный адрес 5e26');
GO


INSERT INTO [dbo].[Storage](
	[employees_id],
	[storage_name],
	[storage_address]
) OUTPUT inserted.storage_id,
inserted.employees_id,
inserted.storage_name,
inserted.storage_address
VALUES
	(5, 'СкладТраст', 'Учебный адрес 4b87'),
	(4, 'СкладАльфа', 'Учебный адрес 74ce'),
	(3, 'СкладПолюс', 'Учебный адрес edd0'),
	(5, 'ГУДСКЛАД', 'Учебный адрес c19c'),
	(2, 'ВиоСклад', 'Учебный адрес 55b4'),
	(1, 'Инфин', 'Учебный адрес 68d4');
GO


SELECT Post.name_post, Employees.surname, Employees.name_employees, Employees.second_name, Employees.date_of_birth, Employees.address_employees FROM Employees LEFT JOIN Post
ON Post.post_id = Employees.post_id

SELECT Post.name_post, Employees.surname, Employees.name_employees, Employees.second_name, Employees.date_of_birth, Employees.address_employees FROM Employees LEFT JOIN Post
ON Post.post_id = Employees.post_id

SELECT storage_id, employees_id, storage_name, storage_address FROM dbo.Storage

SELECT Storage.storage_id, Employees.surname,  Storage.storage_name, Storage.storage_address FROM Storage LEFT JOIN Employees ON Employees.employees_id = Storage.employees_id


DROP TABLE Employees
DROP TABLE Post
DROP TABLE Storage

ALTER TABLE Employees
DROP COLUMN date_of_birth



SELECT Employees.employees_id, Post.name_post, Employees.surname, Employees.name_employees, Employees.second_name, Employees.address_employees FROM Employees LEFT JOIN Post
ON Post.post_id = Employees.post_id