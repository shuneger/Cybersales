import 'package:cloud_firestore/cloud_firestore.dart';
import 'opportunity_model.dart';

class OpportunityRepository {
  final _col =
  FirebaseFirestore.instance.collection('opportunities').withConverter<Opportunity>(
    fromFirestore: (snap, _) => Opportunity.fromDoc(snap),
    toFirestore: (o, _) => o.toMap(),
  );

  Stream<List<Opportunity>> watchAll() {
    return _col.orderBy('createdAt', descending: true).snapshots().map(
          (s) => s.docs.map((d) => d.data().copyWith(id: d.id)).toList(),
    );
  }

  Future<void> delete(String id) => _col.doc(id).delete();

  Future<void> upsert(Opportunity o) async {
    if (o.id.isEmpty) {
      await _col.add(o.copyWith(createdAt: DateTime.now()));
    } else {
      await _col.doc(o.id).set(o, SetOptions(merge: true));
    }
  }
}
