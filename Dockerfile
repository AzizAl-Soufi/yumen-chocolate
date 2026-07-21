FROM node:20-alpine

ENV NODE_ENV=production

USER root
RUN apk add --no-cache dumb-init

WORKDIR /app

RUN npm install -g serve

COPY --chown=nodejs:nodejs . .

USER nodejs

EXPOSE 5050

CMD ["dumb-init", "serve", "-s", ".", "-l", "5050"]