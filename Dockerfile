FROM node:20-alpine

RUN apk add --no-cache python3 py3-pip git curl tzdata
ENV TZ=Africa/Cairo

RUN npm install -g n8n

RUN mkdir -p /home/node/.n8n
WORKDIR /home/node/.n8n

EXPOSE 10000

ENV N8N_PORT=10000
ENV PORT=10000
ENV WEBHOOK_URL=https://your-app-name.onrender.com/
ENV N8N_ENCRYPTION_KEY=super-secret-key-change-this

CMD ["n8n", "start"]
