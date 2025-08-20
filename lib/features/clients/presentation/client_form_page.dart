import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../clients/data/client_model.dart';
import '../../clients/data/client_repository.dart';
import 'clients_list_page.dart';

class ClientFormPage extends ConsumerStatefulWidget {
  final ClientModel? existing;
  const ClientFormPage({super.key, this.existing});

  @override
  ConsumerState<ClientFormPage> createState() => _ClientFormPageState();
}

class _ClientFormPageState extends ConsumerState<ClientFormPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController name = TextEditingController(text: widget.existing?.name ?? '');
  late final TextEditingController company = TextEditingController(text: widget.existing?.company ?? '');
  late final TextEditingController email = TextEditingController(text: widget.existing?.email ?? '');
  late final TextEditingController phone = TextEditingController(text: widget.existing?.phone ?? '');
  late final TextEditingController notes = TextEditingController(text: widget.existing?.notes ?? '');

  @override
  void dispose() { name.dispose(); company.dispose(); email.dispose(); phone.dispose(); notes.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final repo = ref.read(repoProvider);
    final isEdit = widget.existing != null;

    return Scaffold(
      appBar: AppBar(title: Text(isEdit ? 'Editar cliente' : 'Nuevo cliente')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: name,
                decoration: const InputDecoration(labelText: 'Nombre'),
                validator: (v) => (v == null || v.isEmpty) ? 'Requerido' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(controller: company, decoration: const InputDecoration(labelText: 'Empresa')),
              const SizedBox(height: 12),
              TextFormField(controller: email, decoration: const InputDecoration(labelText: 'Email')),
              const SizedBox(height: 12),
              TextFormField(controller: phone, decoration: const InputDecoration(labelText: 'Teléfono')),
              const SizedBox(height: 12),
              TextFormField(controller: notes, decoration: const InputDecoration(labelText: 'Notas'), minLines: 2, maxLines: 5),
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: () async {
                  if (!_formKey.currentState!.validate()) return;
                  if (!isEdit) {
                    await repo.create(
                      ClientModel(
                        id: '',
                        name: name.text,
                        company: company.text,
                        email: email.text,
                        phone: phone.text,
                        notes: notes.text,
                        createdAt: DateTime.now(),
                        updatedAt: DateTime.now(),
                      ),
                    );
                  } else {
                    await repo.update(widget.existing!.copyWith(
                      name: name.text,
                      company: company.text,
                      email: email.text,
                      phone: phone.text,
                      notes: notes.text,
                    ));
                  }
                  if (context.mounted) Navigator.pop(context);
                },
                icon: const Icon(Icons.save_outlined),
                label: Text(isEdit ? 'Actualizar' : 'Guardar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
