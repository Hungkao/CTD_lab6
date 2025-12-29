Cách chạy

Bash

chmod +x test.sh
Chạy toàn bộ quy trình (Build & Test):

Bash

./test.sh


kết quả hungkao@DESKTOP-FCV8LT8:~/ctd/ctd_lab6$ ./test.sh
===== ĐANG BIÊN DỊCH DỰ ÁN =====
rm -f *.o *~
gcc -c -Wall main.c
gcc -c -Wall parser.c
gcc -c -Wall scanner.c
gcc -c -Wall reader.c
gcc -c -Wall charcode.c
gcc -c -Wall token.c
gcc -c -Wall error.c
gcc -c -Wall symtab.c
gcc -c -Wall semantics.c
gcc -c -Wall debug.c
gcc main.o parser.o scanner.o reader.o charcode.o token.o error.o symtab.o semantics.o debug.o -o kplc

===== ĐANG CHẠY CÁC BÀI TEST NGỮ NGHĨA =====
------------------------------
ĐANG KIỂM TRA: tests/tests/example1.kpl
Program EXAMPLE1
>> KẾT QUẢ: THÀNH CÔNG (Hợp lệ về ngữ nghĩa) [cite: 9, 10]
------------------------------
ĐANG KIỂM TRA: tests/tests/example2.kpl
Program EXAMPLE2
    Var N : Int
    Function F : Int
        Param N : Int

>> KẾT QUẢ: THÀNH CÔNG (Hợp lệ về ngữ nghĩa) [cite: 9, 10]
------------------------------
ĐANG KIỂM TRA: tests/tests/example3.kpl
Program EXAMPLE3
    Var I : Int
    Var N : Int
    Var P : Int
    Var Q : Int
    Var C : Char
    Procedure HANOI
        Param N : Int
        Param S : Int
        Param Z : Int

>> KẾT QUẢ: THÀNH CÔNG (Hợp lệ về ngữ nghĩa) [cite: 9, 10]
------------------------------
ĐANG KIỂM TRA: tests/tests/example4.kpl
Program EXAMPLE4
    Const MAX = 10
    Type T = Int
    Var A : Arr(10,Int)
    Var N : Int
    Var CH : Char
    Procedure INPUT
        Var I : Int
        Var TMP : Int

    Procedure OUTPUT
        Var I : Int

    Function SUM : Int
        Var I : Int
        Var S : Int

>> KẾT QUẢ: THÀNH CÔNG (Hợp lệ về ngữ nghĩa) [cite: 9, 10]
------------------------------
ĐANG KIỂM TRA: tests/tests/example5.kpl
Program EXAMPLE5
    Const C = 1
    Type T = Char
    Function F : Char
        Param I : Int
        Const B = 1
        Type A = Arr(5,Char)

>> KẾT QUẢ: THÀNH CÔNG (Hợp lệ về ngữ nghĩa) [cite: 9, 10]
------------------------------
ĐANG KIỂM TRA: tests/tests/example6.kpl
Program EXAMPLE6
    Const C1 = 10
    Const C2 = 'a'
    Type T1 = Arr(10,Int)
    Var V1 : Int
    Var V2 : Arr(10,Arr(10,Int))
    Function F : Int
        Param P1 : Int
        Param VAR P2 : Char

    Procedure P
        Param V1 : Int
        Const C1 = 'a'
        Const C3 = 10
        Type T1 = Int
        Type T2 = Arr(10,Int)
        Var V2 : Arr(10,Int)
        Var V3 : Char

>> KẾT QUẢ: THÀNH CÔNG (Hợp lệ về ngữ nghĩa) [cite: 9, 10]

===== HOÀN TẤT =====
