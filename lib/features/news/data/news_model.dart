import 'package:cloud_firestore/cloud_firestore.dart';

class NewsItem {
  final String id;
  final String title;
  final String? url;
  final String? description;
  final Timestamp createdAt;

  NewsItem({
    required this.id,
    required this.title,
    this.url,
    this.description,
    required this.createdAt,
  });

  factory NewsItem.fromDoc(DocumentSnapshot<Map<String, dynamic>> d) {
    final data = d.data()!;
    return NewsItem(
      id: d.id,
      title: data['title'] ?? '',
      url: data['url'],
      description: data['description'],
      createdAt: (data['createdAt'] as Timestamp?) ?? Timestamp.now(),
    );
  }

  Map<String, dynamic> toMap() => {
    'title': title,
    'url': url,
    'description': description,
    'createdAt': createdAt,
  };

  NewsItem copyWith({
    String? id,
    String? title,
    String? url,
    String? description,
    Timestamp? createdAt,
  }) {
    return NewsItem(
      id: id ?? this.id,
      title: title ?? this.title,
      url: url ?? this.url,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
