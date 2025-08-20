import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../vendors/data/vendor_model.dart';
import '../../vendors/data/vendor_repository.dart';

final vendorsRepoProvider = Provider<VendorRepository>((_) => VendorRepository());

class VendorFormPage extends ConsumerStatefulWidget {
  final VendorModel? existing;
  const VendorFormPage({super.key, this.existing});

  @override
  ConsumerState<VendorFormPage> createState() => _VendorFormPageState();
}

class _VendorFormPageState extends ConsumerState<VendorFormPage> {
  final _key = GlobalKey<FormState>();
  late final TextEditingController _name, _phone, _email;

  @override
  void initState() {
    super.initState();
    _name  = TextEditingController(text: widget.existing?.name  ?? '');
    _phone = TextEditingController(text: widget.existing?.phone ?? '');
    _email = TextEditingController(text: widget.existing?.email ?? '');
  }

  @override
  void dispose() {
    _name.dispose(); _phone.dispose(); _email.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_key.currentState!.validate()) return;
    final repo = ref.read(vendorsRepoProvider);
    final v = VendorModel(
      id: widget.existing?.id ?? '',
      name: _name.text.trim(),
      phone: _phone.text.trim().isEmpty ? null : _phone.text.trim(),
      email: _email.text.trim().isEmpty ? null : _email.text.trim(),
    );
    if (widget.existing == null) {
      await repo.create(v);
    } else {
      await repo.update(v);
    }
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final editing = widget.existing != null;
    return Scaffold(
      appBar: AppBar(title: Text(editing ? 'Editar proveedor' : 'Nuevo proveedor')),
      body: Form(
        key: _key,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _name,
              decoration: const InputDecoration(labelText: 'Nombre'),
              validator: (v) => (v == null || v.trim().isEmpty) ? 'Requerido' : null,
            ),
            TextFormField(controller: _phone, decoration: const InputDecoration(labelText: 'Teléfono')),
            TextFormField(controller: _email, decoration: const InputDecoration(labelText: 'Email')),
            const SizedBox(height: 20),
            FilledButton(onPressed: _save, child: Text(editing ? 'Guardar' : 'Crear')),
          ],
        ),
      ),
    );
  }
}
