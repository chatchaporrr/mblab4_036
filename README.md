# Flutter Lab 04: Bottom Navigation & Route Stack (`mblab4_036`)

กิจกรรมฝึกปฏิบัติท้ายบท การพัฒนาระบบนำทางด้วย **Bottom Navigation** และ **Route Stack** สำหรับแอปพลิเคชันบันทึกกิจกรรมด้วย Flutter

## ผู้จัดทำ
- **ชื่อ–สกุล:** นายชัชพล พรหมขวัญ
- **รหัสนิสิต:** `6720210036`

## ภาพผลลัพธ์หน้าจอ (Screenshot)

![Main Tab & Activity List Screen](screenshots/main_tab_screen.png)

## ความสามารถของระบบ (Lab 04 Requirements)
- **Data Model (`lib/activity_model.dart`)**: สร้างคลาส `Activity` (`id`, `title`, `status`) และข้อมูลจำลอง `mockActivities`
- **Bottom Navigation + `IndexedStack` (`lib/main_tab_screen.dart`)**: สลับแท็บ **กิจกรรม (Activities)** / **ทักษะ (Skills)** / **โปรไฟล์ (Profile)** ด้วย `BottomNavigationBar` พร้อมรักษาสถานะของแต่ละแท็บด้วย `IndexedStack`
- **Activity List + Route Stack (`lib/activity_list_screen.dart`)**: แสดงรายการกิจกรรมด้วย `ListView.builder()` และใช้ `Navigator.push` พร้อม `MaterialPageRoute` เพื่อส่ง Object `Activity` ไปยังหน้ารายละเอียด
- **Activity Detail + Pop (`lib/activity_detail_screen.dart`)**: รับข้อมูล `Activity` ผ่าน Constructor แสดงชื่อ รหัส และสถานะกิจกรรม พร้อมปุ่ม `กลับไปหน้ารายการ` ที่เรียก `Navigator.pop(context)` เพื่อกลับมายังบริบทเดิมอย่างถูกต้อง

## โครงสร้างไฟล์หลัก
- `lib/activity_model.dart` — คลาสโมเดล `Activity` และข้อมูลจำลอง `mockActivities`
- `lib/main_tab_screen.dart` — โครงสร้างหลักด้วย `IndexedStack` และ `BottomNavigationBar`
- `lib/activity_list_screen.dart` — หน้ารายการกิจกรรมและส่งข้อมูลข้ามหน้าด้วย `Navigator.push`
- `lib/activity_detail_screen.dart` — หน้ารายละเอียดกิจกรรมและปุ่ม `Navigator.pop`
- `lib/main.dart` — จุดเริ่มต้นแอป (`MaterialApp` ชี้ `home: MainTabScreen()`)
- `test/widget_test.dart` — Widget tests ตรวจสอบการสลับแท็บ, การ Push ส่งข้อมูล และ Pop กลับ

## วิธีรันและทดสอบโปรเจกต์

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```
