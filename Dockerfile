# Usar uma imagem base oficial do Python (versão slim para reduzir tamanho)
FROM python:3.8-slim

# Definir o diretório de trabalho dentro do container
WORKDIR /app

# Instalar dependências do sistema necessárias para opencv, ffmpeg, etc.
RUN apt-get update && apt-get install -y \
    libopencv-dev \
    ffmpeg \
    libsm6 \
    libxext6 \
    && rm -rf /var/lib/apt/lists/*

# Copiar o requirements.txt para o container
COPY requirements.txt .

# Instalar as dependências Python do requirements.txt
RUN pip install --no-cache-dir -r requirements.txt

# Copiar o código do bot para o container
COPY . .

# Definir variável de ambiente para o token do Telegram (será configurada no Render)
ENV TELEGRAM_TOKEN=${TELEGRAM_TOKEN}

# Comando para executar o bot
CMD ["python", "bot.py"]
