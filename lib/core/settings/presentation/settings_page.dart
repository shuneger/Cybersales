import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/settings/theme_controller.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(themeModeProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Ajustes')),
      body: ListView(
        children: [
          const ListTile(title: Text('Apariencia'), subtitle: Text('Tema de la aplicación')),
          RadioListTile<ThemeMode>(
            title: const Text('Sistema'),
            value: ThemeMode.system,
            groupValue: mode,
            onChanged: (m) => ref.read(themeModeProvider.notifier).set(m!),
          ),
          RadioListTile<ThemeMode>(
            title: const Text('Claro'),
            value: ThemeMode.light,
            groupValue: mode,
            onChanged: (m) => ref.read(themeModeProvider.notifier).set(m!),
          ),
          RadioListTile<ThemeMode>(
            title: const Text('Oscuro'),
            value: ThemeMode.dark,
            groupValue: mode,
            onChanged: (m) => ref.read(themeModeProvider.notifier).set(m!),
          ),
          const Divider(),
          // Aquí puedes añadir idioma/zona horaria más adelante
        ],
      ),
    );
  }
}
