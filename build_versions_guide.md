# ==============================================================================
# HƯỚNG DẪN BUILD 2 PHIÊN BẢN IMAGE: v1.0 & v1.1
# ==============================================================================

### 🔴 PHẦN 1: BUILD PHIÊN BẢN v1.0 (Hiện tại)
Trang web hiện đã có nhãn "Phiên Bản v1.0 - Bộ Sưu Tập Thu Đông 2026".

Chạy lệnh build v1.0:
```bash
docker build -t aura-landing:v1.0 .
```

---

### 🟢 PHẦN 2: CHUYỂN SANG PHIÊN BẢN v1.1 (Có thay đổi nhận biết được)

#### Cách 1: Tự động dùng lệnh thay đổi giao diện sang v1.1 (Chạy trong Linux/Bash):
```bash
# Sửa nhãn giao diện thành v1.1 và thêm banner khuyến mãi mới
sed -i 's/Phiên Bản v1.0/Phiên Bản v1.1 - Nâng Cấp Mới (SALE 20%)/g' index.html
```

*(Hoặc mở file `index.html` sửa thủ công dòng `Phiên Bản v1.0` thành `Phiên Bản v1.1`)*

#### Build phiên bản v1.1:
```bash
docker build -t aura-landing:v1.1 .
```

---

### 📋 PHẦN 3: KIỂM TRA & CHẠY THỬ 2 CONTAINER

1. **Kiểm tra danh sách 2 Image đã build:**
   ```bash
   docker images | grep aura-landing
   ```

2. **Chạy thử phiên bản v1.0 (trên Cổng 8080):**
   ```bash
   docker run -d -p 8080:80 --name version-1.0 aura-landing:v1.0
   ```
   *Truy cập: http://localhost:8080 (Thấy nhãn v1.0)*

3. **Chạy thử phiên bản v1.1 (trên Cổng 8081):**
   ```bash
   docker run -d -p 8081:80 --name version-1.1 aura-landing:v1.1
   ```
   *Truy cập: http://localhost:8081 (Thấy nhãn v1.1 nâng cấp)*
