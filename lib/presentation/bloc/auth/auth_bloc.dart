import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/auth/services/auth_service.dart';
import '../../../core/exceptions/app_exceptions.dart';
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
    
    try {
      final token = await authService.getToken();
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
      final token = await authService.login(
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
      await authService.logout();
      emit(const AuthUnauthenticated());
    } catch (e) {
      // Incluso si logout falla, considerar usuario desconectado
      emit(const AuthUnauthenticated());
    }
  }
}
