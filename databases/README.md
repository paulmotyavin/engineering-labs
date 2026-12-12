# Базы данных

## PostgreSQL

Использую PostgreSQL в дипломном проекте и Telegram-ботах. Здесь ссылки на реализации в самих проектах, без дублирования исходников.

| Проект | Работа с данными |
| --- | --- |
| [ДоброДел](https://github.com/paulmotyavin/academic-projects/tree/main/dobrodel) | PostgreSQL, PostGIS, JSONB, индексы, SQLAlchemy и asyncpg. [DDL](https://github.com/paulmotyavin/academic-projects/blob/main/dobrodel/database/schema.sql), [синтетические данные](https://github.com/paulmotyavin/academic-projects/blob/main/dobrodel/database/seed.sql), [модели SQLAlchemy](https://github.com/paulmotyavin/academic-projects/blob/main/dobrodel/backend/app/db/models.py). |
| [Youth 3.0](https://github.com/paulmotyavin/portfolio/blob/main/projects/youth-3-0.md) | Прикладные данные, асинхронный SQLAlchemy, миграции Alembic. |
| [Wolrus Music Bot](https://github.com/paulmotyavin/portfolio/blob/main/projects/wolrus-music-bot.md) | Заявки, вопросы, рекомендации и состояния диалогов; SQLAlchemy, asyncpg, Alembic. |
| [Autopark Bot](https://github.com/paulmotyavin/portfolio/blob/main/projects/autopark-bot.md) | Модели автопарка, аренды и начислений, миграции Alembic. |

## SQLite

В [боте учёта сборов и поездок](https://github.com/paulmotyavin/portfolio/blob/main/projects/trip-collection-bot.md) использую SQLite с асинхронным SQLAlchemy и Alembic для хранения взносов, участников и исходящей очереди. В локальной проверке 14 миграций применились к пустой базе.

## Другие хранилища

Redis используется для состояний диалогов в Youth 3.0 и Autopark Bot; Firebase Realtime Database — в [Квазаре](https://github.com/paulmotyavin/academic-projects/tree/main/quasar).

## Microsoft SQL Server

Помимо [AviaPlace](https://github.com/paulmotyavin/academic-projects/tree/main/avia-place), сохранились отдельные учебные SQL-скрипты.

Практические работы 2023 года по основам проектирования баз данных. Скрипты содержат учебные схемы магазина и рыболовной системы, запросы JOIN, функции, процедуры, представления и транзакции.

| Файл | Тема |
| --- | --- |
| `SQL_pyaterochka.sql`, `SQL_pyaterochka-copy.sql` | Создание базы и таблиц |
| `praktika3003.sql`, `praktikaMain.sql` | Схема и заполнение таблиц |
| `insert.sql`, `insert_update.sql` | INSERT, UPDATE, DELETE |
| `joins.sql` | Соединения таблиц |
| `functions.sql` | Встроенные и агрегатные функции |
| `procedures.sql` | Процедуры и примеры вызовов |
| `views.sql` | Представления и функции |
| `transactions.sql` | Транзакции и точки сохранения |

Это самостоятельные практические скрипты, а не последовательные миграции одного приложения. Некоторые предполагают уже созданные таблицы или базы. Содержатся команды создания и удаления объектов и исторические ошибки. Не запускать на рабочем SQL Server; выполнять выбранные блоки в отдельной учебной БД. Для файлов создания БД проверить путь к каталогу `C:\SQLData` и права службы SQL Server. Учебная реализация хранения паролей не подходит для реальных данных.

В копиях заменены личные данные, примеры логинов и паролей, некоторые даты, локальные пути и адреса. Оригиналы остаются у автора. Работоспособность всех упражнений требует отдельной проверки на учебной БД.

### Проверка скриптов SQL Server

Оба файла схемы магазина сохранены как отдельные версии. В файле с суффиксом -copy есть дополнительные определения.

Парсер TSql160 разобрал семь скриптов без синтаксических ошибок и выдал сообщения для четырёх файлов.

| Файл | Строки |
| --- | --- |
| praktikaMain.sql | 133 |
| procedures.sql | 17 |
| transactions.sql | 32 |
| views.sql | 4 |

На SQL Server скрипты не исполнялись. Для проверок выполнения нужно создать отдельные учебные базы, подобрать исходные наборы данных и вручную выбрать исполняемые фрагменты.
