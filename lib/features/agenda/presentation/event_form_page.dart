import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/event_model.dart';
import '../data/agenda_repository.dart';
import 'agenda_page.dart';

class EventFormPage extends ConsumerStatefulWidget {
  final AgendaEvent? initial;
  const EventFormPage({super.key, this.initial});

  @override
  ConsumerState<EventFormPage> createState() => _EventFormPageState();
}

class _EventFormPageState extends ConsumerState<EventFormPage> {
  final _title = TextEditingController();
  final _location = TextEditingController();
  final _notes = TextEditingController();
  DateTime _dateTime = DateTime.now();

  @override
  void initState() {
    super.initState();
    final i = widget.initial;
    if (i != null) {
      _title.text = i.title;
      _location.text = i.location;
      _notes.text = i.notes;
      _dateTime = i.dateTime;
    }
  }

  @override
  void dispose() {
    _title.dispose();
    _location.dispose();
    _notes.dispose();
    super.dispose();
  }

  Future<void> _pickDateTime() async {
    final d = await showDatePicker(
      context: context,
      initialDate: _dateTime,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (d == null) return;
    final t = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_dateTime),
    );
    if (t == null) return;
    setState(() {
      _dateTime = DateTime(d.year, d.month, d.day, t.hour, t.minute);
    });
  }

  Future<void> _save() async {
    final repo = ref.read(agendaRepoProvider);
    final ev = AgendaEvent(
      id: widget.initial?.id ?? '',
      title: _title.text.trim(),
      dateTime: _dateTime,
      location: _location.text.trim(),
      notes: _notes.text.trim(),
    );
    await repo.upsert(ev);
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final time = TimeOfDay.fromDateTime(_dateTime).format(context);
    return Scaffold(
      appBar: AppBar(title: Text(widget.initial == null ? 'Nuevo evento' : 'Editar evento')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _title,
            decoration: const InputDecoration(labelText: 'Título', border: OutlineInputBorder()),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: InputDecorator(
                  decoration: const InputDecoration(labelText: 'Fecha y hora', border: OutlineInputBorder()),
                  child: Text('${_dateTime.toLocal()} · $time', maxLines: 1, overflow: TextOverflow.ellipsis),
                ),
              ),
              const SizedBox(width: 8),
              IconButton(onPressed: _pickDateTime, icon: const Icon(Icons.schedule_outlined))
            ],
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _location,
            decoration: const InputDecoration(labelText: 'Ubicación', border: OutlineInputBorder()),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _notes,
            maxLines: 3,
            decoration: const InputDecoration(labelText: 'Notas', border: OutlineInputBorder()),
          ),
          const SizedBox(height: 18),
          FilledButton.icon(onPressed: _save, icon: const Icon(Icons.save_outlined), label: const Text('Guardar')),
        ],
      ),
    );
  }
}
