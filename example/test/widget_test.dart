import 'dart:ui' show Size;

import 'package:example/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:package_info_plus/package_info_plus.dart';

void main() {
  testWidgets(
      'raising the minimum turns an optional update into a required one',
      (tester) async {
    PackageInfo.setMockInitialValues(
      appName: 'Update Manager Demo',
      packageName: 'com.example.example',
      version: '1.0.0',
      buildNumber: '1',
      buildSignature: '',
    );
    tester.view.physicalSize = const Size(450, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    Future<void> settle() async {
      await tester.pumpAndSettle(const Duration(milliseconds: 100),
          EnginePhase.sendSemanticsUpdate, const Duration(seconds: 5));
    }

    await tester.pumpWidget(const MyApp());
    await settle();
    expect(find.text('Update Available'), findsOneWidget);
    await tester.tap(find.text('Later'));
    await settle();

    await tester.tap(find.text('2.0.0'));
    await settle();
    await tester.tap(find.text('1.5.0'));
    await settle();
    await tester.tap(find.text('Simulate Update Check'));
    await settle();

    expect(find.text('Update Required'), findsOneWidget);
    expect(find.text('Later'), findsNothing);
    expect(find.text('Update Now'), findsOneWidget);
  });
}
