import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repositories/utilisateur_repository.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final UtilisateurRepository utilisateurRepository;

  AuthBloc({required this.utilisateurRepository}) : super(AuthInitial()) {
    on<RegisterEvent>(_onRegister);
    on<LoginEvent>(_onLogin);
    on<LogoutEvent>(_onLogout);
  }

  Future<void> _onRegister(RegisterEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final user = await utilisateurRepository.inscrireUtilisateur(
        email: event.email,
        password: event.password,
        nom: event.nom,
        role: event.role,
      );

      emit(AuthSuccess(utilisateur: user));
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> _onLogin(LoginEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final user = await utilisateurRepository.connecterUtilisateur(
        email: event.email,
        password: event.password,
      );

      emit(AuthSuccess(utilisateur: user));
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> _onLogout(LogoutEvent event, Emitter<AuthState> emit) async {
    await utilisateurRepository.deconnexion();
    emit(AuthInitial());
  }
}
