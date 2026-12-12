SET IDENTITY_INSERT Post ON;
INSERT INTO Post (
	post_id,
	name_post,
	salary
) OUTPUT inserted.post_id,
inserted.name_post,
inserted.salary
VALUES
	(1, 'Администратор', 120590),
	(2, 'Кассир', 50690),
	(3, 'Консультант', 45543),
	(4, 'Грузчик', 41680),
	(5, 'Уборщик', 35750),
	(6, 'Супервайзер', 95250);
SET IDENTITY_INSERT Post OFF;
GO
