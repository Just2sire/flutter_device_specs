import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'flutter_device_info_plus_platform_interface.dart';

/// An implementation of [FlutterDeviceInfoPlusPlatform] that uses method channels.
class MethodChannelFlutterDeviceInfoPlus extends FlutterDeviceInfoPlusPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('flutter_device_info_plus');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>(
      'getPlatformVersion',
    );
    return version;
  }
}
