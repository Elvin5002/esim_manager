import 'package:esim_manager/esim_manager.dart';
import 'package:esim_manager/esim_manager_method_channel.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const channel = MethodChannel('esim_manager');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  late MethodChannelEsimManager platform;
  late List<MethodCall> calls;

  void respondWith(Object? Function() reply) {
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call);
      return reply();
    });
  }

  setUp(() {
    platform = MethodChannelEsimManager();
    calls = [];
  });

  tearDown(() => messenger.setMockMethodCallHandler(channel, null));

  test('installEsim sends the LPA string to the platform', () async {
    respondWith(() => true);
    await platform.installEsim(r'LPA:1$smdp.example.com$CODE');
    expect(calls.single.method, 'installEsim');
    expect(calls.single.arguments, {'lpa': r'LPA:1$smdp.example.com$CODE'});
  });

  test('installEsim does not call the platform for a blank LPA', () async {
    respondWith(() => true);
    final result = await platform.installEsim('  ');
    expect(result.status, InstallStatus.failed);
    expect(calls, isEmpty);
  });

  test('installEsim fails when the installer cannot be opened', () async {
    respondWith(() => false);
    final result = await platform.installEsim('code');
    expect(result.status, InstallStatus.failed);
    expect(result.message, 'Failed to launch installer');
  });

  test('installEsim parses a map returned by the platform', () async {
    respondWith(() => {'status': 'failed', 'message': 'lpa empty'});
    final result = await platform.installEsim('code');
    expect(result.status, InstallStatus.failed);
    expect(result.message, 'lpa empty');
  });

  test('installEsim turns a PlatformException into a failed result', () async {
    respondWith(() => throw PlatformException(code: 'x', message: 'boom'));
    final result = await platform.installEsim('code');
    expect(result.status, InstallStatus.failed);
    expect(result.message, 'boom');
  });

  test('isEsimSupported is false on null and on PlatformException', () async {
    respondWith(() => null);
    expect(await platform.isEsimSupported(), isFalse);
    respondWith(() => throw PlatformException(code: 'x'));
    expect(await platform.isEsimSupported(), isFalse);
  });
}
