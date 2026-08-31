import 'package:flutter_device_specs/flutter_device_specs_method_channel.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_device_specs/flutter_device_specs.dart';
import 'package:flutter_device_specs/flutter_device_specs_platform_interface.dart';

class MockFlutterDeviceSpecsPlatform extends FlutterDeviceSpecsPlatform {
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
            totalPhysicalMemory: 8589934592, // 8 GB advertised
            availablePhysicalMemory: 4294967296,
            realPhysicalMemory: 7516192768, // ~7 GB real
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
        const SensorInfo(availableSensors: [SensorType.accelerometer, SensorType.gyroscope]),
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
  final FlutterDeviceSpecsPlatform initialPlatform =
      FlutterDeviceSpecsPlatform.instance;

  test('$MethodChannelFlutterDeviceSpecs is the default instance', () {
    expect(
      initialPlatform,
      isInstanceOf<MethodChannelFlutterDeviceSpecs>(),
    );
  });

  test('getPlatformVersion', () async {
    FlutterDeviceSpecs flutterDeviceSpecsPlugin = FlutterDeviceSpecs();
    MockFlutterDeviceSpecsPlatform fakePlatform =
        MockFlutterDeviceSpecsPlatform();
    FlutterDeviceSpecsPlatform.instance = fakePlatform;

    expect(await flutterDeviceSpecsPlugin.getPlatformVersion(), '42');
  });

  test('getDeviceInfo exposes advertised and real RAM', () async {
    FlutterDeviceSpecs flutterDeviceSpecsPlugin = FlutterDeviceSpecs();
    FlutterDeviceSpecsPlatform.instance = MockFlutterDeviceSpecsPlatform();

    final info = await flutterDeviceSpecsPlugin.getDeviceInfo();

    expect(info.model, 'TestModel');
    expect(info.memoryInfo.isAdvertisedMemory, isTrue);
    expect(info.memoryInfo.totalPhysicalMemoryGB, 8.0);
    expect(
      info.memoryInfo.realPhysicalMemory,
      lessThan(info.memoryInfo.totalPhysicalMemory),
    );
  });

  test('getBatteryInfo returns expected values', () async {
    FlutterDeviceSpecs flutterDeviceSpecsPlugin = FlutterDeviceSpecs();
    FlutterDeviceSpecsPlatform.instance = MockFlutterDeviceSpecsPlatform();

    final battery = await flutterDeviceSpecsPlugin.getBatteryInfo();

    expect(battery, isNotNull);
    expect(battery!.batteryLevel, 80);
    expect(battery.chargingStatus, 'discharging');
  });

  test('getSensorInfo.has() works properly', () async {
    FlutterDeviceSpecs flutterDeviceSpecsPlugin = FlutterDeviceSpecs();
    FlutterDeviceSpecsPlatform.instance = MockFlutterDeviceSpecsPlatform();

    final sensors = await flutterDeviceSpecsPlugin.getSensorInfo();

    expect(sensors.has(SensorType.accelerometer), isTrue);
    expect(sensors.has(SensorType.heartRate), isFalse);
  });

  test('SensorType enhanced enum provides value, label, and description', () {
    for (final sensor in SensorType.values) {
      expect(sensor.value.isNotEmpty, isTrue);
      expect(sensor.label.isNotEmpty, isTrue);
      expect(sensor.description.isNotEmpty, isTrue);
    }

    expect(SensorType.accelerometer.value, 'accelerometer');
    expect(SensorType.accelerometer.label, 'Accéléromètre');
    expect(SensorType.accelerometer.description, contains('accélération'));

    expect(SensorType.gyroscope.label, 'Gyroscope');
    expect(SensorType.proximity.label, 'Capteur de proximité');
    expect(SensorType.fingerprint.label, contains('empreinte'));

    // Parsing helpers
    expect(SensorType.tryParse('accelerometer'), SensorType.accelerometer);
    expect(SensorType.fromValue('gyroscope'), SensorType.gyroscope);
    expect(SensorType.tryParse('non_existent_sensor'), isNull);
    expect(SensorType.tryParse(null), isNull);
  });

  test('SensorInfo toMap and fromMap serialization', () {
    final info = const SensorInfo(
      availableSensors: [SensorType.accelerometer, SensorType.gyroscope],
    );
    final map = info.toMap();

    expect(map['availableSensors'], ['accelerometer', 'gyroscope']);

    final reconstructed = SensorInfo.fromMap(map);
    expect(reconstructed.availableSensors.length, 2);
    expect(reconstructed.has(SensorType.accelerometer), isTrue);
    expect(reconstructed.has(SensorType.gyroscope), isTrue);
  });

  test('getNetworkInfo returns expected values', () async {
    FlutterDeviceSpecs flutterDeviceSpecsPlugin = FlutterDeviceSpecs();
    FlutterDeviceSpecsPlatform.instance = MockFlutterDeviceSpecsPlatform();

    final network = await flutterDeviceSpecsPlugin.getNetworkInfo();

    expect(network.connectionType, 'wifi');
    expect(network.isConnected, isTrue);
  });
}
