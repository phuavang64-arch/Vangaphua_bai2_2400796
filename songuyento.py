#!/usr/bin/env python3
"""Câu 5 - ĐỀ 2: Nhập một số nguyên và kiểm tra có phải số nguyên tố không."""
import math


def la_so_nguyen_to(n):
    """Trả về True nếu n là số nguyên tố."""
    if n < 2:
        return False
    for i in range(2, math.isqrt(n) + 1):
        if n % i == 0:
            return False
    return True


def main():
    try:
        n = int(input("Nhập một số nguyên: "))
    except ValueError:
        print("Lỗi: vui lòng nhập số nguyên!")
        return

    if la_so_nguyen_to(n):
        print(f"{n} là số nguyên tố")
    else:
        print(f"{n} không phải là số nguyên tố")


if __name__ == "__main__":
    main()
