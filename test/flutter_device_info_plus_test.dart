import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_device_info_plus/flutter_device_info_plus.dart';
import 'package:flutter_device_info_plus/flutter_device_info_plus_platform_interface.dart';
import 'package:flutter_device_info_plus/flutter_device_info_plus_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockFlutterDeviceInfoPlusPlatform
    with MockPlatformInterfaceMixin
    implements FlutterDeviceInfoPlusPlatform {
  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final FlutterDeviceInfoPlusPlatform initialPlatform = FlutterDeviceInfoPlusPlatform.instance;

  test('$MethodChannelFlutterDeviceInfoPlus is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelFlutterDeviceInfoPlus>());
  });

  test('getPlatformVersion', () async {
    FlutterDeviceInfoPlus flutterDeviceInfoPlusPlugin = FlutterDeviceInfoPlus();
    MockFlutterDeviceInfoPlusPlatform fakePlatform = MockFlutterDeviceInfoPlusPlatform();
    FlutterDeviceInfoPlusPlatform.instance = fakePlatform;

    expect(await flutterDeviceInfoPlusPlugin.getPlatformVersion(), '42');
  });
}
