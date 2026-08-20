import Flutter
import UIKit

/// iOS implementation for `flutter_device_specs`.
///
/// ⚠️ This plugin is specialized for Android hardware introspection.
/// On iOS, `getPlatformVersion` returns the OS version, while advanced Android-specific
/// hardware methods return a clean, structured `FlutterError` (UNIMPLEMENTED)
/// instead of failing silently.
public class FlutterDeviceSpecsPlugin: NSObject, FlutterPlugin {
  public static func register(with registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(name: "flutter_device_specs", binaryMessenger: registrar.messenger())
    let instance = FlutterDeviceSpecsPlugin()
    registrar.addMethodCallDelegate(instance, channel: channel)
  }

  public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    switch call.method {
    case "getPlatformVersion":
      result("iOS " + UIDevice.current.systemVersion)

    case "getDeviceInfo", "getMemoryInfo", "getBatteryInfo", "getSensorInfo", "getNetworkInfo":
      result(FlutterError(
        code: "UNIMPLEMENTED",
        message: "\(call.method) is not implemented on iOS. This plugin is tailored for deep Android diagnostics.",
        details: nil
      ))

    default:
      result(FlutterMethodNotImplemented)
    }
  }
}
