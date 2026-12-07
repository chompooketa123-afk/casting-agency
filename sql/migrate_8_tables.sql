-- =====================================================================
-- migrate_8_tables.sql : ปรับฐานข้อมูลบนคลาวด์ (TiDB) ที่มีข้อมูลอยู่แล้ว ให้เหลือ 8 ตารางตาม ER
-- ลำดับที่ต้องทำ
--   1) push โค้ดใหม่ขึ้น main แล้วเปิดเว็บบนคลาวด์ 1 ครั้ง
--      (db.ensure_schema() จะเพิ่มคอลัมน์ ACTOR.photo, ACTOR.portfolio_url และคัดลอกรูปจาก ACTOR_PHOTO ให้เอง)
--   2) ค่อยรันไฟล์นี้ใน TiDB SQL Editor
-- ในเครื่อง (XAMPP) ไม่ต้องใช้ไฟล์นี้ รัน python3 setup_db.py แทน (ได้ 8 ตารางพร้อมข้อมูลตัวอย่างใหม่)
-- คำเตือน: รายการผลงานใน PORTFOLIO จะหายไป (ระบบใหม่เก็บเป็นลิงก์พอร์ตลิงก์เดียวต่อคน)
-- =====================================================================

-- ย้ายรูปอีกรอบกันพลาด (ถ้าขั้น 1 ทำไปแล้ว คำสั่งนี้จะไม่เปลี่ยนอะไร)
UPDATE ACTOR a JOIN ACTOR_PHOTO p ON p.actor_id = a.actor_id SET a.photo = p.photo WHERE a.photo IS NULL;

-- ลบตารางที่เลิกใช้
DROP TABLE IF EXISTS ACTOR_PHOTO;
DROP TABLE IF EXISTS PORTFOLIO;

-- กฎลิงก์พอร์ต (ถ้าขึ้น error ว่ามี constraint นี้แล้ว ให้ข้ามบรรทัดนี้)
ALTER TABLE ACTOR ADD CONSTRAINT ck_actor_port CHECK (portfolio_url REGEXP '^https?://');

-- คนที่เคยเผยแพร่เพราะมีผลงานอย่างเดียว ตอนนี้ไม่มีทั้งทักษะและลิงก์พอร์ต -> ซ่อนโปรไฟล์
UPDATE ACTOR a SET a.is_public = 0
WHERE a.is_public = 1 AND a.portfolio_url IS NULL
  AND NOT EXISTS (SELECT 1 FROM ACTOR_SKILL k WHERE k.actor_id = a.actor_id);
