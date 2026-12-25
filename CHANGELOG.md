## 0.2.0
- **Breaking (since 0.1.1):** `installEsim` returns a structured `InstallResult` instead of a boolean. 0.1.1 shipped this without a breaking version number, so please use 0.2.0 instead
- iOS: added support for iPhone 18 Pro, iPhone 18 Pro Max and iPhone Duo. All iPhones from XS / XR on are now recognised, so new models no longer need a plugin update
- iOS: added missing cellular iPads, including iPad (A16), iPad Air (M3, M4), iPad Pro (M5) and iPad mini (A20 Pro)
- iOS: Wi-Fi only iPads are no longer reported as supporting eSIM
- iOS: LPA strings without the `LPA:` prefix or containing characters such as `&` are now handled correctly
- iOS: fixed Swift Package Manager support by moving the package to `ios/esim_manager`
- Documented the public API and corrected the README
- Formatted the code and stopped publishing local build files

## 0.1.1
- Upgraded `installEsim` to return structured `InstallResult` (`success`, `failed`, `pending`) instead of a boolean
- Added input validation for LPA strings in `installEsim`
- Enforced strict Dart and native encapsulation (exported public models, kept platform internals private)
- Fixed example app compilation and updated it to consume `InstallResult`

## 0.1.0
- Added Swift Package Manager support for iOS via `ios/Package.swift`
- Updated iOS eSIM device support list with latest iPhone 16 / 16 Pro / 17 generation model identifiers
- Improved compatibility for future Flutter iOS plugin SPM enforcement

## 0.0.6
- Fixed some issues Android side

## 0.0.5
- Unified install API to `installEsim(lpa)` across Android and iOS
- Android native install now accepts `lpa` argument and opens system eSIM setup link
- iOS native install now accepts `lpa` argument (with backward-compatible fallbacks)
- Updated example app to use LPA-based install flow with sample LPA string
- Updated README to reflect unified install flow and latest usage

## 0.0.4
- Fixed iOS plugin registration issue (removed invalid dartPluginClass)

## 0.0.3
- Fixed iOS CocoaPods integration by adding missing podspec
- Improved iOS plugin structure and stability
- Updated README with clearer Android & iOS usage examples
- Simplified example application for easier onboarding
- Minor internal cleanup and maintenance improvements

## 0.0.2
- Improved README documentation
- Simplified example application
- Added iOS LPA installation as the recommended flow
- Minor API cleanup and stability improvements

## 0.0.1
- Initial release
- eSIM support check
- Android eSIM install
- iOS LPA install
