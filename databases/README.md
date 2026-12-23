# Базы данных

## PostgreSQL

Использую PostgreSQL в дипломном проекте и Telegram-ботах. Примеры в моих проектах:

| Проект | Работа с данными |
| --- | --- |
| [ДоброДел](https://github.com/paulmotyavin/academic-projects/tree/main/dobrodel) | PostgreSQL, PostGIS, JSONB, индексы, SQLAlchemy и asyncpg. [DDL](https://github.com/paulmotyavin/academic-projects/blob/main/dobrodel/database/schema.sql), [синтетические данные](https://github.com/paulmotyavin/academic-projects/blob/main/dobrodel/database/seed.sql), [модели SQLAlchemy](https://github.com/paulmotyavin/academic-projects/blob/main/dobrodel/backend/app/db/models.py). |
| [Youth 3.0](https://github.com/paulmotyavin/portfolio/blob/main/projects/youth-3-0.md) | Прикладные данные, асинхронный SQLAlchemy, миграции Alembic. |
| [Wolrus Music Bot](https://github.com/paulmotyavin/portfolio/blob/main/projects/wolrus-music-bot.md) | Заявки, вопросы, рекомендации и состояния диалогов; SQLAlchemy, asyncpg, Alembic. |

## SQLite

В [боте учёта сборов и поездок](https://github.com/paulmotyavin/portfolio/blob/main/projects/trip-collection-bot.md) использую SQLite с асинхронным SQLAlchemy и Alembic для хранения взносов, участников и исходящей очереди. 

## Другие хранилища

Для Youth 3.0 подготовил перенос FSM из PostgreSQL в Redis. Firebase Realtime Database — в [Квазаре](https://github.com/paulmotyavin/academic-projects/tree/main/quasar).

## Microsoft SQL Server

Работал с SQL Server в [AviaPlace](https://github.com/paulmotyavin/academic-projects/tree/main/avia-place). Кроме приложения, писал отдельные SQL-скрипты.

Практические работы 2023 года по основам проектирования баз данных. Скрипты содержат учебные схемы магазина и рыболовной системы, запросы JOIN, функции, процедуры, представления и транзакции.

| Файл | Тема |
| --- | --- |
| [Схема магазина](sql-server/SQL_pyaterochka.sql) | Создание базы и таблиц |
| `praktika3003.sql`, `praktikaMain.sql` | Схема и заполнение таблиц |
| `insert.sql`, `insert_update.sql` | INSERT, UPDATE, DELETE |
| [joins.sql](sql-server/joins.sql) | Соединения таблиц |
| [functions.sql](sql-server/functions.sql) | Встроенные и агрегатные функции |
| [procedures.sql](sql-server/procedures.sql) | Процедуры и примеры вызовов |
| [views.sql](sql-server/views.sql) | Представления и функции |
| [transactions.sql](sql-server/transactions.sql) | Транзакции и точки сохранения |

Учебные скрипты сохранены для знакомства с кодом. [Технические заметки](TECHNICAL.md).
