import 'flutter_device_info_plus_platform_interface.dart';
import 'src/models/battery_info.dart';
import 'src/models/device_info.dart';
import 'src/models/memory_info.dart';
import 'src/models/sensor_network_info.dart';

export 'src/models/device_info.dart';
export 'src/models/battery_info.dart';
export 'src/models/sensor_network_info.dart';
export 'src/models/memory_info.dart';
export 'src/models/processor_info.dart';
export 'src/models/display_info.dart';

/// Point d'entrée public du plugin `flutter_device_info_plus`.
///
/// Cette classe ne fait que déléguer à
/// [FlutterDeviceInfoPlusPlatform.instance] (pattern *federated plugin*) :
/// elle ne contient aucune logique propre, ce qui permet de remplacer
/// l'implémentation sous-jacente (par ex. pour les tests) sans toucher au
/// code appelant.
///
/// ### Exemple d'utilisation
/// ```dart
/// final plugin = FlutterDeviceInfoPlus();
///
/// final deviceInfo = await plugin.getDeviceInfo();
/// print('RAM totale (commerciale) : ${deviceInfo.memoryInfo.totalPhysicalMemoryGB} Go');
///
/// final batteryInfo = await plugin.getBatteryInfo();
/// print('Batterie : ${batteryInfo?.batteryLevel}%');
/// ```
class FlutterDeviceInfoPlus {
  /// Méthode d'origine du template du plugin. Conservée pour compatibilité.
  Future<String?> getPlatformVersion() {
    return FlutterDeviceInfoPlusPlatform.instance.getPlatformVersion();
  }

  /// Récupère l'ensemble des informations sur l'appareil : identité
  /// (modèle, marque, OS...), CPU, mémoire (RAM + stockage), écran et
  /// sécurité.
  Future<DeviceInfo> getDeviceInfo() {
    return FlutterDeviceInfoPlusPlatform.instance.getDeviceInfo();
  }

  /// Récupère uniquement les informations mémoire (RAM + stockage), sans
  /// repasser par tout `getDeviceInfo()`.
  ///
  /// Pratique pour un rafraîchissement périodique (ex: un écran de
  /// monitoring qui affiche la RAM disponible en direct).
  Future<MemoryInfo> getMemoryInfo() {
    return FlutterDeviceInfoPlusPlatform.instance.getMemoryInfo();
  }

  /// Récupère les informations batterie : niveau, état de charge, santé,
  /// capacité, tension et température.
  ///
  /// Renvoie `null` si le service batterie n'est pas disponible sur
  /// l'appareil (cas rare).
  Future<BatteryInfo?> getBatteryInfo() {
    return FlutterDeviceInfoPlusPlatform.instance.getBatteryInfo();
  }

  /// Récupère la liste des capteurs matériels et biométriques disponibles
  /// sur l'appareil (accéléromètre, gyroscope, empreinte digitale...).
  Future<SensorInfo> getSensorInfo() {
    return FlutterDeviceInfoPlusPlatform.instance.getSensorInfo();
  }

  /// Récupère un instantané de l'état réseau au moment de l'appel : type
  /// de connexion, vitesse estimée, adresses IP/MAC.
  ///
  /// ⚠️ N'écoute pas les changements de réseau en continu — c'est un
  /// "snapshot" à l'instant `T`. Pour observer les changements, ré-appelle
  /// cette méthode périodiquement ou écoute toi-même la connectivité côté
  /// Dart (ex: package `connectivity_plus`).
  Future<NetworkInfo> getNetworkInfo() {
    return FlutterDeviceInfoPlusPlatform.instance.getNetworkInfo();
  }
}
