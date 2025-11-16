import 'package:equatable/equatable.dart';
import '../../../data/models/utilisateur_model.dart';

abstract class AuthState extends Equatable {
  @override
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthSuccess extends AuthState {
  final UtilisateurModel utilisateur;

  AuthSuccess({required this.utilisateur});

  @override
  List<Object?> get props => [utilisateur];
}

class AuthError extends AuthState {
  final String message;

  AuthError(this.message);

  @override
  List<Object?> get props => [message];
}
