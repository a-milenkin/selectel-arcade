# Статика на nginx. Для другого проекта (Node, Python, бот) меняешь только этот файл.
FROM nginx:1.27-alpine
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY public/ /usr/share/nginx/html/
EXPOSE 80
