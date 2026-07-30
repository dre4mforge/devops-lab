# Resmi ve hafif Nginx imajını taban alıyoruz
FROM nginx:alpine

# Bizim koyu temalı index.html dosyamızı Nginx'in varsayılan yayın klasörüne kopyalıyoruz
COPY index.html /usr/share/nginx/html/index.html

# Nginx'in varsayılan portu olan 80 portunu dışarı açıyoruz
EXPOSE 80
