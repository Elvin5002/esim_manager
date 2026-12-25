import Foundation

/// Decides from a hardware identifier (e.g. `iPhone19,2`) whether a model has eSIM hardware.
enum EsimDeviceSupport {
  /// Every iPhone from this generation on (iPhone XS / XR, 2018) has eSIM, so new iPhones
  /// are supported without having to be listed here.
  private static let firstEsimIphoneGeneration = 11

  /// iPads with eSIM. Only cellular variants qualify, and the identifier alone does not tell
  /// them apart from Wi-Fi ones, so they have to be listed.
  private static let esimIpads: Set<String> = [
    // iPad 7th / 8th / 9th / 10th gen, iPad (A16)
    "iPad7,12", "iPad11,7", "iPad12,2", "iPad13,19", "iPad15,8",

    // iPad mini 5th / 6th gen, mini (A17 Pro), mini (A20 Pro)
    "iPad11,2", "iPad14,2", "iPad16,2", "iPad19,2",

    // iPad Air 3rd / 4th / 5th gen
    "iPad11,4", "iPad13,2", "iPad13,17",

    // iPad Air 11-inch / 13-inch (M2, M3, M4)
    "iPad14,9", "iPad14,11", "iPad15,4", "iPad15,6", "iPad16,9", "iPad16,11",

    // iPad Pro 11-inch 1st / 2nd / 3rd / 4th gen
    "iPad8,3", "iPad8,4", "iPad8,10", "iPad13,6", "iPad13,7", "iPad14,4",

    // iPad Pro 12.9-inch 3rd / 4th / 5th / 6th gen
    "iPad8,7", "iPad8,8", "iPad8,12", "iPad13,10", "iPad13,11", "iPad14,6",

    // iPad Pro 11-inch / 13-inch (M4, M5)
    "iPad16,4", "iPad16,6", "iPad17,2", "iPad17,4",
  ]

  static func supportsEsim(modelIdentifier: String) -> Bool {
    if let generation = iphoneGeneration(of: modelIdentifier) {
      return generation >= firstEsimIphoneGeneration
    }
    return esimIpads.contains(modelIdentifier)
  }

  /// Returns 19 for `iPhone19,2`, or nil when the identifier is not an iPhone.
  private static func iphoneGeneration(of modelIdentifier: String) -> Int? {
    let prefix = "iPhone"
    guard modelIdentifier.hasPrefix(prefix) else { return nil }
    return Int(modelIdentifier.dropFirst(prefix.count).prefix { $0 != "," })
  }
}
