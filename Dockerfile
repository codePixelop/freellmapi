FROM node:22-alpine
RUN apk add --no-cache python3 make g++
WORKDIR /app
COPY . .
RUN npm install && npm run build
ENV NODE_ENV=production
ENV HOST_BIND=0.0.0.0
ENV FREELLMAPI_HOST_BIND=0.0.0.0
EXPOSE 3001
CMD ["node", "server/dist/index.js"]
