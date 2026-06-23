/// Informations sur la batterie de l'appareil.
///
/// Renvoyé par `FlutterDeviceInfoPlus.getBatteryInfo()`.
/// Peut être `null` si le service batterie n'est pas disponible
/// (cas rare, ex: certains émulateurs/appareils sans batterie).
class BatteryInfo {
  /// Niveau de charge, de 0 à 100.
  final int batteryLevel;

  /// `"charging"`, `"discharging"`, `"full"`, `"not_charging"` ou
  /// `"unknown"`.
  final String chargingStatus;

  /// `"good"`, `"overheat"`, `"dead"`, `"over_voltage"`, `"failure"`,
  /// `"cold"` ou `"unknown"`.
  final String batteryHealth;

  /// Capacité de la batterie en mAh.
  ///
  /// ⚠️ Non disponible sur tous les appareils : vaut `0` si le système ne
  /// remonte pas `BATTERY_PROPERTY_CHARGE_COUNTER`.
  final int batteryCapacity;

  /// Tension de la batterie, en volts.
  final double batteryVoltage;

  /// Température de la batterie, en degrés Celsius.
  final double batteryTemperature;

  const BatteryInfo({
    required this.batteryLevel,
    required this.chargingStatus,
    required this.batteryHealth,
    required this.batteryCapacity,
    required this.batteryVoltage,
    required this.batteryTemperature,
  });

  factory BatteryInfo.fromMap(Map<dynamic, dynamic> map) {
    return BatteryInfo(
      batteryLevel: (map['batteryLevel'] as num?)?.toInt() ?? -1,
      chargingStatus: map['chargingStatus'] as String? ?? 'unknown',
      batteryHealth: map['batteryHealth'] as String? ?? 'unknown',
      batteryCapacity: (map['batteryCapacity'] as num?)?.toInt() ?? 0,
      batteryVoltage: (map['batteryVoltage'] as num?)?.toDouble() ?? 0.0,
      batteryTemperature:
          (map['batteryTemperature'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, Object?> toMap() {
    return {
      'batteryLevel': batteryLevel,
      'chargingStatus': chargingStatus,
      'batteryHealth': batteryHealth,
      'batteryCapacity': batteryCapacity,
      'batteryVoltage': batteryVoltage,
      'batteryTemperature': batteryTemperature,
    };
  }

  @override
  String toString() => 'BatteryInfo(${toMap()})';
}
