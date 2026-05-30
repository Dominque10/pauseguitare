import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

// app_settings ne supporte pas le web, on l'importe uniquement sur mobile
import 'package:app_settings/app_settings.dart'
    if (dart.library.html) 'package:pauseguitare/pages/user/notifications_page_stub.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  void _openSettings() {
    if (!kIsWeb) {
      AppSettings.openAppSettings(type: AppSettingsType.notification);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.notifications_off_outlined, size: 64, color: Colors.grey),
          const SizedBox(height: 24),
          const Text(
            'Activez les notifications pour cette application dans les réglages de votre appareil, pour choisir les informations à recevoir.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 32),
          ElevatedButton.icon(
            onPressed: kIsWeb ? null : _openSettings,
            icon: const Icon(Icons.settings),
            label: const Text('Accéder aux réglages'),
          ),
          if (kIsWeb)
            const Padding(
              padding: EdgeInsets.only(top: 12),
              child: Text(
                'Fonctionnalité disponible uniquement sur mobile.',
                style: TextStyle(color: Colors.grey, fontSize: 13),
              ),
            ),
        ],
      ),
    );
  }
}