# 📶 esim_manager

A Flutter plugin to **check eSIM support** and **install eSIM profiles**
on **Android** and **iOS** using official, system-supported provisioning flows.

---

## 📌 Overview

`esim_manager` allows you to:

- Detect whether a device supports **eSIM**
- Install eSIM profiles using a single **LPA string** API on both Android and iOS
- Get a structured result telling you whether the system installer opened

Designed for **travel eSIM apps**, **telecom providers**, **enterprise device onboarding**, and **carrier provisioning flows**.

---

## 🚀 Features

- 🔍 Check if the current device supports **eSIM**
- 📲 Unified install API: `installEsim(lpa)`
- 🤖 **Android** installation using system eSIM setup link
- 🍎 **iOS** installation using Apple’s official **LPA UI**
- ✅ Structured `InstallResult` with status and message
- 🧩 Clean, platform-agnostic Dart API

---

## 📱 Platform Support

| Platform | eSIM Check | eSIM Install |
|--------|-----------|-------------|
| Android | ✅ | ✅ |
| iOS | ✅ | ✅ (LPA URL) |

---

## 📦 Installation

Add the dependency to your `pubspec.yaml`:

```yaml
dependencies:
  esim_manager: ^0.2.0
```

Then run:

```bash
flutter pub get
```

---

## 📥 Import

```dart
import 'package:esim_manager/esim_manager.dart';
```

---

## 📌 Usage

### 🔍 Check eSIM Support

```dart
final esimManager = EsimManager();

final isSupported = await esimManager.isEsimSupported();
print('eSIM supported: $isSupported');
```

---

### 📲 Install eSIM (Android + iOS)

Use one API for both platforms with a valid LPA string:

```dart
final esimManager = EsimManager();

const lpa = r'LPA:1$YOUR_SMDP_ADDRESS$YOUR_ACTIVATION_CODE';
final result = await esimManager.installEsim(lpa);

if (result.status == InstallStatus.success) {
  print('System eSIM setup opened');
} else {
  print('Could not open eSIM setup: ${result.message}');
}
```

`InstallStatus.success` means the system setup screen was opened. The OS does not
tell the app whether the user finished the installation.

On iOS and Android, this opens the system eSIM installation flow.

---

### 🔁 Install Result Events

`installEvents` and `onInstallResult` are reserved for platform install callbacks.
The Android and iOS implementations do not emit any events yet, so use the
`InstallResult` returned by `installEsim` instead.

---

## ⚠️ Notes & Limitations

- iOS **does not allow silent eSIM installation**
- `isEsimSupported()` on iOS covers iPhone XS / XR and every newer iPhone, plus cellular iPads with eSIM
- iPhones sold in mainland China may be reported as supported even though most have no eSIM (they share model identifiers)
- `listProfiles()`, `getActiveProfile()` and `removeProfile()` are placeholders: regular apps are not allowed to do this
- Android installation behavior can vary by OEM and OS implementation
- Always test on **real devices** with eSIM support
- Emulator / Simulator **does not support eSIM**

---

## 🧪 Testing

| Platform | Emulator | Real Device |
|--------|----------|-------------|
| Android | ❌ | ✅ |
| iOS | ❌ | ✅ |

---

## 📄 License

MIT License  
Feel free to use, modify, and contribute.

---

## 🤝 Contributions

Pull requests are welcome.  
For major changes, please open an issue first to discuss what you would like to change.

---

## 💬 Support

If you encounter issues or have feature requests, please open an issue on GitHub.
