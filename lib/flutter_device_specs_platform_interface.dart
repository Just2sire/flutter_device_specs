import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'flutter_device_specs_method_channel.dart';
import 'src/models/battery_info.dart';
import 'src/models/device_info.dart';
import 'src/models/memory_info.dart';
import 'src/models/sensor_network_info.dart';

/// Platform interface for `flutter_device_specs`.
abstract class FlutterDeviceSpecsPlatform extends PlatformInterface {
  /// Constructs a FlutterDeviceSpecsPlatform.
  FlutterDeviceSpecsPlatform() : super(token: _token);

  static final Object _token = Object();

  static FlutterDeviceSpecsPlatform _instance =
      MethodChannelFlutterDeviceSpecs();

  /// The default instance of [FlutterDeviceSpecsPlatform] to use.
  static FlutterDeviceSpecsPlatform get instance => _instance;

  /// Platform-specific plugins should set this with their own platform-specific
  /// class that extends [FlutterDeviceSpecsPlatform] when they register themselves.
  static set instance(FlutterDeviceSpecsPlatform instance) {
    PlatformInterface.verify(instance, _token);
    _instance = instance;
  }

  /// Platform version check method.
  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }

  /// Retrieves comprehensive device specifications.
  Future<DeviceInfo> getDeviceInfo() {
    throw UnimplementedError('getDeviceInfo() has not been implemented.');
  }

  /// Retrieves isolated memory information.
  Future<MemoryInfo> getMemoryInfo() {
    throw UnimplementedError('getMemoryInfo() has not been implemented.');
  }

  /// Retrieves battery information.
  Future<BatteryInfo?> getBatteryInfo() {
    throw UnimplementedError('getBatteryInfo() has not been implemented.');
  }

  /// Retrieves sensor availability information.
  Future<SensorInfo> getSensorInfo() {
    throw UnimplementedError('getSensorInfo() has not been implemented.');
  }

  /// Retrieves network state snapshot.
  Future<NetworkInfo> getNetworkInfo() {
    throw UnimplementedError('getNetworkInfo() has not been implemented.');
  }
}
