# Docker, CI/CD и мониторинг

Учебные практические работы по МДК 04.02: от Git и сборки образов до многоконтейнерных приложений, автоматизации проверок и мониторинга.

## Docker и Docker Compose

| Практика | Что делал | Исходники |
| --- | --- | --- |
| Python | Контейнеризация калькулятора, игры «Камень, ножницы, бумага» и простых программ. | [Калькулятор](https://github.com/paulmotyavin/DockerPrakt3/blob/HEAD/calc-py/Dockerfile), [игра](https://github.com/paulmotyavin/DockerPrakt3/blob/HEAD/rpsgame-py/Dockerfile), [все примеры](https://github.com/paulmotyavin/DockerPrakt3) |
| Java и Dart | Сборка и запуск консольных приложений в контейнерах. | [Java](https://github.com/paulmotyavin/DockerPrakt3/blob/HEAD/calc-java/Dockerfile), [Dart](https://github.com/paulmotyavin/DockerPrakt3/blob/HEAD/dart-calc/Dockerfile) |
| Nginx | Раздача статического сайта из образа nginx:alpine. | [Dockerfile](https://github.com/paulmotyavin/DockerPrakt3/blob/HEAD/site/Dockerfile) |
| Docker Compose | Два Java-приложения (веб-клиент и API) и PostgreSQL в одном окружении. | [Compose](original-examples/spring-postgres/docker-compose.yaml), [Dockerfile клиента](https://github.com/paulmotyavin/DockerPrakt4/blob/HEAD/Praktika/Dockerfile), [Dockerfile API](https://github.com/paulmotyavin/DockerPrakt4/blob/HEAD/praktAPI/Dockerfile) |
| Графические приложения | Запуск xeyes и Java-калькулятора в контейнерах с графическим интерфейсом. | [xeyes](original-examples/xeyes/Dockerfile), [Java-калькулятор](https://github.com/paulmotyavin/DockerPrakt5/blob/HEAD/Dockerfile1) |
| Хранение данных | Практика с bind mounts и volumes. | Описание учебной работы |

В примере Compose из DockerPrakt4 параметры подключения вынесены в переменные окружения. Для запуска нужны оригинальные каталоги `Praktika` и `praktAPI` с собранными JAR; в этой коллекции показана только конфигурация. Исторический образ PostgreSQL не закреплён по версии.

## Git и GitHub Actions

| Работа | Что проверяет |
| --- | --- |
| [Python — DockerPrakt7](https://github.com/paulmotyavin/DockerPrakt7/blob/HEAD/.github/workflows/pipeline.yaml) | Pipeline с Python 3.10.6 и Flake8 при push и pull request в учебную ветку. |
| [C# / AviaPlace — Docker7pipeline](https://github.com/paulmotyavin/Docker7pipeline/blob/HEAD/.github/workflows/pipeline.yaml) | Восстановление зависимостей .NET и проверка форматирования на Windows через dotnet-format. |

В первых двух практиках работал с индексом Git, HEAD, коммитами, ветками, merge, fetch и pull.

## Контейнеризация 1С-Битрикс

Отдельная работа по развёртыванию CMS с PHP, Nginx, MySQL, Redis и Adminer. В состав стенда также входят Prometheus, cAdvisor, Grafana и стек логирования Elasticsearch, Logstash, Kibana.

- [Docker Compose](original-examples/bitrix/docker-compose.yml) — конфигурация сервисов; пароли вынесены в переменные окружения.
- [Prometheus](original-examples/bitrix/prometheus/prometheus.yml) — сбор метрик cAdvisor с интервалом 15 секунд.

Compose рассчитан на полный учебный стенд: для запуска нужны каталоги CMS и конфигурации сервисов, которые сюда не входят.

## Мониторинг

В практических работах изучал дашборды Grafana, источники данных, метрики из БД, мониторинг API, оповещения в Telegram и Discord, состояния Pending/Firing/Normal/Resolved, InfluxDB, Telegraf и собственные метрики.

## Перечень практических работ

| № | Содержание |
|---|---|
| 1 | Локальный Git, HEAD, индекс и коммиты |
| 2 | Ветки, удалённые репозитории, pull, merge, fetch |
| 3 | Dockerfile и сборка контейнеров |
| 4 | Развёртывание приложений с Docker Compose |
| 5 | Запуск оконных приложений xeyes и calc.jar в контейнерах |
| 6 | Bind mounts и volumes |
| 7 | Pipeline проверки кода, исправление ошибок |
| 8 | Дашборды Grafana, импорт и выгрузка отчёта |
| 9 | Источники данных Grafana, метрики из БД |
| 10 | Мониторинг API с Grafana |
| 11 | Оповещения Telegram и Discord, состояния Pending/Firing/Normal и Resolved |
| 12 | InfluxDB, кастомные метрики и Telegraf |

## Применение в других проектах

Docker Compose и CI/CD также использую в [Youth 3.0](https://github.com/paulmotyavin/portfolio/blob/main/projects/youth-3-0.md), [Wolrus Music Bot](https://github.com/paulmotyavin/portfolio/blob/main/projects/wolrus-music-bot.md) и [боте учёта сборов](https://github.com/paulmotyavin/portfolio/blob/main/projects/trip-collection-bot.md).

Учебные конфигурации сохранены в историческом виде. Для запуска нужно проверить доступность базовых образов, зависимости и собственные параметры окружения. Полный стенд мониторинга и старые pipeline повторно не запускались.
