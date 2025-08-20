import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'firebase_options.dart';
import 'core/app_theme.dart';
import 'core/settings/theme_controller.dart';
import 'features/auth/presentation/auth_gate.dart';
import 'core/app_shell.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const ProviderScope(child: CyberSalesApp()));
}

class CyberSalesApp extends ConsumerWidget {
  const CyberSalesApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(themeModeProvider);
    return MaterialApp(
      title: 'CyberSales',
      debugShowCheckedModeBanner: false,
      theme: appTheme,            // claro
      darkTheme: appDarkTheme,    // crea un tema oscuro básico en app_theme.dart
      themeMode: mode,
      home: const AuthGate(child: AppShell()),
    );
  }
}
