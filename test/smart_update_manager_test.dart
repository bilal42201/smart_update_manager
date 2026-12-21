import 'package:flutter_test/flutter_test.dart';
import 'package:smart_update_manager/smart_update_manager.dart';

void main() {
  test('a malformed store URL returns false instead of throwing', () async {
    expect(
      await StoreService.openStore(customUrl: 'https://[invalid'),
      isFalse,
    );
  });

  group('AppVersion', () {
    test('parses simple semantic version', () {
      final v = AppVersion.parse('1.2.3');
      expect(v.toString(), '1.2.3');
    });

    test('ignores build number for comparison', () {
      final v1 = AppVersion.parse('1.2.3+45');
      final v2 = AppVersion.parse('1.2.3+1');
      final v3 = AppVersion.parse('1.2.3');
      expect(v1 == v2, isTrue);
      expect(v1 == v3, isTrue);
      expect(v1.compareTo(v2), 0);
      expect(v1.compareTo(v3), 0);
    });

    test('handles shorter versions', () {
      final v = AppVersion.parse('1.2');
      expect(v.toString(), '1.2');
    });

    test('numerical comparison works correctly', () {
      expect(AppVersion.parse('2.0.0') > AppVersion.parse('1.9.9'), isTrue);
      expect(AppVersion.parse('1.2.0') > AppVersion.parse('1.1.9'), isTrue);
      expect(AppVersion.parse('1.2.3') > AppVersion.parse('1.2.2'), isTrue);
    });

    test('malformed version fails safely (defaults to 0.0.0)', () {
      final v = AppVersion.parse('abc.def');
      expect(v == AppVersion.zero(), isTrue);
    });

    test('supports pre-release versions', () {
      expect(
        AppVersion.parse('1.2.3-beta.1') < AppVersion.parse('1.2.3'),
        isTrue,
      );
      expect(
        AppVersion.parse('1.2.3-rc.1') > AppVersion.parse('1.2.3-beta.2'),
        isTrue,
      );
    });
  });

  group('UpdateResolver', () {
    final vCurrent = AppVersion.parse('1.1.0');

    test('Force update when current < minimum', () {
      final state = UpdateResolver.resolve(
        current: vCurrent,
        minimum: AppVersion.parse('1.2.0'),
        latest: AppVersion.parse('1.3.0'),
      );
      expect(state, UpdateState.force);
    });

    test('Soft update when current < latest but >= minimum', () {
      final state = UpdateResolver.resolve(
        current: vCurrent,
        minimum: AppVersion.parse('1.0.0'),
        latest: AppVersion.parse('1.2.0'),
      );
      expect(state, UpdateState.soft);
    });

    test('No update when current >= latest', () {
      final state = UpdateResolver.resolve(
        current: vCurrent,
        minimum: AppVersion.parse('1.0.0'),
        latest: AppVersion.parse('1.1.0'),
      );
      expect(state, UpdateState.none);
    });
  });
}
