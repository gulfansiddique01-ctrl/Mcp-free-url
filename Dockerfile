FROM node:22-slim
RUN apt-get update && apt-get install -y python3 python3-pip ffmpeg && pip3 install --break-system-packages yt-dlp mcp-proxy
EXPOSE 8000
CMD ["mcp-proxy", "--host", "0.0.0.0", "--port", "8000", "--pass-environment", "--", "npx", "-y", "mcp-video-analyzer@latest"]
