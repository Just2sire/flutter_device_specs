import 'memory_info.dart';
import 'processor_info.dart';
import 'display_info.dart';

/// Informations générales sur l'appareil : identité, OS, CPU, mémoire,
/// écran et sécurité.
///
/// Renvoyé par `FlutterDeviceInfoPlus.getDeviceInfo()`.
class DeviceInfo {
  /// Identifiant Android (`Settings.Secure.ANDROID_ID`).
  ///
  /// ⚠️ Cet identifiant est réinitialisé en cas de réinitialisation
  /// d'usine, et peut différer entre apps sur Android 8.0+ selon la
  /// signature de l'application. Ne pas l'utiliser comme identifiant
  /// utilisateur stable côté serveur.
  final String deviceId;

  /// Nom de l'appareil tel que défini par l'utilisateur (Bluetooth/Wi-Fi
  /// Direct), avec fallback sur le nom du modèle si non disponible.
  final String deviceName;

  /// Fabricant de l'appareil (ex: `"samsung"`, `"Google"`).
  final String manufacturer;

  /// Nom du modèle (ex: `"Pixel 8"`).
  final String model;

  /// Marque commerciale (ex: `"google"`).
  final String brand;

  /// Toujours `"Android"` sur ce plugin.
  final String operatingSystem;

  /// Version Android lisible (ex: `"14"`).
  final String systemVersion;

  /// Identifiant de build interne (`Build.ID`).
  final String buildNumber;

  /// Version du noyau Linux (`uname -r` équivalent).
  final String kernelVersion;

  /// Informations détaillées sur le processeur.
  final ProcessorInfo processorInfo;

  /// Informations mémoire (RAM + stockage). Voir [MemoryInfo] pour le détail
  /// de la gestion de la RAM "commerciale" sur Android 14+.
  final MemoryInfo memoryInfo;

  /// Informations sur l'écran.
  final DisplayInfo displayInfo;

  /// Informations de sécurité (verrouillage, biométrie, chiffrement).
  final SecurityInfo securityInfo;

  const DeviceInfo({
    required this.deviceId,
    required this.deviceName,
    required this.manufacturer,
    required this.model,
    required this.brand,
    required this.operatingSystem,
    required this.systemVersion,
    required this.buildNumber,
    required this.kernelVersion,
    required this.processorInfo,
    required this.memoryInfo,
    required this.displayInfo,
    required this.securityInfo,
  });

  factory DeviceInfo.fromMap(Map<dynamic, dynamic> map) {
    return DeviceInfo(
      deviceId: map['deviceId'] as String? ?? 'Unknown',
      deviceName: map['deviceName'] as String? ?? 'Unknown',
      manufacturer: map['manufacturer'] as String? ?? 'Unknown',
      model: map['model'] as String? ?? 'Unknown',
      brand: map['brand'] as String? ?? 'Unknown',
      operatingSystem: map['operatingSystem'] as String? ?? 'Android',
      systemVersion: map['systemVersion'] as String? ?? 'Unknown',
      buildNumber: map['buildNumber'] as String? ?? 'Unknown',
      kernelVersion: map['kernelVersion'] as String? ?? 'Unknown',
      processorInfo: ProcessorInfo.fromMap(
        map['processorInfo'] as Map<dynamic, dynamic>? ?? const {},
      ),
      memoryInfo: MemoryInfo.fromMap(
        map['memoryInfo'] as Map<dynamic, dynamic>? ?? const {},
      ),
      displayInfo: DisplayInfo.fromMap(
        map['displayInfo'] as Map<dynamic, dynamic>? ?? const {},
      ),
      securityInfo: SecurityInfo.fromMap(
        map['securityInfo'] as Map<dynamic, dynamic>? ?? const {},
      ),
    );
  }

  Map<String, Object?> toMap() {
    return {
      'deviceId': deviceId,
      'deviceName': deviceName,
      'manufacturer': manufacturer,
      'model': model,
      'brand': brand,
      'operatingSystem': operatingSystem,
      'systemVersion': systemVersion,
      'buildNumber': buildNumber,
      'kernelVersion': kernelVersion,
      'processorInfo': processorInfo.toMap(),
      'memoryInfo': memoryInfo.toMap(),
      'displayInfo': displayInfo.toMap(),
      'securityInfo': securityInfo.toMap(),
    };
  }

  @override
  String toString() => 'DeviceInfo(${toMap()})';
}
