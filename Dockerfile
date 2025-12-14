FROM python:3.12-slim-bookworm

ENV PYTHONPATH=/app \
    PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PYTHONHASHSEED=random \
    UV_SYSTEM_PYTHON=1 \
    PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION=python \
    UV_PROJECT_ENVIRONMENT="/usr/local/"

# Устанавливаем рабочую директорию
WORKDIR /app

# Устанавливаем минимальные системные зависимости и uv
RUN apt-get update \
    && apt-get install -y --no-install-recommends \
    curl \
    ca-certificates \
    && update-ca-certificates \
    && rm -rf /var/lib/apt/lists/* \
    && pip install --no-cache-dir uv

# Копируем файлы конфигурации uv сначала для лучшего кэширования
COPY pyproject.toml ./

# Копируем остальные файлы проекта
COPY . .

# Устанавливаем зависимости глобально без создания виртуального окружения
RUN uv sync --no-dev

# Создаем непривилегированного пользователя для безопасности
RUN useradd --create-home \
    --shell /bin/bash --uid 1000 agent && \
    mkdir -p /app/logs && \
    chown -R agent:agent /app

# Переключаемся на непривилегированного пользователя
USER agent

# Открываем порт для агента
EXPOSE 10002

# Команда запуска агента
CMD ["python", "main.py"]