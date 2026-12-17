import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:project_rebuild/main.dart';
import 'package:project_rebuild/firebase_configuration.dart';
import 'package:project_rebuild/setup_required_page.dart';
import 'package:project_rebuild/video_player_page.dart';

void main() {
  test('missing and partial Firebase config do not open a project', () {
    expect(firebaseOptionsFrom({}), isNull);
    expect(firebaseOptionsFrom({'apiKey': 'fixture'}), isNull);
  });

  test('complete explicit configuration preserves intended project', () {
    final options = firebaseOptionsFrom({
      'apiKey': 'fixture-api-key',
      'appId': 'fixture-app-id',
      'messagingSenderId': 'fixture-sender',
      'projectId': 'fixture-project',
    });
    expect(options?.projectId, 'fixture-project');
  });

  testWidgets('clean checkout shows setup without Firebase', (tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Local setup required'), findsOneWidget);
    expect(find.byType(SetupRequiredPage), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('setup failure is visible and fits a narrow screen', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      const MyApp(home: SetupRequiredPage(initializationFailed: true)),
    );
    expect(find.text('Firebase could not start'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
  testWidgets(
    'invalid video shows an error and disposes without a late controller',
    (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: VideoPlayerPage(videoUrl: 'http://[', exerciseName: 'Fixture'),
        ),
      );
      await tester.pump();
      expect(find.text('Error: Could not load video.'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      expect(tester.takeException(), isNull);
    },
  );
}
