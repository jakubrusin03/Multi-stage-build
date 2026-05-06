FROM node:20 AS builder
WORKDIR /app

COPY package.json .
COPY app.js .

RUN npm install


FROM node:20-alpine
WORKDIR /app
COPY --from=builder /app/app.js .
COPY --from=builder /app/package.json .

EXPOSE 3000
CMD ["node", "app.js"] 

