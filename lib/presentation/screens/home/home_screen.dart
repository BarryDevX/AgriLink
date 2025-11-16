import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Produits disponibles"),
        backgroundColor: Colors.green,
      ),

      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const UserAccountsDrawerHeader(
              accountName: Text("Agriculteur"),
              accountEmail: Text("user@example.com"),
              currentAccountPicture: CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.person, size: 40, color: Colors.green),
              ),
              decoration: BoxDecoration(color: Colors.green),
            ),

            ListTile(
              leading: const Icon(Icons.person),
              title: const Text("Mon profil"),
              onTap: () {
                Navigator.pushNamed(context, '/profile');
              },
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text("Déconnexion"),
              onTap: () {
                Navigator.pushNamedAndRemoveUntil(
                    context, "/login", (route) => false);
              },
            ),
          ],
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            "Liste des produits",
            style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold
            ),
          ),
          const SizedBox(height: 20),

          // Produit 1
          Card(
            elevation: 3,
            child: ListTile(
              leading: const Icon(Icons.shopping_bag, color: Colors.green),
              title: const Text("Engrais organique"),
              subtitle: const Text("25 000 FCFA"),
              trailing: ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, "/commande");
                },
                child: const Text("Commander"),
              ),
            ),
          ),

          const SizedBox(height: 10),

          // Produit 2
          Card(
            elevation: 3,
            child: ListTile(
              leading: const Icon(Icons.shopping_bag, color: Colors.green),
              title: const Text("Semences de riz"),
              subtitle: const Text("10 000 FCFA le sac"),
              trailing: ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, "/commande");
                },
                child: const Text("Commander"),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              padding: const EdgeInsets.symmetric(vertical: 15),
            ),
            onPressed: () {
              Navigator.pushNamed(context, "/commande");
            },
            icon: const Icon(Icons.shopping_cart),
            label: const Text("Mes commandes"),
          ),
        ),
      ),

    );
  }
}
