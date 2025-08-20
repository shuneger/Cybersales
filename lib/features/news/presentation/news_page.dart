import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/news_model.dart';
import '../data/news_repository.dart';
import 'news_form_page.dart';
import '../../news/data/news_providers.dart'; // o la ruta relativa correcta
final newsRepoProvider = Provider<NewsRepository>((_) => NewsRepository());
final newsStreamProvider =
StreamProvider<List<NewsItem>>((ref) => ref.read(newsRepoProvider).watchAll());

class NewsPage extends ConsumerWidget {
  const NewsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(newsStreamProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Noticias')),
      body: async.when(
        data: (items) {
          if (items.isEmpty) {
            return Center(
              child: TextButton.icon(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const NewsFormPage()),
                ),
                icon: const Icon(Icons.add),
                label: const Text('Crear primera noticia'),
              ),
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.all(12),
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemCount: items.length,
            itemBuilder: (_, i) {
              final n = items[i];
              return Card(
                child: ListTile(
                  title: Text(n.title),
                  subtitle: Text(
                    [
                      if (n.url != null && n.url!.isNotEmpty) n.url!,
                      if (n.description != null && n.description!.isNotEmpty) n.description!,
                    ].join(' · '),
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () async {
                      final ok = await showDialog<bool>(
                        context: context,
                        builder: (_) => AlertDialog(
                          title: const Text('Eliminar noticia'),
                          content: Text('¿Eliminar "${n.title}"?'),
                          actions: [
                            TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancelar')),
                            FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('Eliminar')),
                          ],
                        ),
                      );
                      if (ok == true) {
                        await ref.read(newsRepoProvider).delete(n.id);
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Noticia eliminada')),
                          );
                        }
                      }
                    },
                  ),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => NewsFormPage(existing: n)),
                  ),
                ),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const NewsFormPage()),
        ),
        icon: const Icon(Icons.add),
        label: const Text('Nueva'),
      ),
    );
  }
}
