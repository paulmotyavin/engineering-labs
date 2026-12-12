CREATE DATABASE Glofish
USE Glofish
GO

CREATE TABLE FishingRod(
	id_fishingRod INT IDENTITY (1, 1) PRIMARY KEY,
	name VARCHAR (35) NOT NULL,
	type VARCHAR (30) NOT NULL,
	price MONEY NOT NULL,
	bait VARCHAR (30) NOT NULL
);

CREATE TABLE Fisherman(
	id_fisherman INT IDENTITY (1, 1) PRIMARY KEY,
	id_fishingRod INT,
	surname VARCHAR (25) NOT NULL,
	name VARCHAR (25) NOT NULL,
	patronymic VARCHAR (25) NULL,
	dateOfBirth DATE NOT NULL,
	FOREIGN KEY (id_fishingRod) REFERENCES FishingRod (id_fishingRod)
);


CREATE TABLE Fishing(
	id_fishing INT IDENTITY (1, 1) PRIMARY KEY,
	id_fisherman INT,
	place VARCHAR (75) NOT NULL,
	time TIME NOT NULL,
	FOREIGN KEY (id_fisherman) REFERENCES Fisherman (id_fisherman)
);
-------------------------------------
CREATE PROCEDURE FishingRodInsert
	@name VARCHAR (35),
	@type VARCHAR (30),
	@price MONEY,
	@bait VARCHAR (30)
AS
BEGIN TRY
BEGIN TRAN
INSERT INTO FishingRod(name, type, price, bait)
VALUES(@name, @type, @price, @bait)
END TRY
BEGIN CATCH
	SELECT ERROR_NUMBER() AS [Номер вашей ошибки],
		   ERROR_MESSAGE() AS [Сообщение ошибки]
RETURN
END CATCH
COMMIT TRAN
GO

EXEC FishingRodInsert
	@name = 'Brain Apex Double',
	@type = 'Фидерное удилище',
	@price = 5835,
	@bait = 'Воблер'

SELECT * FROM FishingRod
-------------------------------------
CREATE PROCEDURE FishermanInsert
	@id_fishingRod INT,
	@surname VARCHAR (25) ,
	@name VARCHAR (25),
	@patronymic VARCHAR (25),
	@dateOfBirth DATE
AS
BEGIN TRY
BEGIN TRAN
INSERT INTO Fisherman(id_fishingRod, surname, name, patronymic, dateOfBirth)
VALUES(@id_fishingRod, @surname, @name, @patronymic, @dateOfBirth)
END TRY
BEGIN CATCH
	SELECT ERROR_NUMBER() AS [Номер вашей ошибки],
		   ERROR_MESSAGE() AS [Сообщение ошибки]
RETURN
END CATCH
COMMIT TRAN
GO

EXEC FishermanInsert
	@id_fishingRod = 2,
	@surname = 'Test44',
	@name = 'Test45',
	@patronymic = 'Test34',
	@dateOfBirth = '23.11.1978'

SELECT * FROM Fisherman
----------------------------
CREATE PROCEDURE FishingInsert
	@id_fisherman INT,
	@place VARCHAR (75),
	@time TIME
AS
BEGIN TRY
BEGIN TRAN
INSERT INTO Fishing(id_fisherman, place, time)
VALUES(@id_fisherman, @place, @time)
END TRY
BEGIN CATCH
	SELECT ERROR_NUMBER() AS [Номер вашей ошибки],
		   ERROR_MESSAGE() AS [Сообщение ошибки]
RETURN
END CATCH
COMMIT TRAN
GO

EXEC FishingInsert
	@id_fisherman = 3,
	@place = 'Медвежьи озера',
	@time = '22:57:10'

SELECT * FROM Fishing
--------------------------------
BEGIN TRAN
UPDATE FishingRod
SET price = 6790
WHERE id_fishingRod = 1

UPDATE Fisherman
SET name = 'Test46'
WHERE id_fisherman = 2

UPDATE Fishing
SET time = 'privet'
WHERE id_fisherman = 3

COMMIT TRAN
GO
-------------------------------------
BEGIN TRAN
INSERT INTO FishingRod (name, type, price, bait)
	VALUES ('Axis AIR-510410H', 'Бортовое удилище', 370, 'Мормышки')
SAVE TRANSACTION InsertFishingRod

UPDATE Fisherman
SET name = 'Test27'
WHERE id_fisherman = 2
SAVE TRANSACTION UpdateFisherman

DELETE FROM Fishing
WHERE place = 'Медвежьи озера'
SAVE TRANSACTION DeleteFishing

INSERT Fishing (id_fisherman, place, time)
	VALUES (2, 'Река Пахра', '04:10:00');
SAVE TRANSACTION InsertFishing

UPDATE FishingRod
SET bait = 'Раттлины'
WHERE type = 'Маховое удилище'
SAVE TRANSACTION UpdateFishingRod

ROLLBACK TRAN UpdateFishingRod;
ROLLBACK TRAN InsertFishing;
ROLLBACK TRAN DeleteFishing;
ROLLBACK TRAN UpdateFisherman;
ROLLBACK TRAN InsertFishingRod;

COMMIT TRAN
GO
