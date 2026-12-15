class Activity {
  final String id;
  final String title;
  final String status;
  final String description;
  final String? imagePath;
  Activity({
    required this.id,
    required this.title,
    required this.status,
    this.description = '',
    this.imagePath,
  });
}

final List<Activity> mockActivities = [
  Activity(
    id: '1',
    title: 'Leadership Camp 2025',
    status: 'Approved',
    imagePath: 'img/leadership_camp.png',
  ),
  Activity(
    id: '2',
    title: 'AI Workshop',
    status: 'Pending',
    imagePath: 'img/ai_workshop.png',
  ),
  Activity(
    id: '3',
    title: 'Volunteer Project',
    status: 'Rejected',
    imagePath: 'img/volunteer_project.png',
  ),
  Activity(
    id: '4',
    title: 'นำเสนอผลงานหน้าชั้นเรียน',
    status: 'Approved',
    description:
        'ฝึกนำเสนอผลงานหน้าชั้นเรียน อธิบายแนวคิดและขั้นตอนการทำงาน '
        'พร้อมตอบคำถามจากผู้ฟัง เพื่อพัฒนาทักษะการสื่อสารและความมั่นใจในการพูดต่อหน้าผู้อื่น',
    imagePath: 'img/shoopre.png',
  ),
  Activity(
    id: '5',
    title: 'บาสเกตบอลตำแหน่งเซ็นเตอร์',
    status: 'Approved',
    description:
        'เข้าร่วมกิจกรรมบาสเกตบอลของมหาวิท '
        'ฝึกการรีบาวด์ การป้องกันใต้แป้น และการทำคะแนนในเขตใกล้ห่วง '
        'เพื่อพัฒนาสมรรถภาพร่างกายและการทำงานร่วมกับเพื่อนในทีม',
    imagePath: 'img/shooBAS.png',
  ),
];
