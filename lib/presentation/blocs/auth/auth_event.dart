import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class RegisterEvent extends AuthEvent {
  final String email;
  final String password;
  final String nom;
  final String role; // ajouté

  RegisterEvent({
    required this.email,
    required this.password,
    required this.nom,
    required this.role,
  });

  @override
  List<Object?> get props => [email, password, nom, role];
}

class LoginEvent extends AuthEvent {
  final String email;
  final String password;

  LoginEvent({required this.email, required this.password});

  @override
  List<Object?> get props => [email, password];
}

class LogoutEvent extends AuthEvent {}
