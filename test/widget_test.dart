import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_update_manager/smart_update_manager.dart';
import 'package:smart_update_manager/src/ui/update_dialogs.dart';
import 'package:package_info_plus/package_info_plus.dart';

void main() {
  setUpAll(() {
    PackageInfo.setMockInitialValues(
      appName: 'flutter_app_update_manager',
      packageName: 'com.example.test',
      version: '1.0.0',
      buildNumber: '1',
      buildSignature: 'signature',
      installerStore: null,
    );
  });

  test('a latest version alone never forces an update', () async {
    final available = UpdateConfig(
      latestAvailableVersion: AppVersion.parse('1.1.0'),
    );
    final current = UpdateConfig(
      latestAvailableVersion: AppVersion.parse('1.0.0'),
    );

    expect(await UpdateService.checkUpdate(available), UpdateState.soft);
    expect(await UpdateService.checkUpdate(current), UpdateState.none);
  });

  test('an explicit minimum still forces an update', () async {
    final minimum = AppVersion.parse('1.1.0');
    expect(
      await UpdateService.checkUpdate(
        UpdateConfig(minimumRequiredVersion: minimum),
      ),
      UpdateState.force,
    );
    expect(
      await UpdateService.checkUpdate(const UpdateConfig()),
      UpdateState.none,
    );
  });

  testWidgets('UpdateDialog shows default titles and messages', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: UpdateDialog(
          state: UpdateState.soft,
          title: 'Title',
          message: 'Message',
          updateButtonText: 'Update Now',
          onUpdate: () {},
          onLater: () {},
          laterButtonText: 'Later',
        ),
      ),
    );

    expect(find.text('Title'), findsOneWidget);
    expect(find.text('Message'), findsOneWidget);
    expect(find.text('Update Now'), findsOneWidget);
    expect(find.text('Later'), findsOneWidget);
  });

  testWidgets('UpdateDialog applies custom styles', (
    WidgetTester tester,
  ) async {
    const titleStyle = TextStyle(color: Colors.red);
    const messageStyle = TextStyle(color: Colors.blue);

    await tester.pumpWidget(
      MaterialApp(
        home: UpdateDialog(
          state: UpdateState.soft,
          title: 'Title',
          message: 'Message',
          updateButtonText: 'Update Now',
          onUpdate: () {},
          onLater: () {},
          laterButtonText: 'Later',
          titleTextStyle: titleStyle,
          messageTextStyle: messageStyle,
        ),
      ),
    );

    final titleText = tester.widget<Text>(find.text('Title'));
    expect(titleText.style?.color, Colors.red);

    final messageText = tester.widget<Text>(find.text('Message'));
    expect(messageText.style?.color, Colors.blue);
  });

  testWidgets('FlutterAppUpdateManager uses dialogBuilder', (
    WidgetTester tester,
  ) async {
    final config = UpdateConfig(
      minimumRequiredVersion: AppVersion.parse('9.9.9'),
      latestAvailableVersion: AppVersion.parse('9.9.9'),
      customUrl:
          'https://example.com/update', // Use customUrl which works on all platforms
    );

    // Mocking the context and navigator
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) {
            return ElevatedButton(
              onPressed: () async {
                await SmartUpdateManager.checkAndShowUpdate(
                  context,
                  config: config,
                  dialogBuilder: (context, state, onUpdate, onLater) {
                    return const AlertDialog(title: Text('Custom Dialog'));
                  },
                );
              },
              child: const Text('Check Update'),
            );
          },
        ),
      ),
    );

    await tester.tap(find.text('Check Update'));
    await tester.pumpAndSettle();

    expect(find.text('Custom Dialog'), findsOneWidget);
    expect(
      find.text('Update Available'),
      findsNothing,
    ); // Default dialog title should not be there
  });
}
