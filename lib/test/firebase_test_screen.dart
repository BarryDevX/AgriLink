import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';

class FirebaseTestScreen extends StatefulWidget {
  const FirebaseTestScreen({super.key});

  @override
  State<FirebaseTestScreen> createState() => _FirebaseTestScreenState();
}

class _FirebaseTestScreenState extends State<FirebaseTestScreen> {
  String result = "🧪 Prêt à tester Firebase !";

  Future<void> testAuth() async {
    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: "test${DateTime.now().millisecondsSinceEpoch}@test.com",
        password: "123456",
      );
      setState(() {
        result = "✅ Auth OK : utilisateur créé";
      });
    } catch (e) {
      setState(() {
        result = "❌ Auth erreur : $e";
      });
    }
  }

  Future<void> testFirestore() async {
    try {
      await FirebaseFirestore.instance
          .collection("tests")
          .doc("firebase_test")
          .set({"timestamp": DateTime.now().toIso8601String()});

      setState(() {
        result = "🔥 Firestore OK : document ajouté";
      });
    } catch (e) {
      setState(() {
        result = "❌ Firestore erreur : $e";
      });
    }
  }

  Future<void> testStorage() async {
    try {
      final ref = FirebaseStorage.instance.ref("tests/test.txt");
      await ref.putString("Hello from AgriLink!");

      setState(() {
        result = "📦 Storage OK : fichier uploadé";
      });
    } catch (e) {
      setState(() {
        result = "❌ Storage erreur : $e";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Test Firebase"),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ElevatedButton(
              onPressed: testAuth,
              child: const Text("Test Auth"),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: testFirestore,
              child: const Text("Test Firestore"),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: testStorage,
              child: const Text("Test Storage"),
            ),
            const SizedBox(height: 20),
            Text(
              result,
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
