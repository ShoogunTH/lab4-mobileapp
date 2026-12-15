import 'package:material_ui/material_ui.dart';

import 'activity_model.dart';

class ActivityDetailScreen extends StatelessWidget {
  // ประกาศตัวแปรเพื่อรับข้อมูลจาก Constructor
  final Activity activity;
  const ActivityDetailScreen({super.key, required this.activity});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('รายละเอียดกิจกรรม')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ListView(
                children: [
                  if (activity.imagePath != null) ...[
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        activity.imagePath!,
                        fit: BoxFit.fitWidth,
                        semanticLabel: activity.title,
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],
                  Text(
                    'ชื่อกิจกรรม: ${activity.title}',
                    style: const TextStyle(fontSize: 22),
                  ),
                  const SizedBox(height: 10),
                  Text('รหัสกิจกรรม: ${activity.id}'),
                  Text('สถานะปัจจุบัน: ${activity.status}'),
                  if (activity.description.isNotEmpty) ...[
                    const SizedBox(height: 16),
                    const Text(
                      'รายละเอียดกิจกรรม',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(activity.description),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 16),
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
    );
  }
}
