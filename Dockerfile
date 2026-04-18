# Stage 1: Build
FROM node:20-alpine AS builder

WORKDIR /app

COPY . .

# Install serve для статического сервера
RUN npm install -g serve

EXPOSE 3000

CMD ["serve", "-s", "build", "-l", "3000"]
