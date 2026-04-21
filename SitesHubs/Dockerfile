# Build stage
FROM python:3.9-slim AS builder

WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY . .

RUN python gen_hub.py

# Nginx stage
FROM nginx:latest
COPY --from=builder /app/index.html /usr/share/nginx/html/
COPY --from=builder /app/assets/ /usr/share/nginx/html/assets/
COPY ./ssl/server.net.crt /etc/nginx/ssl/server.net.crt
COPY ./ssl/server.net.key /etc/nginx/ssl/server.net.key

# Generate dhparam.pem
RUN openssl dhparam -out /etc/nginx/ssl/dhparam.pem 2048

COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80
EXPOSE 443
CMD ["nginx", "-g", "daemon off;"]
