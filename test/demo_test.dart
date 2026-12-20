import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:project_rebuild/app_data.dart';
import 'package:project_rebuild/home_page.dart';
import 'package:project_rebuild/main.dart';

void main() {
  test('sample writes, completion and reset are local', () async {
    AppData.reset();
    await AppData.add('journal', {'notes': 'Fictional test note'});
    AppData.complete('sample');
    expect(AppData.records['journal']!.length, 1);
    expect(AppData.completed.length, 1);
    AppData.reset();
    expect(AppData.records, isEmpty);
    expect(AppData.completed, isEmpty);
  }, skip: !showcaseDemo);

  testWidgets('real widgets open a populated exercise and complete it', (
    tester,
  ) async {
    AppData.reset();
    await tester.pumpWidget(const MyApp(home: HomePage()));
    await tester.pumpAndSettle();
    expect(find.text('LOCAL SAMPLE · FICTIONAL DATA'), findsOneWidget);
    await tester.tap(find.text('Workouts'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('MONDAY'));
    await tester.tap(find.text('MONDAY'));
    await tester.pumpAndSettle();
    expect(find.text('Sample wall push-up'), findsOneWidget);
    await tester.tap(find.text('Complete sample'));
    await tester.pumpAndSettle();
    expect(AppData.completed.length, 1);
    expect(tester.takeException(), isNull);
  }, skip: !showcaseDemo);

  testWidgets('daily journal saves and reset clears guest edits', (
    tester,
  ) async {
    AppData.reset();
    await tester.pumpWidget(const MyApp(home: HomePage()));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Journal'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byType(TextField).first,
      'Fictional sample reflection',
    );
    await tester.ensureVisible(find.text('Save Check-in'));
    await tester.tap(find.text('Save Check-in'));
    await tester.pumpAndSettle();
    expect(AppData.records['journal']!.length, 1);
    await tester.tap(find.text('Reset sample'));
    await tester.pumpAndSettle();
    expect(AppData.records, isEmpty);
    expect(
      tester.widget<TextField>(find.byType(TextField).first).controller!.text,
      isEmpty,
    );
    expect(tester.takeException(), isNull);
  }, skip: !showcaseDemo);
}
