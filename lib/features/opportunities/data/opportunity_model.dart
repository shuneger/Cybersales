import 'package:cloud_firestore/cloud_firestore.dart';

class Opportunity {
  final String id;
  final String title;
  final String clientName;
  final double amount;
  final String stage; // ejemplo: prospecto, calificado, propuesta, ganado, perdido
  final DateTime createdAt;

  Opportunity({
    required this.id,
    required this.title,
    required this.clientName,
    required this.amount,
    required this.stage,
    required this.createdAt,
  });

  factory Opportunity.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final d = doc.data()!;
    return Opportunity(
      id: doc.id,
      title: d['title'] ?? '',
      clientName: d['clientName'] ?? '',
      amount: (d['amount'] ?? 0).toDouble(),
      stage: d['stage'] ?? 'prospecto',
      createdAt: (d['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() => {
    'title': title,
    'clientName': clientName,
    'amount': amount,
    'stage': stage,
    'createdAt': Timestamp.fromDate(createdAt),
  };

  Opportunity copyWith({
    String? id,
    String? title,
    String? clientName,
    double? amount,
    String? stage,
    DateTime? createdAt,
  }) {
    return Opportunity(
      id: id ?? this.id,
      title: title ?? this.title,
      clientName: clientName ?? this.clientName,
      amount: amount ?? this.amount,
      stage: stage ?? this.stage,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
