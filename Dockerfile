FROM node:20-alpine

RUN apk add --no-cache python3 py3-pip git curl tzdata
ENV TZ=Africa/Cairo

RUN npm install -g n8n

RUN mkdir -p /home/node/.n8n
WORKDIR /home/node/.n8n

EXPOSE 10000

ENV N8N_PORT=10000
ENV PORT=10000
ENV DB_TYPE=postgresdb
ENV DB_POSTGRESDB_HOST=aws-1-eu-west-2.pooler.supabase.com
ENV DB_POSTGRESDB_PORT=5432
ENV DB_POSTGRESDB_DATABASE=postgres
ENV DB_POSTGRESDB_USER=postgres.qahqzondlytgxxtqmqug
ENV N8N_ENCRYPTION_KEY=mpt-secure-encryption-key-2026
ENV N8N_ENFORCE_SETTINGS_FILE_PERMISSIONS=true

CMD ["n8n", "start"]
