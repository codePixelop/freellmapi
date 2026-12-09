FROM node:20-alpine
RUN apk add --no-cache python3 make g++
WORKDIR /app
COPY package*.json ./
RUN npm install
COPY . .
RUN npm run build
ENV NODE_ENV=production
ENV HOST_BIND=0.0.0.0
EXPOSE 3001
CMD ["npm", "start"]
