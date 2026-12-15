import 'package:material_ui/material_ui.dart';

import 'activity_model.dart';
import 'activity_detail_screen.dart'; // จะสร้างในขั้นที่ 4

class ActivityListScreen extends StatelessWidget {
  const ActivityListScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('กิจกรรมที่ลงทะเบียน')),
      body: ListView.builder(
        itemCount: mockActivities.length,
        itemBuilder: (context, index) {
          final activity = mockActivities[index];
          return ListTile(
            leading: Icon(
              switch (activity.id) {
                '1' => Icons.groups,
                '2' => Icons.memory,
                '3' => Icons.volunteer_activism,
                '4' => Icons.present_to_all,
                '5' => Icons.sports_basketball,
                _ => Icons.local_activity,
              },
            ),
            title: Text(activity.title),
            subtitle: Text('สถานะ: ${activity.status}'),
            onTap: () {
              // Push ไปหน้ารายละเอียด และส่ง Object activity ไปด้วย
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      ActivityDetailScreen(activity: activity),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
