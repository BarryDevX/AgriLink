import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../blocs/auth/auth_bloc.dart';
import '../../blocs/auth/auth_state.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Mon profil")),
      body: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, state) {
          if (state is AuthSuccess) {
            final utilisateur = state.utilisateur;

            return Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Nom : ${utilisateur.name}",
                      style: const TextStyle(fontSize: 20)),
                  const SizedBox(height: 10),
                  Text("Email : ${utilisateur.email}",
                      style: const TextStyle(fontSize: 20)),
                  const SizedBox(height: 10),
                  Text("Rôle : ${utilisateur.role}",
                      style: const TextStyle(fontSize: 20)),
                ],
              ),
            );
          }

          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
