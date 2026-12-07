import 'package:flutter_test/flutter_test.dart';

import 'package:mblab4_036/main.dart';

void main() {
  testWidgets(
      'switches bottom tabs with IndexedStack and pushes/pops ActivityDetailScreen',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('กิจกรรมที่ลงทะเบียน'), findsOneWidget);
    expect(find.text('Leadership Camp 2025'), findsOneWidget);
    expect(find.text('AI Workshop'), findsOneWidget);
    expect(find.text('Volunteer Project'), findsOneWidget);

    await tester.tap(find.text('ทักษะ'));
    await tester.pumpAndSettle();
    expect(find.text('หน้าทักษะ (Skills)'), findsOneWidget);

    await tester.tap(find.text('โปรไฟล์'));
    await tester.pumpAndSettle();
    expect(find.text('หน้าโปรไฟล์ (Profile)'), findsOneWidget);

    await tester.tap(find.text('กิจกรรม'));
    await tester.pumpAndSettle();
    expect(find.text('Leadership Camp 2025'), findsOneWidget);

    await tester.tap(find.text('Leadership Camp 2025'));
    await tester.pumpAndSettle();

    expect(find.text('รายละเอียดกิจกรรม'), findsOneWidget);
    expect(find.text('ชื่อกิจกรรม: Leadership Camp 2025'), findsOneWidget);
    expect(find.text('รหัสกิจกรรม: 1'), findsOneWidget);
    expect(find.text('สถานะปัจจุบัน: Approved'), findsOneWidget);

    await tester.tap(find.text('กลับไปหน้ารายการ'));
    await tester.pumpAndSettle();

    expect(find.text('กิจกรรมที่ลงทะเบียน'), findsOneWidget);
    expect(find.text('Leadership Camp 2025'), findsOneWidget);
  });
}
