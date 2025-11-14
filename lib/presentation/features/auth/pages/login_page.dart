import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fase4_system_design/fase4_system_design.dart' as ds;
import '../../../bloc/auth/auth_bloc.dart';
import '../../../bloc/auth/auth_state.dart';
import '../../../bloc/auth/auth_event.dart';
import '../widgets/register_dialog.dart';

/// Página de Login aislada de la configuración de rutas.
///
/// Envuelve el componente de diseño `LoginPage` del design system y
/// maneja la lógica de interacción (BLoC, snackbars, diálogos) aquí,
/// evitando lógica en `app_router.dart`.
class AuthLoginPage extends StatelessWidget {
  const AuthLoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthUnauthenticated && state.error != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error de login: ${state.error}')),
          );
        }
      },
      child: ds.LoginPage(
        title: 'Iniciar Sesión',
        subtitle: 'Bienvenido de vuelta',
        logoWidget: const FlutterLogo(size: 72),
        onLogin: (email, password, rememberMe) {
          final username = email.trim();
          context.read<AuthBloc>().add(
                AuthLoginRequested(
                  username: username,
                  password: password,
                  rememberMe: rememberMe,
                ),
              );
        },
        onForgotPassword: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Funcionalidad recuperar contraseña (pendiente)'),
            ),
          );
        },
        onSignUp: () async {
          final user = await RegisterDialog.show(context);
          if (user != null && context.mounted) {
            showDialog(
              context: context,
              builder: (_) => AlertDialog(
                title: const Text('Registro exitoso'),
                content: Text(
                  'El usuario ${user.username} fue creado correctamente.',
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('OK'),
                  ),
                ],
              ),
            );
          }
        },
      ),
    );
  }
}
