import 'package:cloud_firestore/cloud_firestore.dart';
import 'vendor_model.dart';

class VendorRepository {
  final _col = FirebaseFirestore.instance.collection('vendors');

  Stream<List<VendorModel>> watchAll() =>
      _col.orderBy('name').snapshots().map((s)=>s.docs.map(VendorModel.fromDoc).toList());
  Future<void> create(VendorModel v) => _col.add(v.toMap());
  Future<void> update(VendorModel v) => _col.doc(v.id).update(v.toMap());
  Future<void> delete(String id) => _col.doc(id).delete();
}
