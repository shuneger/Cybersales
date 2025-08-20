import 'package:cloud_firestore/cloud_firestore.dart';

class AgendaEvent {
  final String id;
  final String title;
  final DateTime dateTime;
  final String location;
  final String notes;

  AgendaEvent({
    required this.id,
    required this.title,
    required this.dateTime,
    required this.location,
    required this.notes,
  });

  factory AgendaEvent.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final d = doc.data()!;
    return AgendaEvent(
      id: doc.id,
      title: d['title'] ?? '',
      dateTime: (d['dateTime'] as Timestamp?)?.toDate() ?? DateTime.now(),
      location: d['location'] ?? '',
      notes: d['notes'] ?? '',
    );
  }

  Map<String, dynamic> toMap() => {
    'title': title,
    'dateTime': Timestamp.fromDate(dateTime),
    'location': location,
    'notes': notes,
  };

  AgendaEvent copyWith({
    String? id,
    String? title,
    DateTime? dateTime,
    String? location,
    String? notes,
  }) {
    return AgendaEvent(
      id: id ?? this.id,
      title: title ?? this.title,
      dateTime: dateTime ?? this.dateTime,
      location: location ?? this.location,
      notes: notes ?? this.notes,
    );
  }
}
