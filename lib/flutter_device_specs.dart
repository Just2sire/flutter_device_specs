import 'flutter_device_specs_platform_interface.dart';
import 'src/models/battery_info.dart';
import 'src/models/device_info.dart';
import 'src/models/memory_info.dart';
import 'src/models/sensor_network_info.dart';

export 'src/models/device_info.dart';
export 'src/models/battery_info.dart';
export 'src/models/sensor_network_info.dart';
export 'src/models/memory_info.dart';
export 'src/models/processor_info.dart';
export 'src/models/display_info.dart';

/// Public entry point of the `flutter_device_specs` plugin.
///
/// This class delegates to [FlutterDeviceSpecsPlatform.instance]
/// (Federated plugin pattern).
class FlutterDeviceSpecs {
  /// Platform version method retained for basic connectivity checks.
  Future<String?> getPlatformVersion() {
    return FlutterDeviceSpecsPlatform.instance.getPlatformVersion();
  }

  /// Retrieves comprehensive device specifications: identity (model,
  /// manufacturer, OS), CPU, memory (RAM & storage), display, and security.
  Future<DeviceInfo> getDeviceInfo() {
    return FlutterDeviceSpecsPlatform.instance.getDeviceInfo();
  }

  /// Retrieves isolated memory information (commercial & real RAM, storage)
  /// without the overhead of fetching full device specifications.
  Future<MemoryInfo> getMemoryInfo() {
    return FlutterDeviceSpecsPlatform.instance.getMemoryInfo();
  }

  /// Retrieves battery status (level, health, temperature, voltage, capacity).
  ///
  /// Returns `null` if the battery service is unavailable.
  Future<BatteryInfo?> getBatteryInfo() {
    return FlutterDeviceSpecsPlatform.instance.getBatteryInfo();
  }

  /// Retrieves available hardware and biometric sensors on the device.
  Future<SensorInfo> getSensorInfo() {
    return FlutterDeviceSpecsPlatform.instance.getSensorInfo();
  }

  /// Retrieves a live snapshot of network telemetry (connection type,
  /// estimated speed, local IP, MAC address).
  Future<NetworkInfo> getNetworkInfo() {
    return FlutterDeviceSpecsPlatform.instance.getNetworkInfo();
  }
}
