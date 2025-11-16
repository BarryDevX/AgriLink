class UtilisateurModel {
  final String uid;
  final String name;
  final String email;
  final String role;

  UtilisateurModel({
    required this.uid,
    required this.name,
    required this.email,
    required this.role,
  });

  factory UtilisateurModel.fromMap(Map<String, dynamic> map) {
    return UtilisateurModel(
      uid: map['uid'],
      name: map['name'],
      email: map['email'],
      role: map['role'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'name': name,
      'email': email,
      'role': role,
    };
  }
}
