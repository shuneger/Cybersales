import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../vendors/data/vendor_model.dart';
import '../../vendors/data/vendor_repository.dart';
import 'vendor_form_page.dart';

final vendorsRepoProvider = Provider<VendorRepository>((_) => VendorRepository());

final vendorsStreamProvider = StreamProvider<List<VendorModel>>(
      (ref) => ref.read(vendorsRepoProvider).watchAll(),
);

class VendorsListPage extends ConsumerWidget {
  const VendorsListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(vendorsStreamProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Proveedores')),
      body: async.when(
        data: (items) => ListView.separated(
          padding: const EdgeInsets.all(12),
          separatorBuilder: (_, __) => const SizedBox(height: 8),
          itemCount: items.length,
          itemBuilder: (_, i) {
            final v = items[i];
            return Card(
              child: ListTile(
                title: Text(v.name),
                subtitle: Text(
                  [v.phone, v.email].where((e) => e != null && e!.isNotEmpty).join(' · '),
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () => ref.read(vendorsRepoProvider).delete(v.id),
                ),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => VendorFormPage(existing: v)),
                ),
              ),
            );
          },
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () =>
            Navigator.push(context, MaterialPageRoute(builder: (_) => const VendorFormPage())),
        icon: const Icon(Icons.add),
        label: const Text('Nuevo'),
      ),
    );
  }
}
