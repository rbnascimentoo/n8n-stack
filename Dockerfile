FROM n8nio/n8n:1.114.3
USER root
RUN apk update && apk add --no-cache ffmpeg
RUN npm install -g youtube-thumbnail sqlite3 && npm cache clean --force
