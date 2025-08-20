import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Repos existentes
import '../../clients/data/client_repository.dart';
import '../../products/data/product_repository.dart';
import '../../vendors/data/vendor_repository.dart';

// Repos NUEVOS
import '../../opportunities/data/opportunity_repository.dart';
import '../../agenda/data/agenda_repository.dart';
import '../../news/data/news_repository.dart';

// Páginas que abrimos al tocar las tarjetas
import '../../clients/presentation/clients_list_page.dart';
import '../../products/presentation/products_list_page.dart';
import '../../vendors/presentation/vendors_list_page.dart';
import '../../opportunities/presentation/opportunities_list_page.dart';
import '../../agenda/presentation/agenda_page.dart';
import '../../news/presentation/news_page.dart';

// Providers de repos
final _clientsRepo = Provider<ClientRepository>((_) => ClientRepository());
final _productsRepo = Provider<ProductRepository>((_) => ProductRepository());
final _vendorsRepo  = Provider<VendorRepository>((_) => VendorRepository());
final _oppsRepo     = Provider<OpportunityRepository>((_) => OpportunityRepository());
final _agendaRepo   = Provider<AgendaRepository>((_) => AgendaRepository());
final _newsRepo     = Provider<NewsRepository>((_) => NewsRepository());

// Streams de conteo (se actualizan con Firestore en vivo)
final clientsCountProvider  =
StreamProvider<int>((ref) => ref.read(_clientsRepo).watchAll().map((l) => l.length));
final productsCountProvider =
StreamProvider<int>((ref) => ref.read(_productsRepo).watchAll().map((l) => l.length));
final vendorsCountProvider  =
StreamProvider<int>((ref) => ref.read(_vendorsRepo).watchAll().map((l) => l.length));

final opportunitiesCountProvider =
StreamProvider<int>((ref) => ref.read(_oppsRepo).watchAll().map((l) => l.length));

// ⚠️ Agenda usa watchUpcoming(), no watchAll()
final agendaCountProvider =
StreamProvider<int>((ref) => ref.read(_agendaRepo).watchUpcoming().map((l) => l.length));

// Noticias
final newsCountProvider =
StreamProvider<int>((ref) => ref.read(_newsRepo).watchAll().map((l) => l.length));

class DashboardPage extends ConsumerWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: [
            _StatCard(
              title: 'Clientes',
              value: ref.watch(clientsCountProvider).maybeWhen(
                data: (n) => '$n',
                orElse: () => '—',
              ),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ClientsListPage()),
              ),
            ),
            _StatCard(
              title: 'Productos',
              value: ref.watch(productsCountProvider).maybeWhen(
                data: (n) => '$n',
                orElse: () => '—',
              ),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ProductsListPage()),
              ),
            ),
            _StatCard(
              title: 'Proveedores',
              value: ref.watch(vendorsCountProvider).maybeWhen(
                data: (n) => '$n',
                orElse: () => '—',
              ),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const VendorsListPage()),
              ),
            ),
            _StatCard(
              title: 'Oportunidades',
              value: ref.watch(opportunitiesCountProvider).maybeWhen(
                data: (n) => '$n',
                orElse: () => '—',
              ),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const OpportunitiesListPage()),
              ),
            ),
            _StatCard(
              title: 'Agenda',
              value: ref.watch(agendaCountProvider).maybeWhen(
                data: (n) => '$n',
                orElse: () => '—',
              ),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AgendaPage()),
              ),
            ),
            _StatCard(
              title: 'Noticias',
              value: ref.watch(newsCountProvider).maybeWhen(
                data: (n) => '$n',
                orElse: () => '—',
              ),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const NewsPage()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final VoidCallback? onTap;
  const _StatCard({required this.title, required this.value, this.onTap, super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.hardEdge,
      child: InkWell(
        onTap: onTap,
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(value, style: Theme.of(context).textTheme.displaySmall),
              const SizedBox(height: 8),
              Text(title, style: Theme.of(context).textTheme.titleMedium),
            ],
          ),
        ),
      ),
    );
  }
}
