import 'package:cloud_firestore/cloud_firestore.dart';
import 'news_model.dart';

class NewsRepository {
  final _col = FirebaseFirestore.instance.collection('news');

  Stream<List<NewsItem>> watchAll() {
    return _col
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((s) => s.docs.map((d) => NewsItem.fromDoc(d)).toList());
  }

  Future<void> create(NewsItem n) async {
    await _col.add({
      'title': n.title,
      'url': n.url,
      'description': n.description,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> update(NewsItem n) async => _col.doc(n.id).update(n.toMap());
  Future<void> delete(String id) async => _col.doc(id).delete();
}
