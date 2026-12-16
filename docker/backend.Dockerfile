
FROM node:24-alpine

WORKDIR /app

COPY backend/package*.json ./

RUN npm install

COPY backend/ .

RUN npx prisma generate

EXPOSE 5000

CMD ["npm", "start"]
