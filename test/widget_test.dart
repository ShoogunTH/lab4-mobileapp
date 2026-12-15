import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:lab4/activity_model.dart';
import 'package:lab4/main.dart';

void main() {
  testWidgets('Activity photos and details open and return to the list', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.runAsync(() async {
      for (final activity in mockActivities.where(
        (item) => item.imagePath != null,
      )) {
        await precacheImage(
          AssetImage(activity.imagePath!),
          tester.element(find.byType(Scaffold).first),
        );
      }
    });
    await tester.pumpAndSettle();

    for (final activity in mockActivities.where(
      (item) => item.imagePath != null,
    )) {
      await tester.tap(find.text(activity.title));
      await tester.pumpAndSettle();
      expect(find.text('รายละเอียดกิจกรรม'), findsWidgets);
      expect(
        find.byWidgetPredicate(
          (widget) => widget is Image && widget.semanticLabel == activity.title,
        ),
        findsOneWidget,
      );
      if (activity.description.isNotEmpty) {
        await tester.scrollUntilVisible(find.text(activity.description), 150);
        expect(find.text(activity.description), findsOneWidget);
      }
      expect(tester.takeException(), isNull);
      await tester.tap(find.text('กลับไปหน้ารายการ'));
      await tester.pumpAndSettle();
      expect(find.text('กิจกรรมที่ลงทะเบียน'), findsOneWidget);
    }

    await tester.tap(find.text('ทักษะ'));
    await tester.pumpAndSettle();
    expect(find.text('หน้าทักษะ (Skills)'), findsOneWidget);
    await tester.tap(find.text('กิจกรรม'));
    await tester.pumpAndSettle();
    expect(find.text('นำเสนอผลงานหน้าชั้นเรียน'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
