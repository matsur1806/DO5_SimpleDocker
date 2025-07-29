# Part 1. Готовый докер

## == Задание ==

*Возьми официальный докер-образ с nginx и выкачай его при помощи docker pull.*

![part1](../src/screenshots/1.1.pull-nginx.png)

*Проверь наличие докер-образа через docker images.*

![part1](../src/screenshots/1.1.nginx-images.png)

*Запусти докер-образ через docker run -d [image_id|repository].*
*Проверь, что образ запустился через docker ps.*

![part1](../src/screenshots/1.2.nginx-run-ps.png)

*Посмотри информацию о контейнере через docker inspect [container_id|container_name].*

![part1](../src/screenshots/1.3.inspect.png)

*По выводу команды определи и помести в отчёт размер контейнера, список замапленных портов и ip контейнера.*

![part1](../src/screenshots/1.ports.png)
![part1](../src/screenshots/1.size-and-Ipaddress.png)

*Останови докер контейнер через docker stop [container_id|container_name]. Проверь, что контейнер остановился через docker ps.*

![part1](../src/screenshots/1.4.stop-ps-nginx.png)

*Запусти докер с портами 80 и 443 в контейнере, замапленными на такие же порты на локальной машине, через команду run.
Перезапусти докер контейнер через docker restart [container_id|container_name].*

![part1](../src/screenshots/1.6.restart-nginx.png)

*Проверь, что в браузере по адресу localhost:80 доступна стартовая страница nginx.*

![part1](../src/screenshots/1.5.nginx-localhost-p80.png)

# Part 2. Операции с контейнером

## == Задание ==

*Прочитай конфигурационный файл nginx.conf внутри докер контейнера через команду exec. Настрой в нем по пути /status отдачу страницы статуса сервера nginx.
Скопируй созданный файл nginx.conf внутрь докер-образа через команду docker cp.*

![part2](../src/screenshots/2.1.exec-cat-config.png)

*Создай на локальной машине файл nginx.conf.*

![part2](../src/screenshots/2.2.local.nginx-config.png)

*Проверь, что по адресу localhost:80/status отдается страничка со статусом сервера nginx.*

![part2](../src/screenshots/2.3.status-on-site.png)

*Экспортируй контейнер в файл container.tar через команду export.Останови контейнер.
Удали остановленный контейнер.*

![part2](../src/screenshots/2.4.export.png)

*Удали образ через docker rmi [image_id|repository], не удаляя перед этим контейнеры.*

![part2](../src/screenshots/2.rmi-nginx.png)

*Импортируй контейнер обратно через команду import.
Запусти импортированный контейнер.*

![part2](../src/screenshots/2.5.import-run-after-export.png)

*Проверь, что по адресу localhost:80/status отдается страничка со статусом сервера nginx.*

![part2](../src/screenshots/2.6.nginx:status.png)
![part2](../src/screenshots/2.6.docker-ps.png)
