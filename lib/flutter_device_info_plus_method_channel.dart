import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'flutter_device_info_plus_platform_interface.dart';
import 'src/models/device_info.dart';
import 'src/models/battery_info.dart';
import 'src/models/sensor_network_info.dart';
import 'src/models/memory_info.dart';

/// Implémentation de [FlutterDeviceInfoPlusPlatform] basée sur un
/// [MethodChannel], utilisée par défaut sur toutes les plateformes
/// (Android implémente réellement les méthodes natives ; iOS, faute
/// d'implémentation native pour ce plugin, renverra une
/// [MissingPluginException] / `UnimplementedError` côté Swift pour les
/// méthodes spécifiques à ce plugin — voir le guide d'intégration).
class MethodChannelFlutterDeviceInfoPlus extends FlutterDeviceInfoPlusPlatform {
  /// Le [MethodChannel] utilisé pour communiquer avec la plateforme native.
  @visibleForTesting
  final methodChannel = const MethodChannel('flutter_device_info_plus');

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
