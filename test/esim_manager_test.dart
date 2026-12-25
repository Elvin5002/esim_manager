import 'package:flutter_test/flutter_test.dart';
import 'package:esim_manager/esim_manager.dart';
import 'package:esim_manager/esim_manager_platform_interface.dart';
import 'package:esim_manager/esim_manager_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockEsimManagerPlatform
    with MockPlatformInterfaceMixin
    implements EsimManagerPlatform {
  @override
  Future<String?> getPlatformVersion() => Future.value('42');

  @override
  Future<bool> isEsimSupported() => Future.value(true);

  @override
  Future<List<EsimProfile>> listProfiles() => Future.value([
    EsimProfile(
      id: 'p1',
      iccid: 'iccid1',
      eid: 'eid1',
      nickname: 'Work',
      isActive: true,
    ),
  ]);

  @override
  Future<bool> removeProfile(String profileId) => Future.value(true);

  @override
  Future<EsimProfile?> getActiveProfile() => Future.value(
    EsimProfile(
      id: 'p1',
      iccid: 'iccid1',
      eid: 'eid1',
      nickname: 'Work',
      isActive: true,
    ),
  );

  @override
  Stream<Map<String, dynamic>> get onInstallResult => Stream.empty();

  @override
  Stream<InstallEvent> get installEvents => Stream.empty();

  @override
  Future<InstallResult> installEsim(String lpa) =>
      Future.value(InstallResult(status: InstallStatus.success, message: 'ok'));
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final EsimManagerPlatform initialPlatform = EsimManagerPlatform.instance;

  test('$MethodChannelEsimManager is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelEsimManager>());
  });

  test('getPlatformVersion', () async {
    EsimManager esimManagerPlugin = EsimManager();
    MockEsimManagerPlatform fakePlatform = MockEsimManagerPlatform();
    EsimManagerPlatform.instance = fakePlatform;

    expect(await esimManagerPlugin.getPlatformVersion(), '42');
  });

  test('isEsimSupported delegates to platform', () async {
    EsimManager esimManagerPlugin = EsimManager();
    MockEsimManagerPlatform fakePlatform = MockEsimManagerPlatform();
    EsimManagerPlatform.instance = fakePlatform;

    expect(await esimManagerPlugin.isEsimSupported(), isTrue);
  });

  test('listProfiles delegates to platform', () async {
    EsimManager esimManagerPlugin = EsimManager();
    MockEsimManagerPlatform fakePlatform = MockEsimManagerPlatform();
    EsimManagerPlatform.instance = fakePlatform;

    final profiles = await esimManagerPlugin.listProfiles();
    expect(profiles, hasLength(1));
    expect(profiles.first.id, 'p1');
  });

  test('installEsim delegates to platform', () async {
    EsimManager esimManagerPlugin = EsimManager();
    MockEsimManagerPlatform fakePlatform = MockEsimManagerPlatform();
    EsimManagerPlatform.instance = fakePlatform;

    final result = await esimManagerPlugin.installEsim('test-activation-code');
    expect(result.status, InstallStatus.success);
  });

  test('installEsim validates empty lpa', () async {
    EsimManager esimManagerPlugin = EsimManager();
    final result = await esimManagerPlugin.installEsim('   ');
    expect(result.status, InstallStatus.failed);
    expect(result.message, 'LPA string cannot be empty');
  });
}
