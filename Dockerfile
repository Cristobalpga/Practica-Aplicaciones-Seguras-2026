FROM python:3.12-slim
WORKDIR /app
# Actualizar paquetes del sistema operativo
RUN apt-get update && \
    apt-get upgrade -y --no-install-recommends && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*
COPY requirements.txt .
RUN pip install --no-cache-dir --only-binary=:all: -r requirements.txt
COPY app/main.py app/muestras.py ./app/
RUN useradd --system --uid 10001 app
USER app
EXPOSE 8000
CMD ["python", "app.py"] 