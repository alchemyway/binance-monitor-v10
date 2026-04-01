FROM python:3.11-slim

WORKDIR /app

# 安装系统依赖
RUN apt-get update && apt-get install -y \
    gcc \
    libpq-dev \
    && rm -rf /var/lib/apt/lists/*

# 复制依赖文件并安装
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# 复制项目文件
COPY . .

# 创建必要目录
RUN mkdir -p alerts_data

# 暴露 Dashboard 端口
EXPOSE 8501

# 默认启动命令（在 docker-compose 中会覆盖）
CMD ["python", "binance_ws_monitor_v10.py"]