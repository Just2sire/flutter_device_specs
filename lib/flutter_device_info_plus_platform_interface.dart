import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'flutter_device_info_plus_method_channel.dart';
import 'src/models/device_info.dart';
import 'src/models/battery_info.dart';
import 'src/models/sensor_network_info.dart';
import 'src/models/memory_info.dart';

/// Interface de plateforme pour `flutter_device_info_plus`.
///
/// Toute implémentation par plateforme (Android, iOS, ou une implémentation
/// de test) doit étendre cette classe au lieu d'implémenter
/// [FlutterDeviceInfoPlusPlatform] directement, afin que l'ajout futur d'une
/// nouvelle méthode dans cette interface ne casse pas la compatibilité des
/// implémentations existantes (mécanisme standard du package
/// `plugin_platform_interface`, voir `verify()` ci-dessous).
abstract class FlutterDeviceInfoPlusPlatform extends PlatformInterface {
  /// Constructs a FlutterDeviceInfoPlusPlatform.
  FlutterDeviceInfoPlusPlatform() : super(token: _token);

  static final Object _token = Object();

  static FlutterDeviceInfoPlusPlatform _instance =
  MethodChannelFlutterDeviceInfoPlus();

  /// L'implémentation par défaut, utilisée par l'API publique.
  ///
  /// Par défaut, c'est [MethodChannelFlutterDeviceInfoPlus] (basée sur un
  /// `MethodChannel`). Peut être remplacée — par exemple par une
  /// implémentation de test (mock) dans les tests unitaires.
  static FlutterDeviceInfoPlusPlatform get instance => _instance;

  /// Remplace l'implémentation par défaut.
  ///
  /// Les implémentations de plateforme doivent passer un token via
  /// `super(token: object)` pour vérifier qu'elles étendent bien cette
  /// classe et ne se contentent pas de l'implémenter (`implements`).
  static set instance(FlutterDeviceInfoPlusPlatform instance) {
    PlatformInterface.verify(instance, _token);
    _instance = instance;
  }

  /// Méthode d'origine du template `flutter create --template=plugin`.
  /// Conservée pour compatibilité ; n'a aucun lien avec les informations
  /// device/RAM/batterie ajoutées par ce plugin.
  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }

  /// Récupère l'ensemble des informations sur l'appareil : identité, CPU,
  /// mémoire (RAM + stockage), écran et sécurité.
  Future<DeviceInfo> getDeviceInfo() {
    throw UnimplementedError('getDeviceInfo() has not been implemented.');
  }

  /// Récupère uniquement les informations mémoire (RAM + stockage),
  /// sans repasser par tout `getDeviceInfo()`.
  Future<MemoryInfo> getMemoryInfo() {
    throw UnimplementedError('getMemoryInfo() has not been implemented.');
  }

  /// Récupère les informations batterie. Peut renvoyer `null` si le
  /// service batterie n'est pas disponible sur l'appareil.
  Future<BatteryInfo?> getBatteryInfo() {
    throw UnimplementedError('getBatteryInfo() has not been implemented.');
  }

  /// Récupère la liste des capteurs matériels et biométriques disponibles.
  Future<SensorInfo> getSensorInfo() {
    throw UnimplementedError('getSensorInfo() has not been implemented.');
  }

  /// Récupère un instantané de l'état réseau au moment de l'appel.
  Future<NetworkInfo> getNetworkInfo() {
    throw UnimplementedError('getNetworkInfo() has not been implemented.');
  }
}
