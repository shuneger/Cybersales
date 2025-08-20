import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../data/news_model.dart';
import '../data/news_repository.dart';
import '../../news/data/news_providers.dart'; // o la ruta relativa correcta

class NewsFormPage extends ConsumerStatefulWidget {
  final NewsItem? existing;
  const NewsFormPage({super.key, this.existing});

  @override
  ConsumerState<NewsFormPage> createState() => _NewsFormPageState();
}

class _NewsFormPageState extends ConsumerState<NewsFormPage> {
  final _formKey = GlobalKey<FormState>();
  late final _title = TextEditingController(text: widget.existing?.title ?? '');
  late final _url = TextEditingController(text: widget.existing?.url ?? '');
  late final _desc = TextEditingController(text: widget.existing?.description ?? '');

  @override
  void dispose() {
    _title.dispose();
    _url.dispose();
    _desc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.existing != null;

    return Scaffold(
      appBar: AppBar(title: Text(isEdit ? 'Editar noticia' : 'Nueva noticia')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _title,
              decoration: const InputDecoration(labelText: 'Título'),
              validator: (v) => (v == null || v.trim().isEmpty) ? 'Requerido' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _url,
              decoration: const InputDecoration(labelText: 'URL (opcional)'),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _desc,
              decoration: const InputDecoration(labelText: 'Descripción (opcional)'),
              maxLines: 3,
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              icon: const Icon(Icons.save),
              label: Text(isEdit ? 'Guardar cambios' : 'Crear'),
              onPressed: () async {
                if (!_formKey.currentState!.validate()) return;

                final repo = ref.read(newsRepoProvider);
                if (isEdit) {
                  final n = widget.existing!.copyWith(
                    title: _title.text.trim(),
                    url: _url.text.trim().isEmpty ? null : _url.text.trim(),
                    description: _desc.text.trim().isEmpty ? null : _desc.text.trim(),
                  );
                  await repo.update(n);
                } else {
                  await repo.create(
                    NewsItem(
                      id: '',
                      title: _title.text.trim(),
                      url: _url.text.trim().isEmpty ? null : _url.text.trim(),
                      description: _desc.text.trim().isEmpty ? null : _desc.text.trim(),
                      createdAt: Timestamp.now(), // se sobreescribe con serverTimestamp en repo
                    ),
                  );
                }

                if (context.mounted) Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
