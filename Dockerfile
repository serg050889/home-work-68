# Використовуємо офіційний Node.js образ
FROM node:lts

# Робоча директорія в контейнері
WORKDIR /app

# Копіюємо package.json та package-lock.json
COPY package*.json ./

# Встановлюємо залежності
RUN npm install

# Копіюємо весь проект
COPY . .

# Додаток використовує порт 3000
EXPOSE 3000

# Команда запуску
CMD ["npm", "start"]
