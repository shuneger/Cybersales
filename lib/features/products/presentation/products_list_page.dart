import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../products/data/product_model.dart';
import '../../products/data/product_repository.dart';
import 'product_form_page.dart';

final productsRepoProvider = Provider<ProductRepository>((_) => ProductRepository());

final productsStreamProvider = StreamProvider<List<ProductModel>>(
      (ref) => ref.read(productsRepoProvider).watchAll(),
);

class ProductsListPage extends ConsumerWidget {
  const ProductsListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(productsStreamProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Productos')),
      body: async.when(
        data: (items) => ListView.separated(
          padding: const EdgeInsets.all(12),
          separatorBuilder: (_, __) => const SizedBox(height: 8),
          itemCount: items.length,
          itemBuilder: (context, i) {
            final p = items[i];
            return Card(
              child: ListTile(
                title: Text(p.name),
                subtitle: Text('\$${p.price.toStringAsFixed(2)} · Stock: ${p.stock}'
                    '${p.category != null ? " · ${p.category}" : ""}'),
                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () => ref.read(productsRepoProvider).delete(p.id),
                ),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => ProductFormPage(existing: p)),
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
          MaterialPageRoute(builder: (_) => const ProductFormPage()),
        ),
        icon: const Icon(Icons.add),
        label: const Text('Nuevo'),
      ),
    );
  }
}
