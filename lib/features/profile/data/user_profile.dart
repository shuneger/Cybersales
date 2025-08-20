class UserProfile {
  final String uid;
  final String name;
  final String email;

  UserProfile({required this.uid, required this.name, required this.email});

  Map<String, dynamic> toMap() => {'uid': uid, 'name': name, 'email': email};

  factory UserProfile.fromMap(Map<String, dynamic> m) =>
      UserProfile(uid: m['uid'], name: m['name'] ?? '', email: m['email'] ?? '');
}
