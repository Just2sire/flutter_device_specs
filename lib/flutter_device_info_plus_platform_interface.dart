import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'flutter_device_info_plus_method_channel.dart';

abstract class FlutterDeviceInfoPlusPlatform extends PlatformInterface {
  /// Constructs a FlutterDeviceInfoPlusPlatform.
  FlutterDeviceInfoPlusPlatform() : super(token: _token);

  static final Object _token = Object();

  static FlutterDeviceInfoPlusPlatform _instance = MethodChannelFlutterDeviceInfoPlus();

  /// The default instance of [FlutterDeviceInfoPlusPlatform] to use.
  ///
  /// Defaults to [MethodChannelFlutterDeviceInfoPlus].
  static FlutterDeviceInfoPlusPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [FlutterDeviceInfoPlusPlatform] when
  /// they register themselves.
  static set instance(FlutterDeviceInfoPlusPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
