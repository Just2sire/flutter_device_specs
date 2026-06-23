/// Informations mémoire de l'appareil : RAM physique et stockage interne.
///
/// ### À propos de la RAM "commerciale"
/// Sur Android, la RAM réellement adressable par le système
/// (`ActivityManager.MemoryInfo.totalMem`) est presque toujours **inférieure**
/// à la RAM annoncée par le fabricant sur la fiche produit : une partie de la
/// RAM physique est réservée au firmware, à la puce radio, au framebuffer, etc.
/// Par exemple, un téléphone vendu "8 Go de RAM" peut remonter ~7.1 Go via
/// `totalMem`.
///
/// Depuis Android 14 (API 34), le système expose une valeur "arrondie" à la
/// taille commerciale la plus proche (`advertisedMem`). Ce plugin utilise
/// cette valeur quand elle est disponible, et bascule sur la valeur réelle
/// (`totalMem`) sur les versions plus anciennes d'Android.
///
/// - [totalPhysicalMemory] : valeur à afficher à l'utilisateur (ex: "8 Go").
///   Arrondie sur Android 14+, réelle (non arrondie) avant.
/// - [realPhysicalMemory] : valeur système réelle, toujours non arrondie.
///   Utile pour du debug ou pour comparer les deux valeurs.
/// - [isAdvertisedMemory] : `true` si [totalPhysicalMemory] provient de
///   l'arrondi commercial (Android 14+), `false` si c'est la valeur réelle
///   (fallback Android < 14).
class MemoryInfo {
  /// RAM totale "à afficher" (en octets).
  ///
  /// Sur Android 14+ : valeur commerciale arrondie (ex: pile 8 Go, 12 Go...).
  /// Sur Android < 14 : valeur réelle système (`totalMem`), potentiellement
  /// inférieure au chiffre marketing du fabricant.
  final int totalPhysicalMemory;

  /// RAM physique actuellement disponible (libre), en octets.
  /// Toujours la valeur système réelle, quelle que soit la version d'Android.
  final int availablePhysicalMemory;

  /// RAM physique réelle remontée par le système, en octets, **avant**
  /// l'arrondi commercial. Identique à [totalPhysicalMemory] sur Android < 14.
  final int realPhysicalMemory;

  /// `true` si [totalPhysicalMemory] provient de l'arrondi commercial
  /// (`advertisedMem`, disponible depuis Android 14 / API 34).
  /// `false` si c'est la valeur réelle système (fallback Android < 14).
  final bool isAdvertisedMemory;

  /// Espace de stockage interne total, en octets.
  final int totalStorageSpace;

  /// Espace de stockage interne disponible, en octets.
  final int availableStorageSpace;

  /// Espace de stockage interne utilisé, en octets.
  final int usedStorageSpace;

  /// Pourcentage de RAM utilisée (0-100), calculé sur la base de la RAM
  /// réelle système (et non sur la valeur commerciale arrondie).
  final double memoryUsagePercentage;

  const MemoryInfo({
    required this.totalPhysicalMemory,
    required this.availablePhysicalMemory,
    required this.realPhysicalMemory,
    required this.isAdvertisedMemory,
    required this.totalStorageSpace,
    required this.availableStorageSpace,
    required this.usedStorageSpace,
    required this.memoryUsagePercentage,
  });

  factory MemoryInfo.fromMap(Map<dynamic, dynamic> map) {
    return MemoryInfo(
      totalPhysicalMemory: _asInt(map['totalPhysicalMemory']),
      availablePhysicalMemory: _asInt(map['availablePhysicalMemory']),
      // Fallback sur totalPhysicalMemory si le champ n'existe pas encore
      // côté natif (rétro-compatibilité avec une ancienne version du plugin).
      realPhysicalMemory: _asInt(
        map['realPhysicalMemory'] ?? map['totalPhysicalMemory'],
      ),
      isAdvertisedMemory: map['isAdvertisedMemory'] as bool? ?? false,
      totalStorageSpace: _asInt(map['totalStorageSpace']),
      availableStorageSpace: _asInt(map['availableStorageSpace']),
      usedStorageSpace: _asInt(map['usedStorageSpace']),
      memoryUsagePercentage:
          (map['memoryUsagePercentage'] as num?)?.toDouble() ?? 0.0,
    );
  }

  static int _asInt(Object? value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    return 0;
  }

  /// RAM totale en gigaoctets (Go), arrondie à 1 décimale.
  /// Pratique pour l'affichage : `memoryInfo.totalPhysicalMemoryGB` → `8.0`.
  double get totalPhysicalMemoryGB =>
      double.parse((totalPhysicalMemory / (1024 * 1024 * 1024)).toStringAsFixed(1));

  /// Stockage total en gigaoctets (Go), arrondi à 1 décimale.
  double get totalStorageSpaceGB =>
      double.parse((totalStorageSpace / (1024 * 1024 * 1024)).toStringAsFixed(1));

  /// Stockage disponible en gigaoctets (Go), arrondi à 1 décimale.
  double get availableStorageSpaceGB =>
      double.parse((availableStorageSpace / (1024 * 1024 * 1024)).toStringAsFixed(1));

  Map<String, Object?> toMap() {
    return {
      'totalPhysicalMemory': totalPhysicalMemory,
      'availablePhysicalMemory': availablePhysicalMemory,
      'realPhysicalMemory': realPhysicalMemory,
      'isAdvertisedMemory': isAdvertisedMemory,
      'totalStorageSpace': totalStorageSpace,
      'availableStorageSpace': availableStorageSpace,
      'usedStorageSpace': usedStorageSpace,
      'memoryUsagePercentage': memoryUsagePercentage,
    };
  }

  @override
  String toString() => 'MemoryInfo(${toMap()})';
}
