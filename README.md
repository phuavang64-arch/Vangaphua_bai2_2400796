# ĐỀ 2 - Thực hành Ubuntu, Shell và Python

- **Sinh viên:** vangaphua
- **MSSV:** 2400796

> Ghi chú: bài được chạy thử trên macOS (zsh) nhưng toàn bộ lệnh là lệnh chuẩn của
> Linux/Ubuntu (bash) nên chạy được nguyên vẹn trên Ubuntu.

## Cấu trúc bài làm

Đúng cây thư mục của đề (câu 1). Hai thư mục rỗng `nhanvien`, `luong` có file `.gitkeep`
để GitHub hiển thị được thư mục (git không lưu thư mục rỗng).

```
.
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
    │   ├── cau1_tao_cay.sh
    │   └── thunhap.sh
    └── python
        └── songuyento.py
```

## Câu 1 (2đ) - Tạo cây thư mục

Script: [`Ngonngu/shell/cau1_tao_cay.sh`](Ngonngu/shell/cau1_tao_cay.sh)

```bash
SV_DIR="$HOME/vangaphua_2400796"
mkdir -p "$SV_DIR"/dulieu/{nhanvien,luong}
mkdir -p "$SV_DIR"/Ngonngu/{shell,python}
```

## Câu 2 (2đ)

Tạo file `dulieu/nhanvien.csv`:

```
Họ tên,Phòng ban,Lương,Thưởng
Nguyễn Văn An,Kế toán,12000000,2000000
Trần Thị Bình,Kinh doanh,15000000,3000000
Lê Hoàng Cường,Kỹ thuật,18000000,2500000
Phạm Minh Dũng,Nhân sự,10000000,1000000
```

Lấy cột Họ tên và Lương, lưu vào `luong.csv`:

```bash
cut -d',' -f1,3 dulieu/nhanvien.csv > dulieu/luong.csv
```

Lấy 2 dòng đầu lưu vào `nhanvien_top.csv`:

```bash
head -n 2 dulieu/nhanvien.csv > dulieu/nhanvien_top.csv
```

## Câu 3 (2đ) - Ghép file

Tạo file `dulieu/nhanvien1.csv`:

```
Họ tên,Phòng ban,Lương,Thưởng
Vũ Thị Em,Kinh doanh,13000000,1500000
Đỗ Quang Huy,Kỹ thuật,16000000,2000000
```

Ghép với `nhanvien.csv` thành `nhanvien_full.csv`:

```bash
cat dulieu/nhanvien.csv dulieu/nhanvien1.csv > dulieu/nhanvien_full.csv
```

## Câu 4 (2đ) - thunhap.sh

Script: [`Ngonngu/shell/thunhap.sh`](Ngonngu/shell/thunhap.sh) - tính tổng tiền (Lương + Thưởng) cho từng nhân viên.

```bash
./Ngonngu/shell/thunhap.sh
# Nguyễn Văn An            14000000 VNĐ
# Trần Thị Bình          18000000 VNĐ
# Lê Hoàng Cường         20500000 VNĐ
# Phạm Minh Dũng           11000000 VNĐ
```

## Câu 5 (2đ) - songuyento.py

Script: [`Ngonngu/python/songuyento.py`](Ngonngu/python/songuyento.py) - nhập số nguyên và kiểm tra số nguyên tố.

```bash
echo 97 | python3 Ngonngu/python/songuyento.py   # 97 là số nguyên tố
echo 1  | python3 Ngonngu/python/songuyento.py   # 1 không phải là số nguyên tố
```
