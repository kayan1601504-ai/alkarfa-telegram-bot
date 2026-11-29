FROM python:3.12-slim

ENV PYTHONUNBUFFERED=1 PYTHONDONTWRITEBYTECODE=1
WORKDIR /app

# tgcrypto needs a compiler on some platforms; remove it afterwards to keep the image small
RUN apt-get update && apt-get install -y --no-install-recommends gcc libc-dev ffmpeg fonts-dejavu-core \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

# The local SQLite database and Telegram session live under DATA_DIR.
# On Railway, mount a Volume and set DATA_DIR to its mount path for persistence.
CMD ["python", "main.py"]
