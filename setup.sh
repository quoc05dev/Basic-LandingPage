#!/bin/bash

# ==============================================================================
# Script Tải / Cập nhật Code từ GitHub (Dành cho Public Repository)
# Không cần đăng nhập, không cần mật khẩu hay Token.
# ==============================================================================

GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}====================================================${NC}"
echo -e "${GREEN}       BẮT ĐẦU TẢI CODE AURA SNEAKER LANDING PAGE   ${NC}"
echo -e "${BLUE}====================================================${NC}"

# Nhận HTTPS Public URL từ tham số truyền vào hoặc dùng URL mẫu
REPO_URL=${1:-"https://github.com/YOUR_USERNAME/Basic-LandingPage.git"}
TARGET_DIR="Basic-LandingPage"

if [ "$REPO_URL" == "https://github.com/YOUR_USERNAME/Basic-LandingPage.git" ]; then
    echo -e "${BLUE}⚠️  Lưu ý: Vui lòng truyền URL GitHub Public của bạn khi chạy script!${NC}"
    echo -e "${BLUE}Ví dụ: ./setup.sh https://github.com/ten-user-cua-ban/Basic-LandingPage.git${NC}"
    echo -e "${BLUE}====================================================${NC}"
fi

# Kiểm tra nếu thư mục đã tồn tại thì pull code mới, nếu chưa thì clone
if [ -d "$TARGET_DIR" ]; then
    echo -e "${BLUE}Thư mục '$TARGET_DIR' đã có sẵn. Đang cập nhật code mới nhất (git pull)...${NC}"
    cd "$TARGET_DIR" || exit
    git pull origin main
else
    echo -e "${BLUE}Đang clone tự động từ Public Repo: $REPO_URL ...${NC}"
    git clone "$REPO_URL" "$TARGET_DIR"
    cd "$TARGET_DIR" || exit
fi

echo -e "${GREEN}✓ Đã tải xong toàn bộ source code về máy/server tại: $(pwd)${NC}"
echo -e "${BLUE}====================================================${NC}"
