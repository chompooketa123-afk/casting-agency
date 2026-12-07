-- =====================================================================
-- migrate_cloud.sql : อัปเดตฐานข้อมูลบนคลาวด์ (TiDB) ที่มีข้อมูลอยู่แล้ว ให้ตรงกับโค้ดรอบนี้
--   1) รอบอก/เอว/สะโพก เซนติเมตร -> นิ้ว
--   2) เพิ่มช่องทางติดต่อ (phone, email, line_id, instagram, facebook, tiktok)
--   3) ช่องบังคับ: birth_date, height_cm, phone, email เป็น NOT NULL
-- ในเครื่อง (XAMPP) ไม่ต้องใช้ไฟล์นี้ รัน python3 setup_db.py แทน
-- รันครั้งเดียว ก่อน merge โค้ดเข้า main (ไม่งั้นเว็บบนคลาวด์จะหาคอลัมน์ใหม่ไม่เจอ)
-- บรรทัด DROP CONSTRAINT ถ้าขึ้น error ว่าไม่มี constraint นี้ ให้ข้ามบรรทัดนั้นไป
-- =====================================================================

-- 1) นิ้ว ---------------------------------------------------------------
ALTER TABLE ACTOR DROP CONSTRAINT ck_actor_bust;
ALTER TABLE ACTOR DROP CONSTRAINT ck_actor_waist;
ALTER TABLE ACTOR DROP CONSTRAINT ck_actor_hip;
ALTER TABLE ACTOR CHANGE COLUMN bust_chest_cm bust_chest_in DECIMAL(4,1) NULL;
ALTER TABLE ACTOR CHANGE COLUMN waist_cm      waist_in      DECIMAL(4,1) NULL;
ALTER TABLE ACTOR CHANGE COLUMN hip_cm        hip_in        DECIMAL(4,1) NULL;
UPDATE ACTOR SET bust_chest_in = ROUND(bust_chest_in / 2.54 * 2) / 2,
                 waist_in      = ROUND(waist_in      / 2.54 * 2) / 2,
                 hip_in        = ROUND(hip_in        / 2.54 * 2) / 2;
ALTER TABLE ACTOR ADD CONSTRAINT ck_actor_bust  CHECK (bust_chest_in BETWEEN 15 AND 80);
ALTER TABLE ACTOR ADD CONSTRAINT ck_actor_waist CHECK (waist_in BETWEEN 15 AND 80);
ALTER TABLE ACTOR ADD CONSTRAINT ck_actor_hip   CHECK (hip_in BETWEEN 15 AND 80);

-- 2) ช่องทางติดต่อ ------------------------------------------------------
ALTER TABLE ACTOR ADD COLUMN phone     VARCHAR(15)  NULL;
ALTER TABLE ACTOR ADD COLUMN email     VARCHAR(120) NULL;
ALTER TABLE ACTOR ADD COLUMN line_id   VARCHAR(50)  NULL;
ALTER TABLE ACTOR ADD COLUMN instagram VARCHAR(60)  NULL;
ALTER TABLE ACTOR ADD COLUMN facebook  VARCHAR(120) NULL;
ALTER TABLE ACTOR ADD COLUMN tiktok    VARCHAR(60)  NULL;

-- 3) คนที่มีอยู่แล้วยังไม่มีข้อมูลบังคับ -> ใส่ค่าชั่วคราวให้ก่อน (เจ้าของโปรไฟล์ไปแก้เป็นค่าจริงทีหลัง)
--    เบอร์ 0800000xxx และอีเมล talentxxx@example.com เป็นค่าสมมติ อีเมลไม่ซ้ำกันเพราะใช้รหัสนักแสดง
UPDATE ACTOR SET phone = CONCAT('08', LPAD(actor_id, 8, '0')) WHERE phone IS NULL;
UPDATE ACTOR SET email = CONCAT('talent', LPAD(actor_id, 3, '0'), '@example.com') WHERE email IS NULL;
UPDATE ACTOR SET birth_date = '2000-01-01' WHERE birth_date IS NULL;
UPDATE ACTOR SET height_cm = 165 WHERE height_cm IS NULL;

ALTER TABLE ACTOR MODIFY COLUMN phone      VARCHAR(15)  NOT NULL;
ALTER TABLE ACTOR MODIFY COLUMN email      VARCHAR(120) NOT NULL;
ALTER TABLE ACTOR MODIFY COLUMN birth_date DATE         NOT NULL;
ALTER TABLE ACTOR MODIFY COLUMN height_cm  SMALLINT     NOT NULL;
ALTER TABLE ACTOR ADD CONSTRAINT uq_actor_email UNIQUE (email);
ALTER TABLE ACTOR ADD CONSTRAINT ck_actor_phone CHECK (phone REGEXP '^0[0-9]{8,9}$');
ALTER TABLE ACTOR ADD CONSTRAINT ck_actor_email CHECK (email LIKE '%_@_%._%');
