# Use Ubuntu as base
FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

# Install Python, pip, venv, FFmpeg
RUN apt-get update && \
    apt-get install -y python3 python3-pip python3-venv ffmpeg && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY . .

RUN chmod +x /app/entrypoint.sh
RUN chmod +x /app/run_ffmpeg.sh
# Create a virtual environment and install requirements there
RUN python3 -m venv /app/venv
ENV PATH="/app/venv/bin:$PATH"

RUN pip install --no-cache-dir -r requirements.txt

ENTRYPOINT ["/app/entrypoint.sh"]

