// Stub pour le web : app_settings n'est pas disponible sur web
class AppSettings {
  static Future<void> openAppSettings({AppSettingsType? type}) async {}
}

enum AppSettingsType { notification }