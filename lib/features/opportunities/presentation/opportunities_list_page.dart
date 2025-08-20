import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/opportunity_model.dart';
import '../data/opportunity_repository.dart';
import 'opportunity_form_page.dart';

final oppRepoProvider = Provider<OpportunityRepository>((ref) => OpportunityRepository());
final oppsStreamProvider = StreamProvider<List<Opportunity>>(
      (ref) => ref.read(oppRepoProvider).watchAll(),
);

class OpportunitiesListPage extends ConsumerWidget {
  const OpportunitiesListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final opps = ref.watch(oppsStreamProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Oportunidades')),
      body: opps.when(
        data: (list) => list.isEmpty
            ? const Center(child: Text('Sin oportunidades aún'))
            : ListView.separated(
          padding: const EdgeInsets.all(12),
          itemCount: list.length,
          separatorBuilder: (_, __) => const SizedBox(height: 8),
          itemBuilder: (_, i) {
            final o = list[i];
            return Card(
              child: ListTile(
                title: Text(o.title),
                subtitle: Text('${o.clientName} · \$${o.amount.toStringAsFixed(2)} · ${o.stage}'),
                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () async {
                    await ref.read(oppRepoProvider).delete(o.id);
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Oportunidad eliminada')),
                      );
                    }
                  },
                ),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => OpportunityFormPage(initial: o)),
                ),
              ),
            );
          },
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const OpportunityFormPage()),
        ),
        icon: const Icon(Icons.add),
        label: const Text('Nueva'),
      ),
    );
  }
}
