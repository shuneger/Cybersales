import 'package:cloud_firestore/cloud_firestore.dart';
import 'client_model.dart';

class ClientRepository {
  final _col = FirebaseFirestore.instance.collection('clients');

  Stream<List<ClientModel>> watchAll() => _col
      .orderBy('updatedAt', descending: true)
      .snapshots()
      .map((s) => s.docs.map((d) => ClientModel.fromFirestore(d)).toList());

  Future<void> create(ClientModel c) async {
    await _col.add(c.toMap());
  }

  Future<void> update(ClientModel c) async {
    await _col.doc(c.id).update(c.toMap());
  }

  Future<void> delete(String id) async {
    await _col.doc(id).delete();
  }
}
