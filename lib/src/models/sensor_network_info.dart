/// Informations sur les capteurs disponibles sur l'appareil.
///
/// Renvoyé par `FlutterDeviceInfoPlus.getSensorInfo()`.
class SensorInfo {
  /// Liste des capteurs détectés, parmi :
  /// `accelerometer`, `gyroscope`, `magnetometer`, `proximity`, `light`,
  /// `barometer`, `temperature`, `humidity`, `stepCounter`, `heartRate`,
  /// `gravity`, `linearAcceleration`, `rotationVector`, `fingerprint`,
  /// `faceRecognition`.
  final List<String> availableSensors;

  const SensorInfo({required this.availableSensors});

  factory SensorInfo.fromMap(Map<dynamic, dynamic> map) {
    return SensorInfo(
      availableSensors: (map['availableSensors'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          const [],
    );
  }

  /// Raccourci pratique : `sensorInfo.has('accelerometer')`.
  bool has(String sensorName) => availableSensors.contains(sensorName);

  Map<String, Object?> toMap() => {'availableSensors': availableSensors};

  @override
  String toString() => 'SensorInfo(${toMap()})';
}

/// Informations réseau de l'appareil au moment de l'appel.
///
/// Renvoyé par `FlutterDeviceInfoPlus.getNetworkInfo()`.
class NetworkInfo {
  /// `"wifi"`, `"mobile"`, `"ethernet"` ou `"none"`.
  final String connectionType;

  /// Estimation de la vitesse réseau (ex: `"150 Mbps"`, `"4G"`, `"WiFi"`).
  /// Texte libre à but informatif, pas une mesure garantie.
  final String networkSpeed;

  /// `true` si une connexion internet validée est active.
  final bool isConnected;

  /// Adresse IPv4 locale, ou `"unknown"` si non trouvée.
  final String ipAddress;

  /// Adresse MAC, ou `"unknown"`.
  ///
  /// ⚠️ Depuis Android 6.0, l'accès à la vraie adresse MAC Wi-Fi est
  /// fortement restreint par le système pour des raisons de vie privée :
  /// attends-toi à recevoir une adresse factice (`02:00:00:00:00:00`,
  /// filtrée par ce plugin) ou `"unknown"` sur la plupart des appareils
  /// récents, même avec les permissions adéquates.
  final String macAddress;

  const NetworkInfo({
    required this.connectionType,
    required this.networkSpeed,
    required this.isConnected,
    required this.ipAddress,
    required this.macAddress,
  });

  factory NetworkInfo.fromMap(Map<dynamic, dynamic> map) {
    return NetworkInfo(
      connectionType: map['connectionType'] as String? ?? 'none',
      networkSpeed: map['networkSpeed'] as String? ?? 'Unknown',
      isConnected: map['isConnected'] as bool? ?? false,
      ipAddress: map['ipAddress'] as String? ?? 'unknown',
      macAddress: map['macAddress'] as String? ?? 'unknown',
    );
  }

  Map<String, Object?> toMap() {
    return {
      'connectionType': connectionType,
      'networkSpeed': networkSpeed,
      'isConnected': isConnected,
      'ipAddress': ipAddress,
      'macAddress': macAddress,
    };
  }

  @override
  String toString() => 'NetworkInfo(${toMap()})';
}
