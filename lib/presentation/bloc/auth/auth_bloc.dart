import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/auth/services/auth_service.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthService authService;
  AuthBloc({required this.authService}) : super(const AuthUnknown()) {
    on<AuthAppStarted>(_onStarted);
    on<AuthLoginRequested>(_onLogin);
    on<AuthLogoutRequested>(_onLogout);
  }

  Future<void> _onStarted(AuthAppStarted event, Emitter<AuthState> emit) async {
    emit(const AuthLoading());
    final tokenResult = await authService.getToken();
    tokenResult.fold(
      (failure) => emit(const AuthUnauthenticated()),
      (token) {
        if (token != null) {
          emit(AuthAuthenticated(token));
        } else {
          emit(const AuthUnauthenticated());
        }
      },
    );
  }

  Future<void> _onLogin(AuthLoginRequested event, Emitter<AuthState> emit) async {
    emit(const AuthLoading());
    final loginResult = await authService.login(
      username: event.username,
      password: event.password,
      rememberMe: event.rememberMe,
    );
    loginResult.fold(
      (failure) => emit(AuthUnauthenticated(failure.message)),
      (token) => emit(AuthAuthenticated(token)),
    );
  }

  Future<void> _onLogout(AuthLogoutRequested event, Emitter<AuthState> emit) async {
    emit(const AuthLoading());
    final logoutResult = await authService.logout();
    logoutResult.fold(
      (failure) => emit(const AuthUnauthenticated()), // Even if logout fails, consider user logged out
      (_) => emit(const AuthUnauthenticated()),
    );
  }
}
