import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'flutter_device_specs_platform_interface.dart';
import 'src/models/battery_info.dart';
import 'src/models/device_info.dart';
import 'src/models/memory_info.dart';
import 'src/models/sensor_network_info.dart';

/// An implementation of [FlutterDeviceSpecsPlatform] that uses method channels.
class MethodChannelFlutterDeviceSpecs extends FlutterDeviceSpecsPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('flutter_device_specs');

  @override
  Future<String?> getPlatformVersion() async {
    final version =
        await methodChannel.invokeMethod<String>('getPlatformVersion');
    return version;
  }

  @override
  Future<DeviceInfo> getDeviceInfo() async {
    final Map<dynamic, dynamic>? result =
        await methodChannel.invokeMapMethod<dynamic, dynamic>('getDeviceInfo');
    return DeviceInfo.fromMap(result ?? const {});
  }

  @override
  Future<MemoryInfo> getMemoryInfo() async {
    final Map<dynamic, dynamic>? result =
        await methodChannel.invokeMapMethod<dynamic, dynamic>('getMemoryInfo');
    return MemoryInfo.fromMap(result ?? const {});
  }

  @override
  Future<BatteryInfo?> getBatteryInfo() async {
    final Map<dynamic, dynamic>? result =
        await methodChannel.invokeMapMethod<dynamic, dynamic>('getBatteryInfo');
    if (result == null) return null;
    return BatteryInfo.fromMap(result);
  }

  @override
  Future<SensorInfo> getSensorInfo() async {
    final Map<dynamic, dynamic>? result =
        await methodChannel.invokeMapMethod<dynamic, dynamic>('getSensorInfo');
    return SensorInfo.fromMap(result ?? const {});
  }

  @override
  Future<NetworkInfo> getNetworkInfo() async {
    final Map<dynamic, dynamic>? result =
        await methodChannel.invokeMapMethod<dynamic, dynamic>('getNetworkInfo');
    return NetworkInfo.fromMap(result ?? const {});
  }
}
