#!/bin/bash

# Mengambil persentase sisa ruang penyimpanan pada partisi root (/)
# kita hitung: 100% - %terpakai = %sisa
terpakai=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')
sisa=$((100 - terpakai))

# Menampilkan report berupa notifikasi di terminal
echo "======================================"
echo " NOTIFIKASI SISTEM"
echo "======================================"
echo "Space HDD anda tinggal ${sisa}%"
echo "======================================"
