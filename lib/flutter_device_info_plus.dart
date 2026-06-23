
import 'flutter_device_info_plus_platform_interface.dart';

class FlutterDeviceInfoPlus {
  Future<String?> getPlatformVersion() {
    return FlutterDeviceInfoPlusPlatform.instance.getPlatformVersion();
  }
}
