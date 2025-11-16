import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/utilisateur_model.dart';

class UtilisateurRepository {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Inscription
  Future<UtilisateurModel> inscrireUtilisateur({
    required String email,
    required String password,
    required String nom,
    required String role,
  }) async {
    final cred = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    final user = UtilisateurModel(
      uid: cred.user!.uid,
      name: nom,
      email: email,
      role: role,
    );

    // Stocker l'utilisateur dans Firestore
    await _firestore.collection('utilisateurs').doc(user.uid).set(user.toMap());

    return user;
  }

  // Connexion
  Future<UtilisateurModel> connecterUtilisateur({
    required String email,
    required String password,
  }) async {
    final cred = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    // Récupérer les infos de l'utilisateur depuis Firestore
    final doc = await _firestore.collection('utilisateurs').doc(cred.user!.uid).get();

    if (!doc.exists) {
      throw Exception("Utilisateur non trouvé");
    }

    return UtilisateurModel.fromMap(doc.data()!);
  }

  // Déconnexion
  Future<void> deconnexion() async {
    await _auth.signOut();
  }
}
