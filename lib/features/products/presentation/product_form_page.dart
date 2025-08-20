import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../products/data/product_model.dart';
import '../../products/data/product_repository.dart';

final productsRepoProvider = Provider<ProductRepository>((_) => ProductRepository());

class ProductFormPage extends ConsumerStatefulWidget {
  final ProductModel? existing;
  const ProductFormPage({super.key, this.existing});

  @override
  ConsumerState<ProductFormPage> createState() => _ProductFormPageState();
}

class _ProductFormPageState extends ConsumerState<ProductFormPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _name;
  late final TextEditingController _price;
  late final TextEditingController _stock;
  late final TextEditingController _category;

  @override
  void initState() {
    super.initState();
    _name = TextEditingController(text: widget.existing?.name ?? '');
    _price = TextEditingController(text: widget.existing?.price.toString() ?? '0');
    _stock = TextEditingController(text: widget.existing?.stock.toString() ?? '0');
    _category = TextEditingController(text: widget.existing?.category ?? '');
  }

  @override
  void dispose() {
    _name.dispose();
    _price.dispose();
    _stock.dispose();
    _category.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final repo = ref.read(productsRepoProvider);

    final p = ProductModel(
      id: widget.existing?.id ?? '',
      name: _name.text.trim(),
      price: double.tryParse(_price.text.trim()) ?? 0,
      stock: int.tryParse(_stock.text.trim()) ?? 0,
      category: _category.text.trim().isEmpty ? null : _category.text.trim(),
    );

    if (widget.existing == null) {
      await repo.create(p);
    } else {
      await repo.update(p);
    }
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final editing = widget.existing != null;
    return Scaffold(
      appBar: AppBar(title: Text(editing ? 'Editar producto' : 'Nuevo producto')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _name,
              decoration: const InputDecoration(labelText: 'Nombre'),
              validator: (v) => (v == null || v.trim().isEmpty) ? 'Requerido' : null,
            ),
            TextFormField(
              controller: _price,
              decoration: const InputDecoration(labelText: 'Precio'),
              keyboardType: TextInputType.number,
            ),
            TextFormField(
              controller: _stock,
              decoration: const InputDecoration(labelText: 'Stock'),
              keyboardType: TextInputType.number,
            ),
            TextFormField(
              controller: _category,
              decoration: const InputDecoration(labelText: 'Categoría (opcional)'),
            ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: _save,
              child: Text(editing ? 'Guardar' : 'Crear'),
            ),
          ],
        ),
      ),
    );
  }
}
