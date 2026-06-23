/// Informations sur le processeur (CPU) de l'appareil.
class ProcessorInfo {
  /// Architecture normalisée : `"arm64"`, `"armv7"`, `"arm"`, `"x86_64"`,
  /// `"x86"`, ou la valeur brute si non reconnue.
  final String architecture;

  /// Nombre de cœurs logiques disponibles.
  final int coreCount;

  /// Fréquence maximale, en MHz. Peut être `0` si non accessible
  /// (dépend du fabricant / de la version d'Android).
  final int maxFrequency;

  /// Nom du processeur tel que lu dans `/proc/cpuinfo`
  /// (champ `Hardware` ou `model name`), avec un fallback générique
  /// basé sur l'architecture si non disponible.
  final String processorName;

  /// Liste des fonctionnalités CPU détectées (ex: `NEON`, `AES`, `ARMv8`...).
  final List<String> features;

  const ProcessorInfo({
    required this.architecture,
    required this.coreCount,
    required this.maxFrequency,
    required this.processorName,
    required this.features,
  });

  factory ProcessorInfo.fromMap(Map<dynamic, dynamic> map) {
    return ProcessorInfo(
      architecture: map['architecture'] as String? ?? 'unknown',
      coreCount: (map['coreCount'] as num?)?.toInt() ?? 0,
      maxFrequency: (map['maxFrequency'] as num?)?.toInt() ?? 0,
      processorName: map['processorName'] as String? ?? 'Unknown',
      features: (map['features'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          const [],
    );
  }

  Map<String, Object?> toMap() {
    return {
      'architecture': architecture,
      'coreCount': coreCount,
      'maxFrequency': maxFrequency,
      'processorName': processorName,
      'features': features,
    };
  }

  @override
  String toString() => 'ProcessorInfo(${toMap()})';
}
