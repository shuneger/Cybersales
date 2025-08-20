import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/agenda_repository.dart';
import '../data/event_model.dart';
import 'event_form_page.dart';

final agendaRepoProvider = Provider<AgendaRepository>((ref) => AgendaRepository());
final agendaStreamProvider = StreamProvider<List<AgendaEvent>>(
      (ref) => ref.read(agendaRepoProvider).watchUpcoming(),
);

class AgendaPage extends ConsumerWidget {
  const AgendaPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final events = ref.watch(agendaStreamProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Agenda')),
      body: events.when(
        data: (list) => list.isEmpty
            ? const Center(child: Text('Sin eventos'))
            : ListView.separated(
          padding: const EdgeInsets.all(12),
          itemCount: list.length,
          separatorBuilder: (_, __) => const SizedBox(height: 8),
          itemBuilder: (_, i) {
            final e = list[i];
            final time = TimeOfDay.fromDateTime(e.dateTime).format(context);
            return Card(
              child: ListTile(
                leading: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('${e.dateTime.day}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    Text(_monthShort(e.dateTime.month)),
                  ],
                ),
                title: Text(e.title),
                subtitle: Text(
                  '${e.location.isEmpty ? '—' : e.location} · $time\n${e.notes}',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () async {
                    await ref.read(agendaRepoProvider).delete(e.id);
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Evento eliminado')),
                      );
                    }
                  },
                ),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => EventFormPage(initial: e)),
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
          MaterialPageRoute(builder: (_) => const EventFormPage()),
        ),
        icon: const Icon(Icons.add),
        label: const Text('Nuevo'),
      ),
    );
  }

  String _monthShort(int m) {
    const months = ['Ene','Feb','Mar','Abr','May','Jun','Jul','Ago','Sep','Oct','Nov','Dic'];
    return months[m - 1];
  }
}
