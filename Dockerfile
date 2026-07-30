# Sử dụng Docker image chính thức caddy từ Docker Hub (hoặc httpd)
# Caddy mặc định serve toàn bộ file tĩnh tại /usr/share/caddy
FROM caddy:latest

# Copy các file tĩnh HTML/CSS/JS và hình ảnh vào thư mục root mặc định của Caddy
COPY . /usr/share/caddy

# Export cổng 80
EXPOSE 80
