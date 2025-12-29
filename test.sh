#!/bin/bash

# Đường dẫn chính xác đến nơi chứa Makefile của bạn
# (Dựa trên ảnh: ctd_lab6/incompleted/incompleted/Makefile)
COMPILER_DIR="incompleted/incompleted"

# Đường dẫn đến thư mục chứa các file .kpl để test
TEST_DIR="tests/tests"

echo "===== ĐANG BIÊN DỊCH DỰ ÁN ====="
cd "$COMPILER_DIR" || { echo "Lỗi: Không tìm thấy thư mục $COMPILER_DIR"; exit 1; }

# Thực hiện biên dịch
make clean
make || { echo "Lỗi: Biên dịch thất bại!"; exit 1; }
cd ../..

echo ""
echo "===== ĐANG CHẠY CÁC BÀI TEST NGỮ NGHĨA ====="

# Duyệt qua các file từ example1 đến example6
for i in {1..6}
do
    FILE="$TEST_DIR/example$i.kpl"
    echo "------------------------------"
    echo "ĐANG KIỂM TRA: $FILE"
    
    # Chạy trình biên dịch vừa build xong
    ./"$COMPILER_DIR"/kplc "$FILE"
    
    if [ $? -eq 0 ]; then
        echo ">> KẾT QUẢ: THÀNH CÔNG (Hợp lệ về ngữ nghĩa) [cite: 9, 10]"
    else
        echo ">> KẾT QUẢ: THẤT BẠI (Phát hiện lỗi ngữ nghĩa) [cite: 11, 12]"
    fi
done

echo ""
echo "===== HOÀN TẤT ====="