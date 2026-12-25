// Runs against the real native code: `flutter test integration_test` in example/.

import 'package:esim_manager/esim_manager.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  final plugin = EsimManager();

  testWidgets('getPlatformVersion returns the OS version', (_) async {
    expect(await plugin.getPlatformVersion(), matches(r'^(iOS|Android) \d+'));
  });

  testWidgets('isEsimSupported answers without throwing', (_) async {
    // The value depends on the device; simulators and emulators have no eSIM.
    final supported = await plugin.isEsimSupported();
    debugPrint('isEsimSupported: $supported');
  });

  testWidgets('installEsim rejects a blank LPA string', (_) async {
    final result = await plugin.installEsim('  ');
    expect(result.status, InstallStatus.failed);
  });

  testWidgets('profile placeholders return empty values', (_) async {
    expect(await plugin.listProfiles(), isEmpty);
    expect(await plugin.getActiveProfile(), isNull);
    expect(await plugin.removeProfile('id'), isFalse);
  });
}
