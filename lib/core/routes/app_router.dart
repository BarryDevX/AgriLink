import 'package:flutter/material.dart';
import '../../presentation/screens/splash/splash_screen.dart';
import '../../presentation/screens/auth/login_screen.dart';
import '../../presentation/screens/auth/register_screen.dart';
import '../../presentation/screens/home/home_screen.dart';
import '../../presentation/screens/commande/commande_screen.dart';
import '../../presentation/screens/auth/profile_screen.dart';
import '../../presentation/screens/conseiller/conseiller_screen.dart';

class AppRouter {
  @override
  Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {

      case '/':
        return MaterialPageRoute(builder: (_) => const SplashScreen());

      case '/login':
        return MaterialPageRoute(builder: (_) => const LoginScreen());

      case '/register':
        return MaterialPageRoute(builder: (_) => const RegisterScreen());

      case '/home':
      case '/agriculteur':   // alias si jamais on utilise ce nom
        return MaterialPageRoute(builder: (_) => const HomeScreen());

      case '/commande':
        return MaterialPageRoute(builder: (_) => const CommandeScreen());

      case '/profile':
        return MaterialPageRoute(builder: (_) => const ProfileScreen());

      case '/conseiller':
        return MaterialPageRoute(builder: (_) => const ConseillerScreen());

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('Page not found: ${settings.name}'),
            ),
          ),
        );
    }
  }
}
