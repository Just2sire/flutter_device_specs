/// Types de capteurs reconnus par le plugin.
///
/// Implémenté sous forme d'**enhanced enum** comportant :
/// - [value] : La clé brute de chaîne renvoyée par la couche native.
/// - [label] : Le nom lisible en français du capteur.
/// - [description] : L'explication détaillée de la fonction et de l'utilité du capteur.
enum SensorType {
  /// Accéléromètre (mouvement linéaire incluant la gravité).
  accelerometer(
    value: 'accelerometer',
    label: 'Accéléromètre',
    description:
        "Mesure l'accélération linéaire de l'appareil selon les 3 axes physiques, en incluant la gravité terrestre.",
  ),

  /// Gyroscope (vitesse angulaire et rotation).
  gyroscope(
    value: 'gyroscope',
    label: 'Gyroscope',
    description:
        "Mesure la vitesse angulaire et la rotation de l'appareil autour des 3 axes de l'espace (en rad/s).",
  ),

  /// Magnétomètre (champ magnétique / boussole).
  magnetometer(
    value: 'magnetometer',
    label: 'Magnétomètre (Boussole)',
    description:
        "Mesure l'intensité et l'orientation du champ magnétique ambiant pour le guidage et la boussole numérique.",
  ),

  /// Capteur de proximité.
  proximity(
    value: 'proximity',
    label: 'Capteur de proximité',
    description:
        "Détecte la présence ou la distance d'un objet (ex: le visage) à proximité immédiate de l'écran lors d'un appel.",
  ),

  /// Capteur de luminosité ambiante.
  light(
    value: 'light',
    label: 'Capteur de luminosité',
    description:
        "Mesure le niveau d'éclairement ambiant en lux pour réguler automatiquement la luminosité de l'écran.",
  ),

  /// Baromètre (pression atmosphérique).
  barometer(
    value: 'barometer',
    label: 'Baromètre',
    description:
        "Mesure la pression atmosphérique ambiante en hPa afin d'évaluer l'altitude et les variations météo.",
  ),

  /// Capteur de température ambiante.
  temperature(
    value: 'temperature',
    label: 'Thermomètre ambiant',
    description:
        "Mesure la température de l'air ambiant environnant l'appareil (distincte de la température de la batterie).",
  ),

  /// Capteur d'humidité relative.
  humidity(
    value: 'humidity',
    label: "Capteur d'humidité",
    description:
        "Mesure le taux d'humidité relative de l'air ambiant environnant l'appareil (en pourcentage).",
  ),

  /// Compteur de pas (podomètre matériel).
  stepCounter(
    value: 'stepCounter',
    label: 'Compteur de pas',
    description:
        "Comptabilise le nombre total de pas effectués par l'utilisateur depuis le dernier démarrage du système.",
  ),

  /// Cardiofréquencemètre.
  heartRate(
    value: 'heartRate',
    label: 'Cardiofréquencemètre',
    description:
        "Mesure la fréquence et les pulsations cardiaques en temps réel de l'utilisateur (en battements par minute).",
  ),

  /// Capteur de gravité.
  gravity(
    value: 'gravity',
    label: 'Capteur de gravité',
    description:
        "Isole la direction et l'amplitude de la force de gravité terrestre exercée sur l'appareil.",
  ),

  /// Accélération linéaire (sans composante de gravité).
  linearAcceleration(
    value: 'linearAcceleration',
    label: 'Accélération linéaire',
    description:
        "Mesure l'accélération subie par l'appareil sur les 3 axes en éliminant la composante de gravité terrestre.",
  ),

  /// Vecteur de rotation (fusion de capteurs).
  rotationVector(
    value: 'rotationVector',
    label: 'Vecteur de rotation',
    description:
        "Combine plusieurs capteurs (accéléromètre, gyroscope, magnétomètre) pour calculer l'orientation 3D précise.",
  ),

  /// Capteur biométrique d'empreinte digitale.
  fingerprint(
    value: 'fingerprint',
    label: "Lecteur d'empreintes",
    description:
        "Capteur biométrique matériel analysant les empreintes digitales pour l'authentification sécurisée.",
  ),

  /// Module biométrique de reconnaissance faciale.
  faceRecognition(
    value: 'faceRecognition',
    label: 'Reconnaissance faciale',
    description:
        "Capteur biométrique optique analysant la structure faciale pour le déverrouillage sécurisé.",
  );

  /// Clé textuelle native correspondant à ce capteur.
  final String value;

  /// Nom lisible en français du capteur.
  final String label;

  /// Description détaillée du rôle et du fonctionnement du capteur.
  final String description;

  const SensorType({
    required this.value,
    required this.label,
    required this.description,
  });

  /// Table de correspondance chaîne native (`value` ou `name`) → [SensorType].
  static final Map<String, SensorType> _fromString = {
    for (final v in SensorType.values) ...{
      v.value: v,
      v.name: v,
    },
  };

  /// Convertit une chaîne native en [SensorType], ou renvoie `null` si inconnue.
  static SensorType? tryParse(String? value) {
    if (value == null) return null;
    return _fromString[value];
  }

  /// Alias de [tryParse] pour une API idiomatique.
  static SensorType? fromValue(String? value) => tryParse(value);

  @override
  String toString() => 'SensorType($value, label: "$label")';
}

/// Informations sur les capteurs disponibles sur l'appareil.
///
/// Renvoyé par `FlutterDeviceInfoPlus.getSensorInfo()`.
class SensorInfo {
  /// Liste typée des capteurs détectés sur l'appareil.
  final List<SensorType> availableSensors;

  const SensorInfo({required this.availableSensors});

  factory SensorInfo.fromMap(Map<dynamic, dynamic> map) {
    return SensorInfo(
      availableSensors: (map['availableSensors'] as List<dynamic>?)
              ?.map((e) => SensorType.tryParse(e.toString()))
              .whereType<SensorType>()
              .toList() ??
          const [],
    );
  }

  /// Raccourci pratique : `sensorInfo.has(SensorType.accelerometer)`.
  bool has(SensorType sensor) => availableSensors.contains(sensor);

  Map<String, Object?> toMap() => {
        'availableSensors':
            availableSensors.map((s) => s.value).toList(),
      };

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
