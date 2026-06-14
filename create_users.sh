#!/bin/bash

# Memastikan file daftar user diberikan saat menjalankan script
if [ -z "$1" ]; then
  echo "Gunakan format: sudo ./create_users.sh <nama_file.txt>"
  exit 1
fi

FILE=$1

# Membaca file baris per baris
while IFS= read -r user; do
  # Mengecek apakah user sudah ada
  if id "$user" &>/dev/null; then
    echo "User '$user' sudah ada di sistem."
  else
    # Membuat user baru
    useradd -m "$user"

    # Membuat password dengan format namauser@123
    password="${user}@123"
    echo "$user:$password" | chpasswd

    echo "Berhasil membuat user: $user dengan password: $password"
  fi
done < "$FILE"
