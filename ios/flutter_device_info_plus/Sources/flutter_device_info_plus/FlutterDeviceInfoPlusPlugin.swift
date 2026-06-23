import Flutter
import UIKit

/// Implémentation iOS de `flutter_device_info_plus`.
///
/// ⚠️ Ce plugin est conçu et implémenté pour **Android uniquement**. Toutes
/// les informations qu'il expose (RAM "commerciale" via `advertisedMem`,
/// `/proc/cpuinfo`, `BatteryManager`, `Settings.Secure.ANDROID_ID`...)
/// reposent sur des API strictement Android et n'ont pas d'équivalent
/// direct côté iOS.
///
/// Seule `getPlatformVersion` (méthode d'origine du template du plugin)
/// est implémentée ici, pour rester cohérente avec
/// `FlutterDeviceInfoPlusPlatform`. Toutes les autres méthodes
/// (`getDeviceInfo`, `getMemoryInfo`, `getBatteryInfo`, `getSensorInfo`,
/// `getNetworkInfo`) renvoient une `FlutterError` explicite plutôt que de
/// planter silencieusement, afin qu'un appel par erreur sur iOS donne un
/// message clair côté Dart (remonté comme `PlatformException`).
///
/// Si tu as besoin d'un vrai support iOS un jour, il faudra réécrire
/// chaque méthode avec les API iOS équivalentes (ex: `ProcessInfo`,
/// `UIDevice`, `UIScreen`...) — voir le guide d'intégration pour le détail.
public class FlutterDeviceInfoPlusPlugin: NSObject, FlutterPlugin {
  public static func register(with registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(name: "flutter_device_info_plus", binaryMessenger: registrar.messenger())
    let instance = FlutterDeviceInfoPlusPlugin()
    registrar.addMethodCallDelegate(instance, channel: channel)
  }

  public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    switch call.method {
    case "getPlatformVersion":
      result("iOS " + UIDevice.current.systemVersion)

    case "getDeviceInfo", "getMemoryInfo", "getBatteryInfo", "getSensorInfo", "getNetworkInfo":
      // Non implémenté sur iOS : ce plugin est 100% Android pour ces
      // méthodes. On renvoie une erreur explicite plutôt que
      // `FlutterMethodNotImplemented`, pour un message plus parlant côté
      // Dart si jamais ces méthodes sont appelées par erreur sur iOS.
      result(FlutterError(
        code: "UNIMPLEMENTED",
        message: "\(call.method) n'est pas implémenté sur iOS : ce plugin est conçu pour Android uniquement.",
        details: nil
      ))

    default:
      result(FlutterMethodNotImplemented)
    }
  }
}


// import Flutter
// import UIKit
//
// public class FlutterDeviceInfoPlusPlugin: NSObject, FlutterPlugin {
//   public static func register(with registrar: FlutterPluginRegistrar) {
//     let channel = FlutterMethodChannel(name: "flutter_device_info_plus", binaryMessenger: registrar.messenger())
//     let instance = FlutterDeviceInfoPlusPlugin()
//     registrar.addMethodCallDelegate(instance, channel: channel)
//   }
//
//   public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
//     switch call.method {
//     case "getPlatformVersion":
//       result("iOS " + UIDevice.current.systemVersion)
//     default:
//       result(FlutterMethodNotImplemented)
//     }
//   }
// }
