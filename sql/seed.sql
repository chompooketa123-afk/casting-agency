-- =====================================================================
-- seed.sql : ข้อมูลตัวอย่างสำหรับ demo (ชื่อและข้อมูลทั้งหมดสมมติ)
-- วันที่ทั้งหมดอิงจาก "วันนี้" (CURDATE) จึงใช้ demo ได้ทุกวันที่รัน
-- ออกแบบให้มีทุกกรณี: คิวชน / ทักษะไม่ครบ / Inactive / งวดเลยกำหนด / ยกเลิก
-- นักแสดงมีข้อมูลรูปร่างและรูปลักษณ์ครบ (ส่วนสูง น้ำหนัก สัดส่วน สีผม สีผิว สีตา ฯลฯ) ไว้ให้ค้นหา/จับคู่
-- =====================================================================
USE casting_agency;

-- ทักษะ 89 อย่าง (5 หมวด: ภาษา / การแสดง / ร่างกายและกีฬา / งานโมเดลลิ่ง / อื่นๆ) ----------------
INSERT INTO SKILL (skill_id, skill_name, skill_type) VALUES
(1, 'ภาษาอังกฤษ', 'Language'),
(2, 'ภาษาจีน', 'Language'),
(3, 'ภาษาญี่ปุ่น', 'Language'),
(4, 'ร้องเพลง', 'Performance'),
(5, 'เต้น', 'Performance'),
(6, 'แสดงบทดราม่า', 'Performance'),
(7, 'แสดงตลก', 'Performance'),
(8, 'แอคชั่น/สตันต์', 'Physical'),
(9, 'ว่ายน้ำ', 'Physical'),
(10, 'ขี่ม้า', 'Physical'),
(11, 'ขับมอเตอร์ไซค์', 'Other'),
(12, 'เล่นกีตาร์', 'Other'),
(13, 'ภาษาเกาหลี', 'Language'),
(14, 'ภาษาฝรั่งเศส', 'Language'),
(15, 'ภาษาเยอรมัน', 'Language'),
(16, 'ภาษาสเปน', 'Language'),
(17, 'ภาษารัสเซีย', 'Language'),
(18, 'ภาษาอาหรับ', 'Language'),
(19, 'ภาษาเวียดนาม', 'Language'),
(20, 'สำเนียงเหนือ (คำเมือง)', 'Language'),
(21, 'สำเนียงอีสาน', 'Language'),
(22, 'สำเนียงใต้', 'Language'),
(23, 'ภาษามือไทย', 'Language'),
(24, 'แสดงบทโรแมนติก', 'Performance'),
(25, 'แสดงบทระทึกขวัญ/สยองขวัญ', 'Performance'),
(26, 'แสดงบทตัวร้าย', 'Performance'),
(27, 'แสดงละครเวที', 'Performance'),
(28, 'ด้นสด (Improvisation)', 'Performance'),
(29, 'ร้องไห้ได้ตามบท', 'Performance'),
(30, 'พากย์เสียง/Voice over', 'Performance'),
(31, 'พิธีกร/MC', 'Performance'),
(32, 'สตรีมเมอร์/ไลฟ์สด', 'Performance'),
(33, 'แร็พ', 'Performance'),
(34, 'เต้นฮิปฮอป', 'Performance'),
(35, 'เต้นแจ๊ส/คอนเทมโพรารี', 'Performance'),
(36, 'เต้นบัลเลต์', 'Performance'),
(37, 'เต้นลาติน/บอลรูม', 'Performance'),
(38, 'เต้นเค-ป็อป', 'Performance'),
(39, 'รำไทย/นาฏศิลป์ไทย', 'Performance'),
(40, 'สแตนด์อัพคอมเมดี้', 'Performance'),
(41, 'มายากล', 'Performance'),
(42, 'มวยไทย', 'Physical'),
(43, 'เทควันโด', 'Physical'),
(44, 'คาราเต้/ยูโด', 'Physical'),
(45, 'ฟันดาบ', 'Physical'),
(46, 'ยิงธนู', 'Physical'),
(47, 'โยคะ', 'Physical'),
(48, 'พิลาทิส', 'Physical'),
(49, 'ยิมนาสติก', 'Physical'),
(50, 'ปีนหน้าผา', 'Physical'),
(51, 'ปั่นจักรยาน', 'Physical'),
(52, 'สเก็ตบอร์ด/โรลเลอร์สเก็ต', 'Physical'),
(53, 'วิ่ง/มาราธอน', 'Physical'),
(54, 'ดำน้ำลึก (Scuba)', 'Physical'),
(55, 'กอล์ฟ', 'Physical'),
(56, 'เทนนิส', 'Physical'),
(57, 'แบดมินตัน', 'Physical'),
(58, 'ฟุตบอล', 'Physical'),
(59, 'บาสเกตบอล', 'Physical'),
(60, 'วอลเลย์บอล', 'Physical'),
(61, 'เล่นเซิร์ฟ', 'Physical'),
(62, 'สกี/สโนว์บอร์ด', 'Physical'),
(63, 'เดินแบบรันเวย์', 'Modeling'),
(64, 'โพสท่าแฟชั่น (Editorial)', 'Modeling'),
(65, 'แบบแคตตาล็อก/อีคอมเมิร์ซ', 'Modeling'),
(66, 'แบบฟิตติ้ง (Fit model)', 'Modeling'),
(67, 'แบบโฆษณา (Commercial)', 'Modeling'),
(68, 'แบบชุดว่ายน้ำ', 'Modeling'),
(69, 'แบบฟิตเนส/สปอร์ตแวร์', 'Modeling'),
(70, 'แบบมือ (Hand model)', 'Modeling'),
(71, 'แบบรองเท้า/ขา', 'Modeling'),
(72, 'แบบผมและความงาม (Beauty)', 'Modeling'),
(73, 'แบบพลัสไซซ์', 'Modeling'),
(74, 'แบบวัยผู้ใหญ่ (Mature)', 'Modeling'),
(75, 'Brand Ambassador/พรีเซนเตอร์', 'Modeling'),
(76, 'แบบอีเวนต์/PG', 'Modeling'),
(77, 'ถ่าย Lookbook/Street style', 'Modeling'),
(78, 'เปียโน/คีย์บอร์ด', 'Other'),
(79, 'ไวโอลิน', 'Other'),
(80, 'กลอง', 'Other'),
(81, 'วาดรูป', 'Other'),
(82, 'ถ่ายภาพ', 'Other'),
(83, 'ทำอาหาร', 'Other'),
(84, 'บาริสต้า/ชงเครื่องดื่ม', 'Other'),
(85, 'มีใบขับขี่รถยนต์', 'Other'),
(86, 'มีพาสปอร์ต พร้อมเดินทางต่างประเทศ', 'Other'),
(87, 'แต่งหน้า/ทำผมเองได้', 'Other'),
(88, 'มีสัตว์เลี้ยงร่วมถ่ายได้', 'Other'),
(89, 'อินฟลูเอนเซอร์ (ผู้ติดตาม 10k+)', 'Other');

-- นักแสดง/โมเดล 36 คน (คนที่ 14 เป็น Inactive) ทุกคนเผยแพร่โปรไฟล์แล้ว (is_public=1) : ข้อมูลรูปร่าง/รูปลักษณ์ครบทุกคน ------------------
INSERT INTO ACTOR (actor_id, full_name, gender, actor_status, appearance_detail, birth_date, height_cm, weight_kg,
                   bust_chest_in, waist_in, hip_in, shoe_size_eu, clothing_size, body_type, skin_tone, hair_color,
                   hair_length, hair_texture, eye_color, has_tattoo, has_piercing, experience_level, province, can_travel,
                   bio, is_public, phone, email, line_id, instagram, facebook, tiktok) VALUES
(1, 'สมหญิง ใจดี', 'Female', 'Active', 'สูง 165 ซม. ผมยาวดำ ผิวขาว', DATE_SUB(CURDATE(), INTERVAL '28-3' YEAR_MONTH), 165, 50, 33, 24.5, 35, 38, 'S', 'Slim', 'Fair', 'Black', 'Long', 'Straight', 'Dark_Brown', 0, 0, 'Professional', 'กรุงเทพมหานคร', 1, 'ทำงานสายนี้มาหลายปี อยู่กรุงเทพฯ ถนัดโพสท่าแฟชั่น (Editorial) และแบบโฆษณา (Commercial) พร้อมเดินทางต่างจังหวัด', 1, '0800000001', 'talent001@example.com', NULL, NULL, 'facebook.com/talent001', NULL),
(2, 'สมชาย รักงาน', 'Male', 'Active', 'สูง 180 ซม. ผมสั้น รูปร่างกำยำ', DATE_SUB(CURDATE(), INTERVAL '32-2' YEAR_MONTH), 180, 82, 39.5, 32.5, 38, 43, 'L', 'Muscular', 'Medium', 'Black', 'Short', 'Straight', 'Dark_Brown', 0, 0, 'Professional', 'กรุงเทพมหานคร', 1, 'ทำงานสายนี้มาหลายปี อยู่กรุงเทพฯ ถนัดแบบโฆษณา (Commercial) และแสดงบทดราม่า พร้อมเดินทางต่างจังหวัด', 1, '0800000002', 'talent002@example.com', NULL, '@talent.002', NULL, NULL),
(3, 'มาลี สุขสันต์', 'Female', 'Active', 'สูง 160 ซม. ผมประบ่า ผิวสองสี', DATE_SUB(CURDATE(), INTERVAL '26-4' YEAR_MONTH), 160, 52, 34, 26, 36, 37, 'S', 'Average', 'Medium', 'Dark_Brown', 'Medium', 'Wavy', 'Brown', 0, 0, 'Intermediate', 'เชียงใหม่', 1, 'มีผลงานต่อเนื่อง อยู่เชียงใหม่ ถนัดแบบแคตตาล็อก/อีคอมเมิร์ซ และแสดงบทดราม่า พร้อมเดินทางต่างจังหวัด', 1, '0800000003', 'talent003@example.com', 'talent003', NULL, NULL, NULL),
(4, 'ธนา เก่งกาจ', 'Male', 'Active', 'สูง 175 ซม. ผมทรงรองทรง ใส่แว่น', DATE_SUB(CURDATE(), INTERVAL '29-1' YEAR_MONTH), 175, 70, 36, 30.5, 37, 42, 'M', 'Average', 'Light', 'Black', 'Short', 'Straight', 'Dark_Brown', 0, 0, 'Intermediate', 'นนทบุรี', 0, 'มีผลงานต่อเนื่อง อยู่นนทบุรี ถนัดแบบโฆษณา (Commercial) และเต้น รับงานในพื้นที่เป็นหลัก', 1, '0800000004', 'talent004@example.com', NULL, '@talent.004', NULL, NULL),
(5, 'กานต์ มีสุข', 'Male', 'Active', 'สูง 172 ซม. ผมยาวประบ่า มีหนวดเครา', DATE_SUB(CURDATE(), INTERVAL '27-5' YEAR_MONTH), 172, 66, 35.5, 30, 36, 41, 'M', 'Slim', 'Medium', 'Dark_Brown', 'Medium', 'Wavy', 'Brown', 0, 1, 'Intermediate', 'กรุงเทพมหานคร', 1, 'มีผลงานต่อเนื่อง อยู่กรุงเทพฯ ถนัดถ่าย Lookbook/Street style และร้องเพลง พร้อมเดินทางต่างจังหวัด', 1, '0800000005', 'talent005@example.com', NULL, NULL, 'facebook.com/talent005', '@talent005'),
(6, 'ปวีณา ศรีงาม', 'Female', 'Active', 'สูง 168 ซม. ผมสั้น รูปร่างเพรียว', DATE_SUB(CURDATE(), INTERVAL '24-2' YEAR_MONTH), 168, 48, 32.5, 23.5, 34.5, 38, 'XS', 'Slim', 'Light', 'Black', 'Short', 'Straight', 'Dark_Brown', 0, 0, 'Intermediate', 'ชลบุรี', 1, 'มีผลงานต่อเนื่อง อยู่ชลบุรี ถนัดแบบรองเท้า/ขา และร้องเพลง พร้อมเดินทางต่างจังหวัด', 1, '0800000006', 'talent006@example.com', 'talent006', '@talent.006', NULL, NULL),
(7, 'ภาณุ แข็งแรง', 'Male', 'Active', 'สูง 185 ซม. ผิวแทน กล้ามแน่น', DATE_SUB(CURDATE(), INTERVAL '30-4' YEAR_MONTH), 185, 90, 42.5, 33, 38.5, 44, 'XL', 'Muscular', 'Tan', 'Black', 'Short', 'Straight', 'Dark_Brown', 0, 0, 'Professional', 'ภูเก็ต', 1, 'ทำงานสายนี้มาหลายปี อยู่ภูเก็ต ถนัดแบบฟิตเนส/สปอร์ตแวร์ พร้อมเดินทางต่างจังหวัด', 1, '0800000007', 'talent007@example.com', NULL, NULL, NULL, NULL),
(8, 'ลลิตา วงศ์ทอง', 'Female', 'Active', 'สูง 170 ซม. ผมสีน้ำตาล หน้าตาลูกครึ่ง', DATE_SUB(CURDATE(), INTERVAL '25-1' YEAR_MONTH), 170, 54, 34, 25, 36, 39, 'S', 'Slim', 'Light', 'Light_Brown', 'Long', 'Wavy', 'Hazel', 0, 1, 'Professional', 'กรุงเทพมหานคร', 1, 'ทำงานสายนี้มาหลายปี อยู่กรุงเทพฯ ถนัดเดินแบบรันเวย์ และโพสท่าแฟชั่น (Editorial) พร้อมเดินทางต่างจังหวัด', 1, '0800000008', 'talent008@example.com', NULL, '@talent.008', NULL, NULL),
(9, 'วีรชัย ภาคภูมิ', 'Male', 'Active', 'สูง 178 ซม. ผมดำเรียบ ท่าทางนิ่ง', DATE_SUB(CURDATE(), INTERVAL '35-3' YEAR_MONTH), 178, 75, 38, 31.5, 37.5, 42, 'L', 'Average', 'Medium', 'Black', 'Short', 'Straight', 'Black', 0, 0, 'Intermediate', 'ขอนแก่น', 1, 'มีผลงานต่อเนื่อง อยู่ขอนแก่น ถนัดแบบวัยผู้ใหญ่ (Mature) และแสดงบทดราม่า พร้อมเดินทางต่างจังหวัด', 1, '0800000009', 'talent009@example.com', 'talent009', NULL, 'facebook.com/talent009', NULL),
(10, 'นภา ฟ้าใส', 'Female', 'Active', 'สูง 163 ซม. ผมหยิก ยิ้มสดใส', DATE_SUB(CURDATE(), INTERVAL '23-5' YEAR_MONTH), 163, 50, 32.5, 24.5, 35.5, 37, 'S', 'Average', 'Medium', 'Dark_Brown', 'Medium', 'Curly', 'Brown', 0, 0, 'Intermediate', 'เชียงใหม่', 1, 'มีผลงานต่อเนื่อง อยู่เชียงใหม่ ถนัดแบบอีเวนต์/PG และเต้น พร้อมเดินทางต่างจังหวัด', 1, '0800000010', 'talent010@example.com', NULL, '@talent.010', NULL, '@talent010'),
(11, 'อนันต์ ไม่กลัว', 'Male', 'Active', 'สูง 182 ซม. มีรอยสักที่แขน', DATE_SUB(CURDATE(), INTERVAL '31-2' YEAR_MONTH), 182, 80, 39.5, 32.5, 38, 43, 'L', 'Athletic', 'Medium', 'Black', 'Short', 'Straight', 'Dark_Brown', 1, 1, 'Professional', 'กรุงเทพมหานคร', 1, 'ทำงานสายนี้มาหลายปี อยู่กรุงเทพฯ ถนัดแบบฟิตเนส/สปอร์ตแวร์ พร้อมเดินทางต่างจังหวัด', 1, '0800000011', 'talent011@example.com', NULL, NULL, NULL, NULL),
(12, 'ชนิดา ดาวเด่น', 'Female', 'Active', 'สูง 166 ซม. ผมยาวสีทอง', DATE_SUB(CURDATE(), INTERVAL '27-1' YEAR_MONTH), 166, 52, 33.5, 25, 35.5, 38, 'S', 'Slim', 'Fair', 'Blonde', 'Long', 'Straight', 'Brown', 0, 0, 'Professional', 'กรุงเทพมหานคร', 1, 'ทำงานสายนี้มาหลายปี อยู่กรุงเทพฯ ถนัดเดินแบบรันเวย์ และโพสท่าแฟชั่น (Editorial) พร้อมเดินทางต่างจังหวัด', 1, '0800000012', 'talent012@example.com', 'talent012', '@talent.012', NULL, NULL),
(13, 'ธีรภัทร เก่งรอบด้าน', 'Male', 'Active', 'สูง 176 ซม. ผมสั้น ผิวขาว', DATE_SUB(CURDATE(), INTERVAL '28-2' YEAR_MONTH), 176, 72, 37.5, 30.5, 37, 42, 'M', 'Athletic', 'Fair', 'Black', 'Short', 'Straight', 'Dark_Brown', 0, 0, 'Professional', 'กรุงเทพมหานคร', 1, 'ทำงานสายนี้มาหลายปี อยู่กรุงเทพฯ ถนัดแบบฟิตติ้ง (Fit model) และแบบโฆษณา (Commercial) พร้อมเดินทางต่างจังหวัด', 1, '0800000013', 'talent013@example.com', NULL, NULL, 'facebook.com/talent013', NULL),
(14, 'พิมพ์ใจ พักงาน', 'Female', 'Inactive', 'สูง 164 ซม. ผมประบ่า (พักงานชั่วคราว)', DATE_SUB(CURDATE(), INTERVAL '29-4' YEAR_MONTH), 164, 53, 33.5, 25.5, 36, 37, 'S', 'Average', 'Light', 'Dark_Brown', 'Medium', 'Straight', 'Brown', 0, 0, 'Beginner', 'สมุทรปราการ', 0, 'เพิ่งเริ่มเข้าวงการ กำลังสร้างผลงาน อยู่สมุทรปราการ ถนัดแบบแคตตาล็อก/อีคอมเมิร์ซ และแสดงบทดราม่า รับงานในพื้นที่เป็นหลัก', 1, '0800000014', 'talent014@example.com', NULL, '@talent.014', NULL, NULL),
(15, 'ศุภกร หน้าใหม่', 'Male', 'Active', 'สูง 170 ซม. ผมสั้น หน้าตาเด็ก', DATE_SUB(CURDATE(), INTERVAL '22-3' YEAR_MONTH), 170, 60, 34.5, 28.5, 35, 41, 'S', 'Slim', 'Light', 'Black', 'Short', 'Straight', 'Dark_Brown', 0, 0, 'Beginner', 'ปทุมธานี', 1, 'เพิ่งเริ่มเข้าวงการ กำลังสร้างผลงาน อยู่ปทุมธานี ถนัดแสดงตลก และสตรีมเมอร์/ไลฟ์สด พร้อมเดินทางต่างจังหวัด', 1, '0800000015', 'talent015@example.com', 'talent015', NULL, NULL, '@talent015'),
(16, 'ณิชา ศรีสุข', 'Female', 'Active', 'สูง 176 ซม. โครงหน้าชัด ไหล่กว้าง เดินแบบมืออาชีพ', DATE_SUB(CURDATE(), INTERVAL '21-2' YEAR_MONTH), 176, 55, 32.5, 24, 35, 40, 'XS', 'Slim', 'Light', 'Black', 'Long', 'Straight', 'Dark_Brown', 0, 1, 'Professional', 'กรุงเทพมหานคร', 1, 'ทำงานสายนี้มาหลายปี อยู่กรุงเทพฯ ถนัดเดินแบบรันเวย์ และโพสท่าแฟชั่น (Editorial) พร้อมเดินทางต่างจังหวัด', 1, '0800000016', 'talent016@example.com', NULL, '@talent.016', NULL, NULL),
(17, 'ภูมิ ธนพล', 'Male', 'Active', 'สูง 187 ซม. โครงหน้าคม สัดส่วนนายแบบ', DATE_SUB(CURDATE(), INTERVAL '24-5' YEAR_MONTH), 187, 73, 38, 30, 36, 44, 'M', 'Slim', 'Medium', 'Black', 'Medium', 'Wavy', 'Dark_Brown', 0, 0, 'Professional', 'กรุงเทพมหานคร', 1, 'ทำงานสายนี้มาหลายปี อยู่กรุงเทพฯ ถนัดเดินแบบรันเวย์ และโพสท่าแฟชั่น (Editorial) พร้อมเดินทางต่างจังหวัด', 1, '0800000017', 'talent017@example.com', NULL, NULL, 'facebook.com/talent017', NULL),
(18, 'อลิซ วิลสัน', 'Female', 'Active', 'สูง 172 ซม. ลูกครึ่งไทย-อังกฤษ ผมบลอนด์ตาสีฟ้า', DATE_SUB(CURDATE(), INTERVAL '26-1' YEAR_MONTH), 172, 58, 34.5, 25, 36, 40, 'M', 'Curvy', 'Fair', 'Blonde', 'Long', 'Wavy', 'Blue', 0, 1, 'Professional', 'กรุงเทพมหานคร', 1, 'ทำงานสายนี้มาหลายปี อยู่กรุงเทพฯ ถนัดโพสท่าแฟชั่น (Editorial) และแบบโฆษณา (Commercial) พร้อมเดินทางต่างจังหวัด', 1, '0800000018', 'talent018@example.com', 'talent018', '@talent.018', NULL, NULL),
(19, 'เควิน ทานากะ', 'Male', 'Active', 'สูง 178 ซม. ลูกครึ่งไทย-ญี่ปุ่น ผมดำเรียบ ท่าทางสุภาพ', DATE_SUB(CURDATE(), INTERVAL '30-3' YEAR_MONTH), 178, 72, 37.5, 30.5, 36.5, 42, 'M', 'Athletic', 'Light', 'Black', 'Short', 'Straight', 'Black', 0, 0, 'Intermediate', 'กรุงเทพมหานคร', 1, 'มีผลงานต่อเนื่อง อยู่กรุงเทพฯ ถนัดแบบโฆษณา (Commercial) และแสดงบทดราม่า พร้อมเดินทางต่างจังหวัด', 1, '0800000019', 'talent019@example.com', NULL, NULL, NULL, NULL),
(20, 'พิมพ์พิชชา อิ่มสุข', 'Female', 'Active', 'สูง 168 ซม. นางแบบพลัสไซซ์ ยิ้มสวย มั่นใจ', DATE_SUB(CURDATE(), INTERVAL '28-5' YEAR_MONTH), 168, 78, 41, 34, 44, 39, 'XL', 'Plus_Size', 'Medium', 'Dark_Brown', 'Medium', 'Wavy', 'Brown', 0, 0, 'Professional', 'กรุงเทพมหานคร', 1, 'ทำงานสายนี้มาหลายปี อยู่กรุงเทพฯ ถนัดแบบแคตตาล็อก/อีคอมเมิร์ซ และแบบโฆษณา (Commercial) พร้อมเดินทางต่างจังหวัด', 1, '0800000020', 'talent020@example.com', NULL, '@talent.020', NULL, '@talent020'),
(21, 'ศักดิ์ชัย มั่นคง', 'Male', 'Active', 'สูง 176 ซม. ผมดอกเลา ท่าทางสุขุม น่าเชื่อถือ', DATE_SUB(CURDATE(), INTERVAL '52-2' YEAR_MONTH), 176, 78, 39.5, 36, 39.5, 43, 'L', 'Average', 'Medium', 'Gray', 'Short', 'Straight', 'Dark_Brown', 0, 0, 'Professional', 'นนทบุรี', 1, 'ทำงานสายนี้มาหลายปี อยู่นนทบุรี ถนัดแบบวัยผู้ใหญ่ (Mature) และแสดงบทดราม่า พร้อมเดินทางต่างจังหวัด', 1, '0800000021', 'talent021@example.com', 'talent021', NULL, 'facebook.com/talent021', NULL),
(22, 'ดารุณี สง่างาม', 'Female', 'Active', 'สูง 162 ซม. ผมสีเงินทรงบ๊อบ ดูสง่าและอบอุ่น', DATE_SUB(CURDATE(), INTERVAL '48-4' YEAR_MONTH), 162, 56, 35.5, 28.5, 37.5, 37, 'M', 'Average', 'Light', 'Gray', 'Medium', 'Straight', 'Brown', 0, 1, 'Professional', 'กรุงเทพมหานคร', 1, 'ทำงานสายนี้มาหลายปี อยู่กรุงเทพฯ ถนัดแบบโฆษณา (Commercial) และแบบวัยผู้ใหญ่ (Mature) พร้อมเดินทางต่างจังหวัด', 1, '0800000022', 'talent022@example.com', NULL, '@talent.022', NULL, NULL),
(23, 'ไอริน เพชรรุ่ง', 'Female', 'Active', 'สูง 165 ซม. ผมสีชมพูพาสเทล สไตล์สตรีท มีรอยสักเล็กๆ ที่ข้อมือ', DATE_SUB(CURDATE(), INTERVAL '22-3' YEAR_MONTH), 165, 47, 31.5, 23.5, 34, 37, 'XS', 'Slim', 'Light', 'Dyed', 'Medium', 'Straight', 'Dark_Brown', 1, 1, 'Intermediate', 'กรุงเทพมหานคร', 1, 'มีผลงานต่อเนื่อง อยู่กรุงเทพฯ ถนัดโพสท่าแฟชั่น (Editorial) และถ่าย Lookbook/Street style พร้อมเดินทางต่างจังหวัด', 1, '0800000023', 'talent023@example.com', NULL, NULL, NULL, NULL),
(24, 'ธนกฤต เหล็กกล้า', 'Male', 'Active', 'สูง 181 ซม. โกนผมเกรียน กล้ามเนื้อชัด มีรอยสักที่ไหล่', DATE_SUB(CURDATE(), INTERVAL '26-2' YEAR_MONTH), 181, 88, 41, 31.5, 38, 43, 'L', 'Muscular', 'Tan', 'Black', 'Shaved', 'Straight', 'Dark_Brown', 1, 0, 'Professional', 'ชลบุรี', 1, 'ทำงานสายนี้มาหลายปี อยู่ชลบุรี ถนัดแบบฟิตเนส/สปอร์ตแวร์ และแสดงบทตัวร้าย พร้อมเดินทางต่างจังหวัด', 1, '0800000024', 'talent024@example.com', 'talent024', '@talent.024', NULL, NULL),
(25, 'ปัณณ์ ภูมิใจ', 'Male', 'Active', 'สูง 175 ซม. ผมทรงเกาหลี หน้าละมุน', DATE_SUB(CURDATE(), INTERVAL '20-4' YEAR_MONTH), 175, 62, 34.5, 27.5, 34.5, 42, 'S', 'Slim', 'Fair', 'Dark_Brown', 'Medium', 'Wavy', 'Brown', 0, 1, 'Beginner', 'กรุงเทพมหานคร', 1, 'เพิ่งเริ่มเข้าวงการ กำลังสร้างผลงาน อยู่กรุงเทพฯ ถนัดโพสท่าแฟชั่น (Editorial) และถ่าย Lookbook/Street style พร้อมเดินทางต่างจังหวัด', 1, '0800000025', 'talent025@example.com', NULL, NULL, 'facebook.com/talent025', '@talent025'),
(26, 'กมลชนก ใจเย็น', 'Female', 'Active', 'สูง 169 ซม. หุ่นนักกีฬา ผิวแทน ผมยาวรวบง่าย', DATE_SUB(CURDATE(), INTERVAL '31-1' YEAR_MONTH), 169, 59, 34.5, 25.5, 36, 38, 'M', 'Athletic', 'Tan', 'Black', 'Long', 'Straight', 'Dark_Brown', 0, 0, 'Professional', 'ภูเก็ต', 1, 'ทำงานสายนี้มาหลายปี อยู่ภูเก็ต ถนัดแบบชุดว่ายน้ำ และแบบฟิตเนส/สปอร์ตแวร์ พร้อมเดินทางต่างจังหวัด', 1, '0800000026', 'talent026@example.com', NULL, '@talent.026', NULL, NULL),
(27, 'วรัญญา น่ารัก', 'Female', 'Active', 'สูง 158 ซม. ตัวเล็ก มือสวย เล็บเรียว', DATE_SUB(CURDATE(), INTERVAL '25-3' YEAR_MONTH), 158, 46, 31.5, 23, 34, 36, 'XS', 'Slim', 'Light', 'Black', 'Medium', 'Straight', 'Brown', 0, 0, 'Intermediate', 'กรุงเทพมหานคร', 0, 'มีผลงานต่อเนื่อง อยู่กรุงเทพฯ ถนัดแบบแคตตาล็อก/อีคอมเมิร์ซ และแบบมือ (Hand model) รับงานในพื้นที่เป็นหลัก', 1, '0800000027', 'talent027@example.com', 'talent027', NULL, NULL, NULL),
(28, 'ปริญญา ล้านนา', 'Male', 'Active', 'สูง 179 ซม. ผมหยิกสั้น พูดคำเมืองได้ธรรมชาติ', DATE_SUB(CURDATE(), INTERVAL '33-2' YEAR_MONTH), 179, 76, 38.5, 31.5, 37.5, 43, 'L', 'Average', 'Medium', 'Dark_Brown', 'Short', 'Curly', 'Brown', 0, 0, 'Intermediate', 'เชียงใหม่', 1, 'มีผลงานต่อเนื่อง อยู่เชียงใหม่ ถนัดร้องเพลง และแสดงบทดราม่า พร้อมเดินทางต่างจังหวัด', 1, '0800000028', 'talent028@example.com', NULL, '@talent.028', NULL, NULL),
(29, 'สุรเชษฐ์ อีสานเฮง', 'Male', 'Active', 'สูง 174 ซม. ผิวแทน ผมหยิก อารมณ์ดี ตลกเป็นธรรมชาติ', DATE_SUB(CURDATE(), INTERVAL '29-5' YEAR_MONTH), 174, 70, 37, 31, 36.5, 41, 'M', 'Average', 'Tan', 'Black', 'Short', 'Curly', 'Dark_Brown', 0, 0, 'Intermediate', 'ขอนแก่น', 1, 'มีผลงานต่อเนื่อง อยู่ขอนแก่น ถนัดร้องเพลง และเต้น พร้อมเดินทางต่างจังหวัด', 1, '0800000029', 'talent029@example.com', NULL, NULL, 'facebook.com/talent029', NULL),
(30, 'พัชรี ทะเลใต้', 'Female', 'Active', 'สูง 161 ซม. ผมยาวดำ พูดสำเนียงใต้ชัด ท่าทางเป็นกันเอง', DATE_SUB(CURDATE(), INTERVAL '34-1' YEAR_MONTH), 161, 55, 34, 27, 37, 37, 'M', 'Average', 'Medium', 'Dark_Brown', 'Long', 'Straight', 'Brown', 0, 0, 'Intermediate', 'สงขลา', 1, 'มีผลงานต่อเนื่อง อยู่สงขลา ถนัดแสดงบทดราม่า และแสดงบทโรแมนติก พร้อมเดินทางต่างจังหวัด', 1, '0800000030', 'talent030@example.com', 'talent030', '@talent.030', NULL, '@talent030'),
(31, 'เมษา ดวงดี', 'Female', 'Active', 'สูง 174 ซม. ผิวเข้มสวย ผมหยิกสั้นทรงแอฟโฟร ออร่าแรง', DATE_SUB(CURDATE(), INTERVAL '27-4' YEAR_MONTH), 174, 60, 34, 25, 36, 40, 'M', 'Athletic', 'Deep', 'Black', 'Short', 'Curly', 'Black', 0, 1, 'Professional', 'กรุงเทพมหานคร', 1, 'ทำงานสายนี้มาหลายปี อยู่กรุงเทพฯ ถนัดเดินแบบรันเวย์ และโพสท่าแฟชั่น (Editorial) พร้อมเดินทางต่างจังหวัด', 1, '0800000031', 'talent031@example.com', NULL, NULL, NULL, NULL),
(32, 'ลีโอ มุลเลอร์', 'Male', 'Active', 'สูง 190 ซม. ลูกครึ่งไทย-เยอรมัน ผมน้ำตาลอ่อน ตาเขียว', DATE_SUB(CURDATE(), INTERVAL '27-2' YEAR_MONTH), 190, 85, 41, 32.5, 38.5, 45, 'L', 'Athletic', 'Fair', 'Light_Brown', 'Medium', 'Wavy', 'Green', 0, 0, 'Professional', 'กรุงเทพมหานคร', 1, 'ทำงานสายนี้มาหลายปี อยู่กรุงเทพฯ ถนัดเดินแบบรันเวย์ และแสดงบทตัวร้าย พร้อมเดินทางต่างจังหวัด', 1, '0800000032', 'talent032@example.com', NULL, '@talent.032', NULL, NULL),
(33, 'มินท์ตรา รัตนา', 'Female', 'Active', 'สูง 172 ซม. ผมสีน้ำตาลแดงยาว หน้าใส มือใหม่หัวใจแรง', DATE_SUB(CURDATE(), INTERVAL '19-5' YEAR_MONTH), 172, 50, 31.5, 23, 34, 39, 'XS', 'Slim', 'Fair', 'Red', 'Long', 'Wavy', 'Hazel', 0, 0, 'Beginner', 'นครราชสีมา', 1, 'เพิ่งเริ่มเข้าวงการ กำลังสร้างผลงาน อยู่นครราชสีมา ถนัดเดินแบบรันเวย์ และโพสท่าแฟชั่น (Editorial) พร้อมเดินทางต่างจังหวัด', 1, '0800000033', 'talent033@example.com', 'talent033', NULL, 'facebook.com/talent033', NULL),
(34, 'ชานนท์ หลี่', 'Male', 'Active', 'สูง 177 ซม. ลูกครึ่งไทย-จีน พูดจีนกลางคล่อง บุคลิกเป็นผู้นำ', DATE_SUB(CURDATE(), INTERVAL '38-3' YEAR_MONTH), 177, 74, 38, 33, 38, 42, 'L', 'Average', 'Light', 'Black', 'Short', 'Straight', 'Black', 0, 0, 'Intermediate', 'กรุงเทพมหานคร', 1, 'มีผลงานต่อเนื่อง อยู่กรุงเทพฯ ถนัดแบบโฆษณา (Commercial) และแสดงบทดราม่า พร้อมเดินทางต่างจังหวัด', 1, '0800000034', 'talent034@example.com', NULL, '@talent.034', NULL, NULL),
(35, 'กันยา มีสง่า', 'Female', 'Active', 'สูง 167 ซม. ผมลอนประบ่า น้ำเสียงนุ่ม เหมาะงานพิธีกรและพากย์', DATE_SUB(CURDATE(), INTERVAL '40-2' YEAR_MONTH), 167, 62, 36, 29, 38.5, 38, 'L', 'Curvy', 'Medium', 'Dark_Brown', 'Medium', 'Wavy', 'Brown', 0, 0, 'Professional', 'กรุงเทพมหานคร', 1, 'ทำงานสายนี้มาหลายปี อยู่กรุงเทพฯ ถนัดแบบโฆษณา (Commercial) และBrand Ambassador/พรีเซนเตอร์ พร้อมเดินทางต่างจังหวัด', 1, '0800000035', 'talent035@example.com', NULL, NULL, NULL, '@talent035'),
(36, 'ไนท์ เฉิดฉาย', 'Other', 'Active', 'สูง 175 ซม. ผมสีเงิน ลุคแอนโดรจินัส มีรอยสักและเจาะหลายจุด', DATE_SUB(CURDATE(), INTERVAL '25-3' YEAR_MONTH), 175, 58, 34, 27, 35.5, 41, 'M', 'Slim', 'Light', 'Dyed', 'Medium', 'Straight', 'Gray', 1, 1, 'Professional', 'กรุงเทพมหานคร', 1, 'ทำงานสายนี้มาหลายปี อยู่กรุงเทพฯ ถนัดเดินแบบรันเวย์ และโพสท่าแฟชั่น (Editorial) พร้อมเดินทางต่างจังหวัด', 1, '0800000036', 'talent036@example.com', 'talent036', '@talent.036', NULL, NULL);

-- ผู้สมัครใหม่ 2 คนที่ยังไม่ได้ใส่ทักษะ/ลิงก์พอร์ต : is_public = 0 จึงไม่โผล่ในแคตตาล็อก ค้นหา และจับคู่ -------
INSERT INTO ACTOR (actor_id, full_name, gender, actor_status, experience_level, bio, is_public, birth_date, height_cm,
                   phone, email, line_id, instagram, facebook, tiktok) VALUES
(37, 'นภัส ใหม่เอี่ยม', 'Female', 'Active', 'Beginner', NULL, 0, DATE_SUB(CURDATE(), INTERVAL '20-1' YEAR_MONTH), 162, '0800000037', 'talent037@example.com', NULL, NULL, 'facebook.com/talent037', NULL),
(38, 'ธีรพล เพิ่งสมัคร', 'Male', 'Active', 'Beginner', NULL, 0, DATE_SUB(CURDATE(), INTERVAL '22-6' YEAR_MONTH), 176, '0800000038', 'talent038@example.com', NULL, '@talent.038', NULL, NULL);

-- ทักษะของนักแสดง (ACTOR_SKILL) -----------------------------------------
INSERT INTO ACTOR_SKILL (actor_id, skill_id) VALUES
(1,1),(1,4),(1,6),(1,64),(1,67),(1,86),(2,1),(2,6),(2,8),(2,11),
(2,67),(2,85),(3,6),(3,7),(3,20),(3,65),(4,1),(4,5),(4,7),(4,67),
(4,84),(5,1),(5,4),(5,12),(5,77),(6,4),(6,5),(6,34),(6,71),(7,8),
(7,9),(7,10),(7,54),(7,69),(8,1),(8,2),(8,6),(8,63),(8,64),(8,65),
(8,86),(9,3),(9,6),(9,21),(9,74),(10,1),(10,5),(10,7),(10,38),(10,76),
(11,8),(11,11),(11,42),(11,69),(12,2),(12,4),(12,5),(12,63),(12,64),(12,72),
(12,87),(13,1),(13,6),(13,8),(13,66),(13,67),(14,1),(14,6),(14,65),(15,7),
(15,32),(16,1),(16,13),(16,38),(16,63),(16,64),(16,66),(16,77),(16,86),(17,1),
(17,2),(17,9),(17,63),(17,64),(17,65),(17,86),(18,1),(18,6),(18,9),(18,24),
(18,64),(18,67),(18,68),(18,86),(19,1),(19,3),(19,6),(19,67),(19,78),(19,83),
(20,1),(20,7),(20,28),(20,65),(20,67),(20,73),(20,89),(21,1),(21,6),(21,26),
(21,27),(21,30),(21,55),(21,74),(21,85),(22,1),(22,6),(22,14),(22,31),(22,67),
(22,74),(22,83),(23,13),(23,32),(23,33),(23,34),(23,38),(23,52),(23,64),(23,77),
(23,89),(24,8),(24,9),(24,11),(24,26),(24,42),(24,50),(24,69),(24,85),(25,1),
(25,4),(25,12),(25,13),(25,38),(25,64),(25,77),(26,1),(26,9),(26,47),(26,48),
(26,53),(26,54),(26,68),(26,69),(26,75),(27,32),(27,65),(27,70),(27,71),(27,81),
(27,82),(27,83),(28,4),(28,6),(28,7),(28,11),(28,12),(28,20),(28,27),(29,4),
(29,5),(29,7),(29,21),(29,40),(29,58),(29,80),(30,6),(30,22),(30,24),(30,29),
(30,39),(30,83),(31,1),(31,14),(31,35),(31,63),(31,64),(31,72),(31,75),(31,86),
(32,1),(32,8),(32,10),(32,15),(32,26),(32,45),(32,62),(32,63),(32,85),(33,1),
(33,36),(33,63),(33,64),(33,68),(34,1),(34,2),(34,6),(34,26),(34,31),(34,55),
(34,67),(35,1),(35,6),(35,7),(35,23),(35,30),(35,31),(35,67),(35,75),(36,1),
(36,4),(36,35),(36,63),(36,64),(36,77),(36,78),(36,87);

-- ลิงก์พอร์ตโฟลิโอ (ACTOR.portfolio_url) : นักแสดง 36 คนแรกมีลิงก์ (ลิงก์สมมติ) / #37 #38 ยังไม่ได้ใส่ ----------
UPDATE ACTOR SET portfolio_url = CONCAT('https://example.com/portfolio/talent', LPAD(actor_id, 3, '0'))
WHERE actor_id <= 36;

-- โปรเจกต์ 3 งาน -----------------------------------------------------------
INSERT INTO PROJECT (project_id, project_name, project_type, project_status, client_name) VALUES
(1, 'ซีรีส์ รักในเงา',        'Series',      'In_Progress', 'ABC Studio'),
(2, 'โฆษณากาแฟ เช้าใหม่',     'Commercial',  'Open',        'Morning Coffee Co.'),
(3, 'MV เพลงฤดูฝน',          'Music_Video', 'Open',        'Rainy Records');

-- บทบาท (ROLE) 6 บท : มีครบทุกสถานะ -------------------------------------
INSERT INTO `ROLE` (role_id, role_name, agreed_fee, role_status, actor_id, project_id) VALUES
(1, 'นางเอก',         120000, 'Confirmed',              1, 1),
(2, 'พระเอก',         100000, 'Confirmed',              2, 1),
(3, 'เพื่อนนางเอก',     30000, 'Selected',               3, 1),
(4, 'พรีเซนเตอร์',      50000, 'Confirmed',              4, 2),
(5, 'นักร้องนำ',        40000, 'Rejected_by_Actor',      5, 3),
(6, 'นักเต้น',          20000, 'Cancelled_by_Organizer', 6, 3);

-- ทักษะที่แต่ละบทต้องการ (ROLE_SKILL) : บท 3 ไม่ระบุทักษะเลย (0,N) --------
INSERT INTO ROLE_SKILL (role_id, skill_id) VALUES
(1,6),
(2,6),(2,8),
(4,7),(4,1),
(5,4),(5,12),
(6,5);

-- ตารางนัดหมาย (SCHEDULE) ---------------------------------------------------
-- จุดสำคัญสำหรับ demo: สมหญิง(1) ติดถ่ายทำ 09:00-17:00 และ สมชาย(2) ติด 14:00-16:00
--                      ในวันเดียวกัน คือ "วันนี้ + 7 วัน"
INSERT INTO SCHEDULE (event_type, event_date, start_time, end_time, role_id) VALUES
('Fitting',   DATE_ADD(CURDATE(), INTERVAL 3 DAY),  '10:00:00', '12:00:00', 1),
('Shoot',     DATE_ADD(CURDATE(), INTERVAL 7 DAY),  '09:00:00', '17:00:00', 1),
('Shoot',     DATE_ADD(CURDATE(), INTERVAL 7 DAY),  '14:00:00', '16:00:00', 2),
('Rehearsal', DATE_ADD(CURDATE(), INTERVAL 5 DAY),  '13:00:00', '15:00:00', 2),
('Shoot',     DATE_ADD(CURDATE(), INTERVAL 8 DAY),  '09:00:00', '15:00:00', 3),
('Shoot',     DATE_ADD(CURDATE(), INTERVAL 10 DAY), '08:00:00', '12:00:00', 4),
('Shoot',     DATE_ADD(CURDATE(), INTERVAL 12 DAY), '09:00:00', '18:00:00', 5),
('Rehearsal', DATE_ADD(CURDATE(), INTERVAL 11 DAY), '10:00:00', '13:00:00', 6);

-- งวดจ่ายเงิน (PAYMENT_INSTALLMENT) -----------------------------------------
-- มีทั้ง Paid / Pending / เลยกำหนด (Pending แต่ due_date ผ่านแล้ว) / Cancelled
INSERT INTO PAYMENT_INSTALLMENT (amount, payment_status, due_date, role_id) VALUES
(60000, 'Paid',      DATE_SUB(CURDATE(), INTERVAL 10 DAY), 1),
(60000, 'Pending',   DATE_ADD(CURDATE(), INTERVAL 20 DAY), 1),
(50000, 'Pending',   DATE_SUB(CURDATE(), INTERVAL 5 DAY),  2),
(50000, 'Pending',   DATE_ADD(CURDATE(), INTERVAL 15 DAY), 2),
(30000, 'Pending',   DATE_ADD(CURDATE(), INTERVAL 30 DAY), 3),
(25000, 'Paid',      DATE_SUB(CURDATE(), INTERVAL 3 DAY),  4),
(25000, 'Pending',   DATE_ADD(CURDATE(), INTERVAL 10 DAY), 4),
(40000, 'Cancelled', DATE_ADD(CURDATE(), INTERVAL 14 DAY), 5),
(10000, 'Paid',      DATE_SUB(CURDATE(), INTERVAL 7 DAY),  6),
(10000, 'Cancelled', DATE_ADD(CURDATE(), INTERVAL 9 DAY),  6);
