"""
หน้า: โปรไฟล์และพอร์ตของฉัน (ฝั่งนักแสดง)

นักแสดงใส่ชื่อ แท็กทักษะ และลิงก์พอร์ตโฟลิโอของตัวเองที่นี่ แล้วกด 'เผยแพร่โปรไฟล์' เพื่อให้ผู้จัดงานเห็นตอนเลือกนักแสดง
กฎ: ถ้ายังไม่ได้ใส่อะไรเลย (ไม่มีทักษะและไม่มีลิงก์พอร์ต) จะเผยแพร่ไม่ได้ และคนอื่นจะไม่เห็นเรา

ปุ่มในหน้านี้                    ฟังก์ชัน (queries.py)    ตารางที่ถูกแตะ
  'เผยแพร่โปรไฟล์' / 'ซ่อนโปรไฟล์'  set_profile_public      UPDATE ACTOR.is_public (เช็กจาก ACTOR_SKILL + ACTOR.portfolio_url)
  'บันทึกชื่อและแท็ก'              update_actor            UPDATE ACTOR + DELETE/INSERT ACTOR_SKILL
  'บันทึกลิงก์พอร์ต'               set_portfolio_url       UPDATE ACTOR.portfolio_url (ลบลิงก์จนไม่เหลืออะไร ระบบปิดโปรไฟล์ให้เอง)
"""
import streamlit as st

import queries as q
import ui

ui.page_header("โปรไฟล์และพอร์ตของฉัน",
               "ใส่ชื่อ แท็กทักษะ และลิงก์พอร์ตโฟลิโอ แล้วกดเผยแพร่ ผู้จัดงานจะเห็นคุณตอนเลือกนักแสดง",
               eyebrow="สำหรับนักแสดงและโมเดล")

actor_id = ui.actor_picker()
if not actor_id:
    st.stop()
actor = q.get_actor(actor_id)                    # SELECT ... FROM ACTOR
ready = q.profile_readiness(actor_id)            # นับทักษะ (ACTOR_SKILL) และดูว่ามีลิงก์พอร์ต (ACTOR.portfolio_url)

# ---------------------------------------------------------------------
# สถานะการมองเห็น + ปุ่มเผยแพร่/ซ่อน
# ---------------------------------------------------------------------
ui.visibility_panel(ready)
if ready["is_public"]:
    if st.button("ซ่อนโปรไฟล์ (ไม่ให้ใครเห็น)", icon=":material/visibility_off:"):
        ui.do(q.set_profile_public, actor_id, False, ok_msg="ซ่อนโปรไฟล์แล้ว ผู้จัดงานจะไม่เห็นคุณจนกว่าจะเผยแพร่อีกครั้ง")
else:
    if st.button("เผยแพร่โปรไฟล์", type="primary", icon=":material/visibility:", disabled=not ready["ready"],
                 help=None if ready["ready"] else "ต้องมีแท็กทักษะอย่างน้อย 1 อย่าง หรือลิงก์พอร์ตก่อน"):
        ui.do(q.set_profile_public, actor_id, True, ok_msg="เผยแพร่แล้ว ผู้จัดงานเห็นคุณในแคตตาล็อกและผลจับคู่ได้เลย")

tab_info, tab_port, tab_view = st.tabs(["ข้อมูลและแท็ก", "พอร์ตโฟลิโอ", "ตัวอย่างที่ผู้จัดงานเห็น"])

# ---------------------------------------------------------------------
# แท็บ 1 : ชื่อ + แนะนำตัว + แท็กทักษะ
# ---------------------------------------------------------------------
with tab_info:
    k = f"pf{actor_id}"
    name = st.text_input("ชื่อที่แสดง", value=actor["full_name"], key=f"{k}_name")
    bio = st.text_area("แนะนำตัวสั้นๆ", value=actor.get("bio") or "", max_chars=500, key=f"{k}_bio",
                       placeholder="เช่น นางแบบสายแฟชั่นและโฆษณา ถนัดเดินรันเวย์ พูดอังกฤษได้ พร้อมเดินทางทั่วประเทศ")
    ui.section("แท็กทักษะ", "เลือกเฉพาะที่ทำได้จริง ผู้จัดงานจะค้นและจับคู่จากแท็กเหล่านี้")
    chosen = ui.skill_group_pickers(k, q.get_actor_skill_ids(actor_id), cols=2)
    if st.button("บันทึกชื่อและแท็ก", type="primary", icon=":material/save:"):
        was_public = ready["is_public"]
        ok, still_public = ui.do(q.update_actor, actor_id, name, actor["gender"], actor["actor_status"],
                                 actor["appearance_detail"], chosen, bio=bio, rerun=False)
        if ok:
            if was_public and not still_public:
                ui.flash("บันทึกแล้ว แต่ไม่เหลือแท็กและไม่มีลิงก์พอร์ต ระบบจึงซ่อนโปรไฟล์ให้ ผู้จัดงานจะไม่เห็นคุณ", "warning")
            else:
                ui.flash("บันทึกชื่อและแท็กแล้ว")
            st.rerun()
    st.caption("อยากแก้ส่วนสูง สัดส่วน สีผม และรูปลักษณ์อื่นๆ ไปที่เมนู 'สมัคร / แก้โปรไฟล์' แท็บ 'แก้ไขโปรไฟล์ที่มีอยู่'")


# ---------------------------------------------------------------------
# แท็บ 2 : ลิงก์พอร์ตโฟลิโอ (ACTOR.portfolio_url ลิงก์เดียวต่อคน)
# ---------------------------------------------------------------------
with tab_port:
    ui.section("ลิงก์พอร์ตโฟลิโอ", "ลิงก์ไปยังผลงานของคุณ เช่น Google Drive หรือ Instagram เว้นว่าง = ลบลิงก์")
    url = st.text_input("ลิงก์ (ขึ้นต้น https://)", value=actor.get("portfolio_url") or "", max_chars=300,
                        placeholder="https://drive.google.com/...", key=f"port_{actor_id}")
    if st.button("บันทึกลิงก์พอร์ต", type="primary", icon=":material/save:"):
        ok, still_public = ui.do(q.set_portfolio_url, actor_id, url, rerun=False)
        if ok:
            if ready["is_public"] and not still_public:
                ui.flash("บันทึกแล้ว แต่ไม่เหลือแท็กและไม่มีลิงก์พอร์ต ระบบจึงซ่อนโปรไฟล์ให้", "warning")
            else:
                ui.flash("บันทึกลิงก์พอร์ตแล้ว")
            st.rerun()

# ---------------------------------------------------------------------
# แท็บ 3 : ตัวอย่างหน้าโปรไฟล์ที่ผู้จัดงานเห็น
# ---------------------------------------------------------------------
with tab_view:
    if ready["is_public"]:
        st.html('<p class="hint">นี่คือหน้าต่างที่ผู้จัดงานเห็นเมื่อกด \'ดูโปรไฟล์\' ในแคตตาล็อก</p>')
    else:
        st.html('<div class="note">ตอนนี้โปรไฟล์ยังซ่อนอยู่ ผู้จัดงานจะไม่เห็นหน้านี้ นี่คือตัวอย่างว่าจะเห็นอะไรเมื่อเผยแพร่</div>')
    st.html(ui.profile_html(actor, q.get_actor_skills(actor_id)))
