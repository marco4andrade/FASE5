import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/auth/usecases/auth_usecases.dart';
import '../../../core/exceptions/app_exceptions.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthUsecases authUsecases;
  AuthBloc() : authUsecases = AuthUsecases(), super(const AuthUnknown()) {
    on<AuthAppStarted>(_onStarted);
    on<AuthLoginRequested>(_onLogin);
    on<AuthLogoutRequested>(_onLogout);
  }

  Future<void> _onStarted(AuthAppStarted event, Emitter<AuthState> emit) async {
    emit(const AuthLoading());
    
    try {
      final token = await authUsecases.getToken();
      if (token != null) {
        emit(AuthAuthenticated(token));
      } else {
        emit(const AuthUnauthenticated());
      }
    } catch (e) {
      // Si hay error al obtener token, considerar no autenticado
      emit(const AuthUnauthenticated());
    }
  }

  Future<void> _onLogin(AuthLoginRequested event, Emitter<AuthState> emit) async {
    emit(const AuthLoading());
    
    try {
      final token = await authUsecases.login(
        username: event.username,
        password: event.password,
        rememberMe: event.rememberMe,
      );
      emit(AuthAuthenticated(token));
    } catch (e) {
      final message = e is AppException ? e.message : 'Error desconocido al iniciar sesión';
      emit(AuthUnauthenticated(message));
    }
  }

  Future<void> _onLogout(AuthLogoutRequested event, Emitter<AuthState> emit) async {
    emit(const AuthLoading());
    
    try {
      await authUsecases.logout();
      emit(const AuthUnauthenticated());
    } catch (e) {
      // Incluso si logout falla, considerar usuario desconectado
      emit(const AuthUnauthenticated());
    }
  }
}
