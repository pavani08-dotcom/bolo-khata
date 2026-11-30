# Lightweight Nginx image to serve Bolo Khata with one command
FROM nginx:alpine
COPY index.html /usr/share/nginx/html/index.html
COPY pitch_deck.html /usr/share/nginx/html/pitch_deck.html
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
