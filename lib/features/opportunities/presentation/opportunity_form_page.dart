import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/opportunity_model.dart';
import '../data/opportunity_repository.dart';
import 'opportunities_list_page.dart';

class OpportunityFormPage extends ConsumerStatefulWidget {
  final Opportunity? initial;
  const OpportunityFormPage({super.key, this.initial});

  @override
  ConsumerState<OpportunityFormPage> createState() => _OpportunityFormPageState();
}

class _OpportunityFormPageState extends ConsumerState<OpportunityFormPage> {
  final _title = TextEditingController();
  final _client = TextEditingController();
  final _amount = TextEditingController();
  String _stage = 'prospecto';

  final _stages = const ['prospecto', 'calificado', 'propuesta', 'ganado', 'perdido'];

  @override
  void initState() {
    super.initState();
    final i = widget.initial;
    if (i != null) {
      _title.text = i.title;
      _client.text = i.clientName;
      _amount.text = i.amount.toStringAsFixed(2);
      _stage = i.stage;
    }
  }

  @override
  void dispose() {
    _title.dispose();
    _client.dispose();
    _amount.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final repo = ref.read(oppRepoProvider);
    final amt = double.tryParse(_amount.text.replaceAll(',', '')) ?? 0;

    final opp = Opportunity(
      id: widget.initial?.id ?? '',
      title: _title.text.trim(),
      clientName: _client.text.trim(),
      amount: amt,
      stage: _stage,
      createdAt: widget.initial?.createdAt ?? DateTime.now(),
    );

    await repo.upsert(opp);
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.initial == null ? 'Nueva oportunidad' : 'Editar oportunidad')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _title,
            decoration: const InputDecoration(labelText: 'Título', border: OutlineInputBorder()),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _client,
            decoration: const InputDecoration(labelText: 'Cliente', border: OutlineInputBorder()),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _amount,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Monto', border: OutlineInputBorder(), prefixText: '\$ '),
          ),
          const SizedBox(height: 12),
          InputDecorator(
            decoration: const InputDecoration(labelText: 'Etapa', border: OutlineInputBorder()),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: _stage,
                isExpanded: true,
                items: _stages.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
                onChanged: (v) => setState(() => _stage = v ?? _stage),
              ),
            ),
          ),
          const SizedBox(height: 18),
          FilledButton.icon(onPressed: _save, icon: const Icon(Icons.save_outlined), label: const Text('Guardar')),
        ],
      ),
    );
  }
}
