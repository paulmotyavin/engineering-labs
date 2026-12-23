# Docker, CI/CD и мониторинг

Во время учёбы разворачивал приложения в Docker, работал с Docker Compose, настраивал автоматические проверки в GitHub Actions и собирал метрики в Grafana.

## Стенд 1С-Битрикс, 2025

Развернул CMS в Docker Compose: PHP, Nginx, MySQL, Redis и Adminer. Добавил мониторинг через Prometheus и cAdvisor, графики Grafana, а также Elasticsearch, Logstash и Kibana для работы с логами.

[Docker Compose](original-examples/bitrix/docker-compose.yml) · [Конфигурация Prometheus](original-examples/bitrix/prometheus/prometheus.yml)

### Контейнеры

![Запущенные контейнеры в Docker Desktop](evidence/docker-containers.png)

*Рис. 10 из отчёта 2025 года: запущенные сервисы в Docker Desktop.*

### Мониторинг контейнеров

![cAdvisor в состоянии UP](evidence/prometheus-targets.png)

*Рис. 24: Prometheus успешно собирает метрики cAdvisor.*

![Дашборд Grafana](evidence/grafana-dashboard.png)

*Рис. 29: дашборд с метриками сетевого трафика и процессорного времени контейнеров. Скриншоты из моего учебного отчёта.*

## Docker и Compose

- [Веб-клиент, Spring Boot API и PostgreSQL](original-examples/spring-postgres/docker-compose.yaml) в одном окружении.
- [Образы для Python, Java, Dart и Nginx](https://github.com/paulmotyavin/DockerPrakt3).
- [xeyes в контейнере](original-examples/xeyes/Dockerfile) — работа с графическим интерфейсом из Docker.
- Работа с bind mounts и volumes.

## GitHub Actions

- [Python / Flake8](https://github.com/paulmotyavin/DockerPrakt7/blob/HEAD/.github/workflows/pipeline.yaml) — workflow для проверки кода при push и pull request.
- [C# / AviaPlace](https://github.com/paulmotyavin/Docker7pipeline/blob/HEAD/.github/workflows/pipeline.yaml) — восстановление зависимостей .NET и проверка форматирования.

![Проверка стиля C# и XAML в GitHub Actions](evidence/github-actions-checkstyle.png)

*Рис. 213: успешное выполнение workflow с установкой .NET и dotnet-format.*

![Два запуска workflow](evidence/github-actions-runs.png)

*Рис. 214: первый запуск завершился ошибкой, следующий после исправлений прошёл успешно.*

В отдельных заданиях работал с источниками данных Grafana, оповещениями в Telegram и Discord, InfluxDB и Telegraf.

Docker Compose и CI/CD также использую в [Youth 3.0](https://github.com/paulmotyavin/portfolio/blob/main/projects/youth-3-0.md), [Wolrus Music Bot](https://github.com/paulmotyavin/portfolio/blob/main/projects/wolrus-music-bot.md) и [боте учёта сборов](https://github.com/paulmotyavin/portfolio/blob/main/projects/trip-collection-bot.md).

Учебные конфигурации сохранены отдельно от исходного стенда; скриншоты получены во время выполнения практики.
