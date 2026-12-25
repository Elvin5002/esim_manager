import 'esim_manager_platform_interface.dart';

export 'esim_manager_platform_interface.dart'
    show EsimProfile, InstallResult, InstallStatus, InstallEvent;

/// Entry point for checking eSIM support and starting eSIM installation.
class EsimManager {
  /// Returns the OS name and version, e.g. `iOS 18.0` or `Android 15`.
  Future<String?> getPlatformVersion() {
    return EsimManagerPlatform.instance.getPlatformVersion();
  }

  /// Whether this device has eSIM hardware the app can use.
  ///
  /// On iOS, iPhones sold in mainland China may be reported as supported even
  /// though most of them have no eSIM, because they share model identifiers with
  /// the international versions.
  Future<bool> isEsimSupported() {
    return EsimManagerPlatform.instance.isEsimSupported();
  }

  /// Lists installed eSIM profiles.
  ///
  /// Neither OS exposes this to regular apps, so the list is currently always empty.
  Future<List<EsimProfile>> listProfiles() {
    return EsimManagerPlatform.instance.listProfiles();
  }

  /// Opens the system eSIM setup screen for [lpa], e.g. `LPA:1$smdp.example.com$CODE`.
  ///
  /// [InstallStatus.success] means the setup screen was opened, not that the
  /// user finished installing the eSIM. The OS does not report that back.
  Future<InstallResult> installEsim(String lpa) {
    if (lpa.trim().isEmpty) {
      return Future.value(
        InstallResult(
          status: InstallStatus.failed,
          message: 'LPA string cannot be empty',
        ),
      );
    }
    return EsimManagerPlatform.instance.installEsim(lpa);
  }

  /// Removes an installed profile.
  ///
  /// Neither OS allows this for regular apps, so it currently always returns `false`.
  Future<bool> removeProfile(String profileId) {
    return EsimManagerPlatform.instance.removeProfile(profileId);
  }

  /// Returns the active profile.
  ///
  /// Neither OS exposes this to regular apps, so it currently always returns `null`.
  Future<EsimProfile?> getActiveProfile() {
    return EsimManagerPlatform.instance.getActiveProfile();
  }

  /// Stream of raw install result callbacks from the platform.
  Stream<Map<String, dynamic>> get onInstallResult =>
      EsimManagerPlatform.instance.onInstallResult;

  /// Typed install events that wrap parsed [InstallResult] with raw payload and request id.
  Stream<InstallEvent> get installEvents =>
      EsimManagerPlatform.instance.installEvents;
}
