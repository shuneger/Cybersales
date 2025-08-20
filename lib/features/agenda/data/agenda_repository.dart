// lib/features/agenda/data/agenda_repository.dart

import 'package:cloud_firestore/cloud_firestore.dart';
import 'event_model.dart';

class AgendaRepository {
  final _col =
  FirebaseFirestore.instance.collection('agenda').withConverter<AgendaEvent>(
    fromFirestore: (snap, _) => AgendaEvent.fromDoc(snap),
    toFirestore: (e, _) => e.toMap(),
  );

  // Lo que ya tenías
  Stream<List<AgendaEvent>> watchUpcoming() {
    return _col
        .orderBy('dateTime')
        .snapshots()
        .map((s) => s.docs.map((d) => d.data().copyWith(id: d.id)).toList());
  }

  // 👇 Alias para que el Dashboard compile sin cambios
  Stream<List<AgendaEvent>> watchAll() => watchUpcoming();

  Future<void> delete(String id) => _col.doc(id).delete();

  Future<void> upsert(AgendaEvent e) async {
    if (e.id.isEmpty) {
      await _col.add(e);
    } else {
      await _col.doc(e.id).set(e, SetOptions(merge: true));
    }
  }
}
