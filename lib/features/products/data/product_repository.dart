import 'package:cloud_firestore/cloud_firestore.dart';
import 'product_model.dart';

class ProductRepository {
  final _col = FirebaseFirestore.instance.collection('products');

  Stream<List<ProductModel>> watchAll() {
    return _col.orderBy('name').snapshots().map(
          (s) => s.docs.map(ProductModel.fromDoc).toList(),
    );
  }

  Future<void> create(ProductModel p) async {
    await _col.add(p.toMap());
  }

  Future<void> update(ProductModel p) async {
    await _col.doc(p.id).update(p.toMap());
  }

  Future<void> delete(String id) async {
    await _col.doc(id).delete();
  }
}
