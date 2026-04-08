FROM n8nio/n8n:latest

USER root

RUN mkdir -p /custom && chown node:node /custom

USER node

WORKDIR /custom
RUN npm init -y && \
    npm install n8n-nodes-instagram-integrations

WORKDIR /usr/local/lib/node_modules/n8n

ENV N8N_CUSTOM_EXTENSIONS=/custom

RUN npm install n8n-nodes-whatsapp-web
