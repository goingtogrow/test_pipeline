# Используем официальный Node.js образ
FROM node:18-slim

# Рабочая директория
WORKDIR /app

# Копируем package.json и устанавливаем зависимости
COPY package.json .
RUN npm install

# Копируем исходники
COPY . .

# Пробрасываем порт
EXPOSE 3000

# Команда запуска
CMD ["npm", "start"]
