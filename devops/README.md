# DevOps и мониторинг

Учебный практикум МДК 04.02. В оригинальном отчёте описаны 12 работ:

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

## Контейнеризация CMS

В отдельной работе описано развёртывание 1С-Битрикс с PHP, Nginx, MySQL, Redis и Adminer. Prometheus собирает метрики, cAdvisor предоставляет данные контейнеров, Grafana отображает их. Для логов предусмотрены Elasticsearch, Logstash и Kibana.

Оригинальные репозитории (не копировались и не менялись):
- [bitrix-docker](https://github.com/paulmotyavin/bitrix-docker)
- [DockerPrakt3](https://github.com/paulmotyavin/DockerPrakt3)
- [DockerPrakt4](https://github.com/paulmotyavin/DockerPrakt4)
- [DockerPrakt5](https://github.com/paulmotyavin/DockerPrakt5)
- [Docker7pipeline](https://github.com/paulmotyavin/Docker7pipeline)

Исторические результаты описаны в отчётах. Контейнеры здесь не запускались. Не использовать старые пароли, webhook и конфигурации в действующем окружении.

## Исходные конфигурации

- [Dockerfile xeyes](original-examples/xeyes/Dockerfile) — DockerPrakt5, исходный blob 30db5d1a.
- [Compose](original-examples/bitrix/docker-compose.yml) — bitrix-docker, исходный blob 71b036cf. Два пароля заменены обязательными переменными окружения.
- [Конфигурация Prometheus](original-examples/bitrix/prometheus/prometheus.yml) — bitrix-docker, исходный blob f0fce326. Задаёт опрос cAdvisor раз в 15 секунд.

Compose ссылается на оригинальные каталоги CMS, PHP, Nginx, Grafana и Logstash. Эти компоненты целиком не переносились. Примеры не запускались.
