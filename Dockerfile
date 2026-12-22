FROM node:22-slim
RUN apt-get update && apt-get install -y python3 python3-pip ffmpeg && pip3 install --break-system-packages yt-dlp
EXPOSE 8000
CMD ["npx", "-y", "supergateway", "--stdio", "npx -y mcp-video-analyzer@latest", "--outputTransport", "streamableHttp", "--port", "8000"]
