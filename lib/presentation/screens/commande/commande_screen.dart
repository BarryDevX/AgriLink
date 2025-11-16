import 'package:flutter/material.dart';

class CommandeScreen extends StatelessWidget {
  const CommandeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mes commandes"),
        backgroundColor: Colors.green,
      ),

      body: const Center(
        child: Text(
          "Aucune commande pour le moment",
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
