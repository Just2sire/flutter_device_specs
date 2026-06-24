import 'package:flutter_device_info_plus/flutter_device_info_plus_method_channel.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_device_info_plus/flutter_device_info_plus.dart';
import 'package:flutter_device_info_plus/flutter_device_info_plus_platform_interface.dart';

/// Implémentation factice de [FlutterDeviceInfoPlusPlatform], utilisée pour
/// tester [FlutterDeviceInfoPlus] sans dépendre d'un vrai appel natif.
class MockFlutterDeviceInfoPlusPlatform extends FlutterDeviceInfoPlusPlatform {
  @override
  Future<String?> getPlatformVersion() => Future.value('42');

  @override
  Future<DeviceInfo> getDeviceInfo() => Future.value(
    DeviceInfo(
      deviceId: 'test-id',
      deviceName: 'Test Device',
      manufacturer: 'TestManufacturer',
      model: 'TestModel',
      brand: 'TestBrand',
      operatingSystem: 'Android',
      systemVersion: '14',
      buildNumber: 'TEST.001',
      kernelVersion: '5.10.0',
      processorInfo: const ProcessorInfo(
        architecture: 'arm64',
        coreCount: 8,
        maxFrequency: 2900,
        processorName: 'Test SoC',
        features: ['NEON', 'AES'],
      ),
      memoryInfo: const MemoryInfo(
        totalPhysicalMemory: 8589934592, // 8 Go "commercial"
        availablePhysicalMemory: 4294967296,
        realPhysicalMemory: 7516192768, // ~7 Go réel
        isAdvertisedMemory: true,
        totalStorageSpace: 137438953472,
        availableStorageSpace: 68719476736,
        usedStorageSpace: 68719476736,
        memoryUsagePercentage: 50.0,
      ),
      displayInfo: const DisplayInfo(
        screenWidth: 1080,
        screenHeight: 2400,
        pixelDensity: 2.75,
        refreshRate: 120.0,
        screenSizeInches: 6.5,
        orientation: 'portrait',
        isHdr: true,
      ),
      securityInfo: const SecurityInfo(
        isDeviceSecure: true,
        hasFingerprint: true,
        hasFaceUnlock: false,
        screenLockEnabled: true,
        encryptionStatus: 'encrypted',
      ),
    ),
  );

  @override
  Future<MemoryInfo> getMemoryInfo() => Future.value(
    const MemoryInfo(
      totalPhysicalMemory: 8589934592,
      availablePhysicalMemory: 4294967296,
      realPhysicalMemory: 7516192768,
      isAdvertisedMemory: true,
      totalStorageSpace: 137438953472,
      availableStorageSpace: 68719476736,
      usedStorageSpace: 68719476736,
      memoryUsagePercentage: 50.0,
    ),
  );

  @override
  Future<BatteryInfo?> getBatteryInfo() => Future.value(
    const BatteryInfo(
      batteryLevel: 80,
      chargingStatus: 'discharging',
      batteryHealth: 'good',
      batteryCapacity: 4500,
      batteryVoltage: 4.1,
      batteryTemperature: 28.5,
    ),
  );

  @override
  Future<SensorInfo> getSensorInfo() => Future.value(
    const SensorInfo(availableSensors: ['accelerometer', 'gyroscope']),
  );

  @override
  Future<NetworkInfo> getNetworkInfo() => Future.value(
    const NetworkInfo(
      connectionType: 'wifi',
      networkSpeed: '300 Mbps',
      isConnected: true,
      ipAddress: '192.168.1.42',
      macAddress: 'unknown',
    ),
  );
}

void main() {
  final FlutterDeviceInfoPlusPlatform initialPlatform =
      FlutterDeviceInfoPlusPlatform.instance;

  test('$MethodChannelFlutterDeviceInfoPlus is the default instance', () {
    expect(
      initialPlatform,
      isInstanceOf<MethodChannelFlutterDeviceInfoPlus>(),
    );
  });

  test('getPlatformVersion', () async {
    FlutterDeviceInfoPlus flutterDeviceInfoPlusPlugin = FlutterDeviceInfoPlus();
    MockFlutterDeviceInfoPlusPlatform fakePlatform =
    MockFlutterDeviceInfoPlusPlatform();
    FlutterDeviceInfoPlusPlatform.instance = fakePlatform;

    expect(await flutterDeviceInfoPlusPlugin.getPlatformVersion(), '42');
  });

  test('getDeviceInfo exposes RAM commerciale et RAM réelle', () async {
    FlutterDeviceInfoPlus flutterDeviceInfoPlusPlugin = FlutterDeviceInfoPlus();
    FlutterDeviceInfoPlusPlatform.instance = MockFlutterDeviceInfoPlusPlatform();

    final info = await flutterDeviceInfoPlusPlugin.getDeviceInfo();

    expect(info.model, 'TestModel');
    expect(info.memoryInfo.isAdvertisedMemory, isTrue);
    expect(info.memoryInfo.totalPhysicalMemoryGB, 8.0);
    expect(
      info.memoryInfo.realPhysicalMemory,
      lessThan(info.memoryInfo.totalPhysicalMemory),
    );
  });

  test('getBatteryInfo renvoie les bonnes valeurs', () async {
    FlutterDeviceInfoPlus flutterDeviceInfoPlusPlugin = FlutterDeviceInfoPlus();
    FlutterDeviceInfoPlusPlatform.instance = MockFlutterDeviceInfoPlusPlatform();

    final battery = await flutterDeviceInfoPlusPlugin.getBatteryInfo();

    expect(battery, isNotNull);
    expect(battery!.batteryLevel, 80);
    expect(battery.chargingStatus, 'discharging');
  });

  test('getSensorInfo.has() fonctionne', () async {
    FlutterDeviceInfoPlus flutterDeviceInfoPlusPlugin = FlutterDeviceInfoPlus();
    FlutterDeviceInfoPlusPlatform.instance = MockFlutterDeviceInfoPlusPlatform();

    final sensors = await flutterDeviceInfoPlusPlugin.getSensorInfo();

    expect(sensors.has('accelerometer'), isTrue);
    expect(sensors.has('heartRate'), isFalse);
  });

  test('getNetworkInfo renvoie les bonnes valeurs', () async {
    FlutterDeviceInfoPlus flutterDeviceInfoPlusPlugin = FlutterDeviceInfoPlus();
    FlutterDeviceInfoPlusPlatform.instance = MockFlutterDeviceInfoPlusPlatform();

    final network = await flutterDeviceInfoPlusPlugin.getNetworkInfo();

    expect(network.connectionType, 'wifi');
    expect(network.isConnected, isTrue);
  });
}
