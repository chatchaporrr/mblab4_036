import 'package:flutter/material.dart';

import 'activity_model.dart';

/// Displays the selected Activity object and allows popping back to the list.
class ActivityDetailScreen extends StatelessWidget {
  const ActivityDetailScreen({super.key, required this.activity});

  final Activity activity;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('รายละเอียดกิจกรรม')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'ชื่อกิจกรรม: ${activity.title}',
                style: const TextStyle(fontSize: 22),
              ),
              const SizedBox(height: 10),
              Text('รหัสกิจกรรม: ${activity.id}'),
              Text('สถานะปัจจุบัน: ${activity.status}'),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // ถอดหน้าจอนี้ออกจาก Stack เพื่อย้อนกลับ
                    Navigator.pop(context);
                  },
                  child: const Text('กลับไปหน้ารายการ'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
