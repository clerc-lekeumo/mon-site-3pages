# build image simple pour site statique
FROM nginx:alpine
COPY site/ /usr/share/nginx/html/
