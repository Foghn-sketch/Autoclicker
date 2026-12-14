#!/bin/sh
# Нужны mingw-w64 и nsis (Ubuntu: apt install gcc-mingw-w64-x86-64 nsis)
set -e
mkdir -p dist
x86_64-w64-mingw32-windres -c 65001 src/app.rc -O coff -o dist/app.res
x86_64-w64-mingw32-gcc -O2 -s -Wall -municode -mwindows -static -DUNICODE -D_UNICODE \
  src/main.c dist/app.res -o dist/AutoClicker.exe -lcomctl32 -lwinmm -lgdi32 -ladvapi32
rm dist/app.res
makensis -V2 -INPUTCHARSET UTF8 installer.nsi
