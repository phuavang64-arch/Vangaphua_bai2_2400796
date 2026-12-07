# ĐỀ 2 - Thực hành Ubuntu, Shell và Python

- **Sinh viên:** vangaphua
- **MSSV:** 2400796

> Ghi chú: bài được chạy thử trên macOS (zsh) nhưng toàn bộ lệnh là lệnh chuẩn của
> Linux/Ubuntu (bash) nên chạy được nguyên vẹn trên Ubuntu.

## Cấu trúc bài làm

Bám đúng cây thư mục trong đề (câu 1), script để trong `Ngonngu/shell` và `Ngonngu/python`,
dữ liệu CSV để trong `dulieu` (câu 2):

```
vangaphua_2400796
├── dulieu
│   ├── nhanvien
│   ├── luong
│   ├── nhanvien.csv
│   ├── nhanvien1.csv
│   ├── nhanvien_full.csv
│   ├── nhanvien_top.csv
│   └── luong.csv
└── Ngonngu
    ├── shell
    │   └── thunhap.sh
    └── python
        └── songuyento.py
```

## Câu 1 (2đ) - Tạo cây thư mục

Script: [`cau1_tao_cay.sh`](cau1_tao_cay.sh)

```bash
SV_DIR="$HOME/vangaphua_2400796"
mkdir -p "$SV_DIR"/dulieu/{nhanvien,luong}
mkdir -p "$SV_DIR"/Ngonngu/{shell,python}
```

## Câu 2 (2đ) - Xử lý nhanvien.csv

Tạo `dulieu/nhanvien.csv` với 4 trường: Họ tên, Phòng ban, Lương, Thưởng.

```bash
cd vangaphua_2400796

# Lấy cột Họ tên (1) và Lương (3)
cut -d',' -f1,3 dulieu/nhanvien.csv > dulieu/luong.csv

# Lấy 2 dòng đầu tiên của dữ liệu (giữ lại dòng tiêu đề)
{ head -n 1 dulieu/nhanvien.csv; sed -n '2,3p' dulieu/nhanvien.csv; } > dulieu/nhanvien_top.csv
```

> Cách đơn giản đúng nguyên văn đề: `head -n 2 dulieu/nhanvien.csv > dulieu/nhanvien_top.csv`

## Câu 3 (2đ) - Ghép file CSV

```bash
# Cách đơn giản:
# cat dulieu/nhanvien.csv dulieu/nhanvien1.csv > dulieu/nhanvien_full.csv

# Cách tốt hơn: giữ 1 dòng tiêu đề duy nhất
{ head -n 1 dulieu/nhanvien.csv; tail -n +2 dulieu/nhanvien.csv; tail -n +2 dulieu/nhanvien1.csv; } > dulieu/nhanvien_full.csv
```

## Câu 4 (2đ) - thunhap.sh

Script: [`vangaphua_2400796/Ngonngu/shell/thunhap.sh`](vangaphua_2400796/Ngonngu/shell/thunhap.sh)
- tính tổng tiền (Lương + Thưởng) cho từng nhân viên.

```bash
./vangaphua_2400796/Ngonngu/shell/thunhap.sh
# Nguyễn Văn An            14000000 VNĐ
# Trần Thị Bình          18000000 VNĐ
# Lê Hoàng Cường         20500000 VNĐ
# Phạm Minh Dũng           11000000 VNĐ
```

## Câu 5 (2đ) - songuyento.py

Script: [`vangaphua_2400796/Ngonngu/python/songuyento.py`](vangaphua_2400796/Ngonngu/python/songuyento.py)
- nhập số nguyên và kiểm tra số nguyên tố.

```bash
echo 97 | python3 vangaphua_2400796/Ngonngu/python/songuyento.py   # 97 là số nguyên tố
echo 1  | python3 vangaphua_2400796/Ngonngu/python/songuyento.py   # 1 không phải là số nguyên tố
```
