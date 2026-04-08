FROM n8nio/n8n:latest

USER root
RUN mkdir -p /custom && chown node:node /custom

USER node
WORKDIR /custom

# Install the CORRECT Instagram package
RUN npm init -y && \
    npm install @mookielianhd/n8n-nodes-instagram

WORKDIR /usr/local/lib/node_modules/n8n

ENV N8N_CUSTOM_EXTENSIONS=/custom
