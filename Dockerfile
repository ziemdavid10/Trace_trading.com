FROM nginx:alpine

# Supprimer la configuration par défaut de Nginx
RUN rm -f /etc/nginx/conf.d/default.conf

# Copier la configuration Nginx personnalisée
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Copier les fichiers statiques du site
COPY index.html favicon.png /usr/share/nginx/html/
COPY assets/ /usr/share/nginx/html/assets/
COPY img/ /usr/share/nginx/html/img/
COPY galerie/ /usr/share/nginx/html/galerie/

EXPOSE 80

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -qO- http://127.0.0.1/health || exit 1