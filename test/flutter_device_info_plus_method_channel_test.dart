import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_device_info_plus/flutter_device_info_plus_method_channel.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final platform = MethodChannelFlutterDeviceInfoPlus();
  const channel = MethodChannel('flutter_device_info_plus');

  setUp(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
      switch (methodCall.method) {
        case 'getPlatformVersion':
          return '42';

        case 'getDeviceInfo':
          return {
            'deviceId': 'mock-id',
            'deviceName': 'Mock Device',
            'manufacturer': 'MockCo',
            'model': 'MockModel',
            'brand': 'mock',
            'operatingSystem': 'Android',
            'systemVersion': '14',
            'buildNumber': 'MOCK.1',
            'kernelVersion': '5.10.0-mock',
            'processorInfo': {
              'architecture': 'arm64',
              'coreCount': 8,
              'maxFrequency': 2900,
              'processorName': 'Mock SoC',
              'features': ['NEON'],
            },
            'memoryInfo': {
              'totalPhysicalMemory': 8589934592,
              'availablePhysicalMemory': 4294967296,
              'realPhysicalMemory': 7516192768,
              'isAdvertisedMemory': true,
              'totalStorageSpace': 137438953472,
              'availableStorageSpace': 68719476736,
              'usedStorageSpace': 68719476736,
              'memoryUsagePercentage': 50.0,
            },
            'displayInfo': {
              'screenWidth': 1080,
              'screenHeight': 2400,
              'pixelDensity': 2.75,
              'refreshRate': 120.0,
              'screenSizeInches': 6.5,
              'orientation': 'portrait',
              'isHdr': true,
            },
            'securityInfo': {
              'isDeviceSecure': true,
              'hasFingerprint': true,
              'hasFaceUnlock': false,
              'screenLockEnabled': true,
              'encryptionStatus': 'encrypted',
            },
          };

        case 'getMemoryInfo':
          return {
            'totalPhysicalMemory': 8589934592,
            'availablePhysicalMemory': 4294967296,
            'realPhysicalMemory': 7516192768,
            'isAdvertisedMemory': true,
            'totalStorageSpace': 137438953472,
            'availableStorageSpace': 68719476736,
            'usedStorageSpace': 68719476736,
            'memoryUsagePercentage': 50.0,
          };

        case 'getBatteryInfo':
          return {
            'batteryLevel': 80,
            'chargingStatus': 'discharging',
            'batteryHealth': 'good',
            'batteryCapacity': 4500,
            'batteryVoltage': 4.1,
            'batteryTemperature': 28.5,
          };

        case 'getSensorInfo':
          return {
            'availableSensors': ['accelerometer', 'gyroscope'],
          };

        case 'getNetworkInfo':
          return {
            'connectionType': 'wifi',
            'networkSpeed': '300 Mbps',
            'isConnected': true,
            'ipAddress': '192.168.1.42',
            'macAddress': 'unknown',
          };

        default:
          return null;
      }
    });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  test('getPlatformVersion', () async {
    expect(await platform.getPlatformVersion(), '42');
  });

  test('getDeviceInfo décode correctement la RAM commerciale', () async {
    final info = await platform.getDeviceInfo();

    expect(info.model, 'MockModel');
    expect(info.memoryInfo.isAdvertisedMemory, isTrue);
    expect(info.memoryInfo.totalPhysicalMemoryGB, 8.0);
    expect(
      info.memoryInfo.realPhysicalMemory,
      lessThan(info.memoryInfo.totalPhysicalMemory),
    );
  });

  test('getMemoryInfo décode correctement', () async {
    final mem = await platform.getMemoryInfo();

    expect(mem.totalPhysicalMemoryGB, 8.0);
    expect(mem.memoryUsagePercentage, 50.0);
  });

  test('getBatteryInfo décode correctement', () async {
    final battery = await platform.getBatteryInfo();

    expect(battery, isNotNull);
    expect(battery!.batteryLevel, 80);
  });

  test('getSensorInfo décode correctement', () async {
    final sensors = await platform.getSensorInfo();

    expect(sensors.has('accelerometer'), isTrue);
  });

  test('getNetworkInfo décode correctement', () async {
    final network = await platform.getNetworkInfo();

    expect(network.connectionType, 'wifi');
    expect(network.isConnected, isTrue);
  });
}
