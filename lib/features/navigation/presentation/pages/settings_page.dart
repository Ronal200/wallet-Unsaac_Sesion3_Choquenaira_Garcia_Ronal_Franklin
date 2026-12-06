import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:wallet_unsaac/core/router/app_routes.dart';

/// Lista de secciones de ajustes; cada una abre `/settings/:section`.
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: const Key('settings_page'),
      appBar: AppBar(title: const Text('Ajustes')),
      body: ListView(
        children: [
          for (final section in AppRoutes.settingsSections)
            ListTile(
              key: Key('settings_section_$section'),
              title: Text(section),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => context.goNamed(
                AppRoutes.settingsSectionName,
                pathParameters: {'section': section},
              ),
            ),
        ],
      ),
    );
  }
}

/// Detalle de una sección; recibe `:section` por parámetro de ruta.
class SettingsSectionPage extends StatelessWidget {
  const SettingsSectionPage({super.key, required this.section});

  final String section;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: const Key('settings_section_page'),
      appBar: AppBar(
        title: Text('Ajustes · $section'),
        leading: BackButton(
          onPressed: () => context.goNamed(AppRoutes.settingsName),
        ),
      ),
      body: Center(child: Text('Sección: $section')),
    );
  }
}
