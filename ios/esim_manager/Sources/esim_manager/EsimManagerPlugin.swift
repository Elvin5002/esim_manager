import CoreTelephony
import Flutter
import Foundation
import UIKit

extension UIDevice {
  var modelName: String {
    var systemInfo = utsname()
    uname(&systemInfo)
    let machineMirror = Mirror(reflecting: systemInfo.machine)
    let identifier = machineMirror.children.reduce("") { identifier, element in
      guard let value = element.value as? Int8, value != 0 else { return identifier }
      return identifier + String(UnicodeScalar(UInt8(value)))
    }
    return identifier
  }
}

public class EsimManagerPlugin: NSObject, FlutterPlugin {
  private var channel: FlutterMethodChannel

  public static func register(with registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(name: "esim_manager", binaryMessenger: registrar.messenger())
    let instance = EsimManagerPlugin(channel: channel)
    registrar.addMethodCallDelegate(instance, channel: channel)
  }

  init(channel: FlutterMethodChannel) {
    self.channel = channel
    super.init()
  }

  public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    switch call.method {
    case "isEsimSupported":
      result(isEsimSupported())

    case "listProfiles":
      // iOS: retrieving installed eSIM profiles programmatically is limited; return empty list or not implemented.
      result([Any]())

    case "removeProfile":
      // Requires system UI / entitlements; not implemented in plugin skeleton.
      result(false)

    case "getActiveProfile":
      result(NSNull())

    case "getPlatformVersion":
      result("iOS " + UIDevice.current.systemVersion)

    case "installEsim":
      guard let args = call.arguments as? [String: Any], let lpa = args["lpa"] as? String ?? args["activationCode"] as? String ?? args["lpaString"] as? String else {
        result(false)
        return
      }
      installEsimViaLpa(lpaString: lpa, result: result)

    default:
      result(FlutterMethodNotImplemented)
    }
  }

  private func isEsimSupported() -> Bool {
    // Trust the system when it reports eSIM hardware (this also covers iPads released after this
    // plugin version). It can report false for apps without Apple's eSIM entitlement, so a
    // negative answer still falls through to the model check.
    if #available(iOS 16.0, *), CTCellularPlanProvisioning().supportsEmbeddedSIM {
      return true
    }
    return EsimDeviceSupport.supportsEsim(modelIdentifier: UIDevice.current.modelName)
  }

  private func installEsimViaLpa(lpaString: String, result: @escaping FlutterResult) {
    // Construct Apple's official LPA provisioning URL
    let trimmed = lpaString.trimmingCharacters(in: .whitespacesAndNewlines)
    let lpaCode = trimmed.uppercased().hasPrefix("LPA:") ? trimmed : "LPA:\(trimmed)"
    // `.urlQueryAllowed` keeps separators such as "&" and "+", which would cut the code short.
    var allowed = CharacterSet.urlQueryAllowed
    allowed.remove(charactersIn: "&+=?#")
    let encoded = lpaCode.addingPercentEncoding(withAllowedCharacters: allowed) ?? lpaCode
    let urlString = "https://esimsetup.apple.com/esim_qrcode_provisioning?carddata=\(encoded)"
    guard let url = URL(string: urlString) else {
      result(false)
      return
    }

    DispatchQueue.main.async {
      if UIApplication.shared.canOpenURL(url) {
        UIApplication.shared.open(url, options: [:]) { success in
          result(success)
        }
      } else {
        result(false)
      }
    }
  }
}
