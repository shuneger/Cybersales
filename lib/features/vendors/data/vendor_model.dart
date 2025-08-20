import 'package:cloud_firestore/cloud_firestore.dart';

class VendorModel {
  final String id;
  final String name;
  final String? phone;
  final String? email;

  VendorModel({required this.id, required this.name, this.phone, this.email});

  factory VendorModel.fromDoc(DocumentSnapshot doc){
    final d = doc.data() as Map<String,dynamic>;
    return VendorModel(
      id: doc.id,
      name: d['name'] ?? '',
      phone: d['phone'],
      email: d['email'],
    );
  }

  Map<String,dynamic> toMap() => {
    'name': name,
    'phone': phone,
    'email': email,
    'updatedAt': FieldValue.serverTimestamp(),
  };
}
