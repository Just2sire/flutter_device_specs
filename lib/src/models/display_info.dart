/// Informations sur l'écran de l'appareil.
class DisplayInfo {
  /// Largeur de l'écran en pixels.
  final int screenWidth;

  /// Hauteur de l'écran en pixels.
  final int screenHeight;

  /// Densité de pixels, en multiple de 160 dpi (ex: `2.0` pour du `xhdpi`).
  final double pixelDensity;

  /// Taux de rafraîchissement de l'écran, en Hz.
  final double refreshRate;

  /// Taille diagonale estimée de l'écran, en pouces.
  final double screenSizeInches;

  /// `"landscape"` ou `"portrait"`.
  final String orientation;

  /// `true` si l'écran supporte le HDR (Android 7.0+ uniquement).
  final bool isHdr;

  const DisplayInfo({
    required this.screenWidth,
    required this.screenHeight,
    required this.pixelDensity,
    required this.refreshRate,
    required this.screenSizeInches,
    required this.orientation,
    required this.isHdr,
  });

  factory DisplayInfo.fromMap(Map<dynamic, dynamic> map) {
    return DisplayInfo(
      screenWidth: (map['screenWidth'] as num?)?.toInt() ?? 0,
      screenHeight: (map['screenHeight'] as num?)?.toInt() ?? 0,
      pixelDensity: (map['pixelDensity'] as num?)?.toDouble() ?? 0.0,
      refreshRate: (map['refreshRate'] as num?)?.toDouble() ?? 0.0,
      screenSizeInches: (map['screenSizeInches'] as num?)?.toDouble() ?? 0.0,
      orientation: map['orientation'] as String? ?? 'portrait',
      isHdr: map['isHdr'] as bool? ?? false,
    );
  }

  Map<String, Object?> toMap() {
    return {
      'screenWidth': screenWidth,
      'screenHeight': screenHeight,
      'pixelDensity': pixelDensity,
      'refreshRate': refreshRate,
      'screenSizeInches': screenSizeInches,
      'orientation': orientation,
      'isHdr': isHdr,
    };
  }

  @override
  String toString() => 'DisplayInfo(${toMap()})';
}

/// Informations de sécurité de l'appareil.
class SecurityInfo {
  /// `true` si l'appareil a un verrouillage d'écran sécurisé actif
  /// (code, schéma, mot de passe, biométrie...).
  final bool isDeviceSecure;

  /// `true` si l'appareil dispose d'un capteur d'empreinte digitale.
  final bool hasFingerprint;

  /// `true` si l'appareil supporte la reconnaissance faciale
  /// (Android 9.0+ uniquement).
  final bool hasFaceUnlock;

  /// Alias de [isDeviceSecure] (champ distinct côté natif pour compatibilité).
  final bool screenLockEnabled;

  /// Statut de chiffrement du stockage : `"encrypted"` ou `"unknown"`.
  final String encryptionStatus;

  const SecurityInfo({
    required this.isDeviceSecure,
    required this.hasFingerprint,
    required this.hasFaceUnlock,
    required this.screenLockEnabled,
    required this.encryptionStatus,
  });

  factory SecurityInfo.fromMap(Map<dynamic, dynamic> map) {
    return SecurityInfo(
      isDeviceSecure: map['isDeviceSecure'] as bool? ?? false,
      hasFingerprint: map['hasFingerprint'] as bool? ?? false,
      hasFaceUnlock: map['hasFaceUnlock'] as bool? ?? false,
      screenLockEnabled: map['screenLockEnabled'] as bool? ?? false,
      encryptionStatus: map['encryptionStatus'] as String? ?? 'unknown',
    );
  }

  Map<String, Object?> toMap() {
    return {
      'isDeviceSecure': isDeviceSecure,
      'hasFingerprint': hasFingerprint,
      'hasFaceUnlock': hasFaceUnlock,
      'screenLockEnabled': screenLockEnabled,
      'encryptionStatus': encryptionStatus,
    };
  }

  @override
  String toString() => 'SecurityInfo(${toMap()})';
}
