# Build stage
FROM node:20 AS build

ARG APP_PATH
WORKDIR /app

COPY ${APP_PATH}/package*.json ./

RUN npm ci

COPY ${APP_PATH} .

RUN npm run build

# Runtime stage
FROM node:20-alpine

ARG APP_PATH

WORKDIR /app

COPY --from=build /app/build ./build

RUN npm install -g serve

COPY ./entrypoint.sh .

RUN chmod +x entrypoint.sh

EXPOSE 3000

ENTRYPOINT ["./entrypoint.sh"]