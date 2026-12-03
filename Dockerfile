FROM python:3.11-slim
LABEL org.opencontainers.image.title="AgroSky AI" org.opencontainers.image.description="Crop monitoring with drones and AI"
RUN apt-get update && apt-get install -y --no-install-recommends libglib2.0-0 && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY . .
ENV CROP_MONITOR_HOME=/data CROP_LAN=1
VOLUME /data
EXPOSE 8501
CMD ["streamlit", "run", "app.py", "--server.address=0.0.0.0", "--server.port=8501", "--server.headless=true"]
