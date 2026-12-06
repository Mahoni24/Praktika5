# Задаем базовый образ ubuntu bash
FROM ubuntu:latest
# Задаём переменную окружения
ENV DEBIAN_FRONTEND=noninteractive
# Установим нужные пакеты
RUN apt update && apt install -y \
net-tools \
nano 
# Копируем скрипт в контейнер
COPY HelloSkript.bash  /app/

# Делаем скрипт исполняемым
RUN chmod +x /app/HelloSkript.bash

# Задаем рабочую директорию внутри контейнера
WORKDIR /app

# Команда для запуска при старте контейнера
CMD ["./HelloSkript.bash"]
