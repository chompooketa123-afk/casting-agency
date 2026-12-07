#!/bin/bash
# ดับเบิลคลิกไฟล์นี้ = เปิด MySQL + Apache ใน XAMPP, รีเซ็ตข้อมูลตัวอย่าง, เปิด phpMyAdmin และหน้าเว็บ
# วางไฟล์นี้ไว้ในโฟลเดอร์ casting-agency (ที่เดียวกับ app.py)
cd "$(dirname "$0")" || exit 1

XAMPP=/Applications/XAMPP/xamppfiles
APP=app.py                      # อยากใช้เวอร์ชันที่ค้นหาด้วย SQL จริง ให้เปลี่ยนเป็น app_classic.py

echo "=========================================="
echo " Casting Agency : เปิดระบบสำหรับนำเสนอ"
echo "=========================================="

# 1) เปิด MySQL + Apache (จะถามรหัสผ่าน Mac 1 ครั้ง ตอนพิมพ์จะไม่เห็นตัวอักษร)
echo "[1/4] กำลังเปิด MySQL และ Apache ใน XAMPP..."
sudo "$XAMPP/xampp" startmysql  >/dev/null
sudo "$XAMPP/xampp" startapache >/dev/null

# รอจน MySQL พร้อมรับคำสั่ง (สูงสุด 30 วินาที)
for i in $(seq 1 30); do
    "$XAMPP/bin/mysqladmin" -u root ping >/dev/null 2>&1 && break
    sleep 1
done
if ! "$XAMPP/bin/mysqladmin" -u root ping >/dev/null 2>&1; then
    echo "เปิด MySQL ไม่สำเร็จ ลองเปิด XAMPP แล้วกด Start ที่ MySQL Database เอง"
    read -r -p "กด Enter เพื่อปิดหน้าต่างนี้"
    exit 1
fi
echo "      MySQL พร้อมแล้ว"

# เลือก Python ที่มีไลบรารีครบ
PY=python3
if ! python3 -c "import streamlit, mysql.connector" 2>/dev/null && [ -x .venv/bin/python ]; then
    PY=.venv/bin/python
fi

# 2) รีเซ็ตข้อมูลตัวอย่าง (วันที่ในข้อมูลนับจากวันนี้)
echo ""
read -r -p "[2/4] รีเซ็ตข้อมูลกลับเป็นข้อมูลตัวอย่างไหม? ข้อมูลที่กรอกไว้จะหาย (Enter = ใช่ / พิมพ์ n = ไม่) : " ANS
if [ "$ANS" != "n" ] && [ "$ANS" != "N" ]; then
    "$PY" setup_db.py || { read -r -p "สร้างฐานข้อมูลไม่สำเร็จ กด Enter เพื่อปิด"; exit 1; }
else
    echo "      ใช้ข้อมูลเดิม"
fi

# 3) เปิด phpMyAdmin (จอ database)
echo "[3/4] เปิด phpMyAdmin..."
open "http://localhost/phpmyadmin/"

# 4) เปิดหน้าเว็บ
echo "[4/4] เปิดหน้าเว็บที่ http://localhost:8501"
echo ""
echo " ปิดเว็บ : กด Control+C หรือปิดหน้าต่างนี้"
echo " ปิด MySQL/Apache : กด Stop ในหน้า XAMPP (หรือปล่อยไว้ก็ได้)"
echo "=========================================="
exec "$PY" -m streamlit run "$APP" --server.port 8501
