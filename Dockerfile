# Використовуємо офіційний образ nginx в якості базового образу
FROM nginx

# Видаляємо всі файли у папці /usr/share/nginx/html
RUN rm -rf /usr/share/nginx/html/*

# Копіюємо файли нашого проєкту до образу nginx
COPY ./index.html /usr/share/nginx/html

# Відкриваємо порт 80
EXPOSE 80

# Команда для запуску nginx у передньому плані
CMD ["nginx", "-g", "daemon off;"]
