// lib/core/app_shell.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Páginas existentes
import '../features/clients/presentation/clients_list_page.dart';
import '../features/products/presentation/products_list_page.dart';
import '../features/vendors/presentation/vendors_list_page.dart';

// Páginas nuevas / stubs
import '../features/dashboard/presentation/dashboard_page.dart';
import '../features/opportunities/presentation/opportunities_list_page.dart';
import '../features/agenda/presentation/agenda_page.dart';
import '../features/news/presentation/news_page.dart';

// Ajustes y Auth
import 'package:cybersales/core/settings/presentation/settings_page.dart';
import '../features/auth/data/auth_repository.dart';

class AppShell extends ConsumerStatefulWidget {
  const AppShell({super.key});

  @override
  ConsumerState<AppShell> createState() => _AppShellState();
}

class _AppShellState extends ConsumerState<AppShell> {
  int _currentIndex = 0;

  // Orden de tabs:
  // 0 Dash · 1 Clientes · 2 Oportunidades · 3 Productos · 4 Proveedores · 5 Agenda
  late final List<Widget> _tabs = const [
    DashboardPage(),
    ClientsListPage(),
    OpportunitiesListPage(),
    ProductsListPage(),
    VendorsListPage(),    // ⬅️ agregado
    AgendaPage(),
  ];

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authStateChangesProvider).value;

    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _tabs),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        onTap: (i) => setState(() => _currentIndex = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.insights_outlined), label: 'Dashboard'),
          BottomNavigationBarItem(icon: Icon(Icons.people_alt_outlined), label: 'Clientes'),
          BottomNavigationBarItem(icon: Icon(Icons.work_outline), label: 'Oportunidades'),
          BottomNavigationBarItem(icon: Icon(Icons.inventory_2_outlined), label: 'Productos'),
          BottomNavigationBarItem(icon: Icon(Icons.store_mall_directory_outlined), label: 'Proveedores'), // ⬅️ nuevo
          BottomNavigationBarItem(icon: Icon(Icons.event_note_outlined), label: 'Agenda'),
        ],
      ),
      drawer: Drawer(
        child: SafeArea(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              if (user != null)
                UserAccountsDrawerHeader(
                  accountName: Text(user.displayName ?? 'Usuario'),
                  accountEmail: Text(user.email ?? ''),
                  currentAccountPicture: const CircleAvatar(child: Icon(Icons.person)),
                )
              else
                const DrawerHeader(
                  child: Text('CyberSales', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                ),

              // En lugar de hacer push, cambia a la pestaña 4 (Proveedores)
              ListTile(
                leading: const Icon(Icons.store_mall_directory_outlined),
                title: const Text('Proveedores'),
                onTap: () {
                  Navigator.pop(context);
                  setState(() => _currentIndex = 4); // ⬅️ ir a la tab de Proveedores
                },
              ),
              ListTile(
                leading: const Icon(Icons.article_outlined),
                title: const Text('Noticias'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const NewsPage()),
                  );
                },
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.settings_outlined),
                title: const Text('Ajustes'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const SettingsPage()),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.info_outline),
                title: const Text('Acerca de'),
                onTap: () => showAboutDialog(
                  context: context,
                  applicationName: 'CyberSales',
                  applicationVersion: '1.0.0',
                ),
              ),
              if (user != null) const Divider(),
              if (user != null)
                ListTile(
                  leading: const Icon(Icons.logout),
                  title: const Text('Cerrar sesión'),
                  onTap: () async {
                    Navigator.pop(context);
                    await ref.read(authRepoProvider).signOut();
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }
}
