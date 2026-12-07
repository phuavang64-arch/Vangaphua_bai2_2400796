#!/bin/bash
# Câu 4 - ĐỀ 2: Tính tổng tiền (Lương + Thưởng) cho từng nhân viên
# Cách dùng: ./thunhap.sh [file_csv]
#            (mặc định dùng dulieu/nhanvien.csv trong thư mục ~/vangaphua_2400796)

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SV_DIR="$(cd "$SCRIPT_DIR/../.." && pwd)"
FILE="${1:-$SV_DIR/dulieu/nhanvien.csv}"

if [ ! -f "$FILE" ]; then
    echo "Lỗi: không tìm thấy file $FILE" >&2
    exit 1
fi

printf '%-20s %15s\n' "Họ tên" "Tổng thu nhập"
while IFS=',' read -r hoten phongban luong thuong; do
    # Bỏ qua dòng tiêu đề và dòng trống
    [ "$hoten" = "Họ tên" ] && continue
    [ -z "$luong" ] && continue
    # Bỏ dấu phân cách hàng nghìn nếu có (vd: 12.000.000)
    luong_sach=$(echo "$luong" | tr -d '.,')
    thuong_sach=$(echo "$thuong" | tr -d '.,')
    tong=$((luong_sach + thuong_sach))
    printf '%-20s %15s VNĐ\n' "$hoten" "$tong"
done < "$FILE"
