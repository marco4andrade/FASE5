import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fakestore_fase3_mandrade/fakestore_fase3_mandrade.dart' as fs;
import 'package:fase4_system_design/fase4_system_design.dart';

class RegisterDialog extends StatefulWidget {
  const RegisterDialog({super.key});

  static Future<fs.UserModel?> show(BuildContext context) {
    return showDialog<fs.UserModel>(
      context: context,
      builder: (_) => const Dialog(child: RegisterDialog()),
    );
  }

  @override
  State<RegisterDialog> createState() => _RegisterDialogState();
}

class _RegisterDialogState extends State<RegisterDialog> {
  final _formKey = GlobalKey<FormState>();
  final _usernameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  bool _submitting = false;

  @override
  void dispose() {
    _usernameCtrl.dispose();
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _submitting = true);
    try {
      final repo = context.read<fs.UserRepositoryImpl>();
      final input = fs.CreateUserInput.minimal(
        email: _emailCtrl.text.trim(),
        username: _usernameCtrl.text.trim(),
        password: _passwordCtrl.text,
      );
      final user = await repo.createUser(input);
      if (mounted) Navigator.of(context).pop(user);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error al registrar: $e')),
      );
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Pragma4CardComponent(
      padding: const EdgeInsets.all(24),
      title: 'Registrar usuario',
      subtitle: 'Crea una nueva cuenta para acceder a la aplicación',
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Pragma4InputField(
              controller: _usernameCtrl,
              hintText: 'Username',
              validator: (v) => (v == null || v.trim().isEmpty) ? 'Ingresa un username' : null,
              prefixIcon: const Pragma4Icon(Icons.person),
            ),
            const SizedBox(height: 16),
            Pragma4InputField(
              controller: _emailCtrl,
              hintText: 'Email',
              keyboardType: TextInputType.emailAddress,
              validator: (v) {
                final val = v?.trim() ?? '';
                if (val.isEmpty) return 'Ingresa un email';
                if (!val.contains('@')) return 'Email inválido';
                return null;
              },
              prefixIcon: const Pragma4Icon(Icons.email),
            ),
            const SizedBox(height: 16),
            Pragma4InputField(
              controller: _passwordCtrl,
              hintText: 'Password',
              obscureText: true,
              validator: (v) => (v == null || v.length < 6) ? 'Mínimo 6 caracteres' : null,
              prefixIcon: const Pragma4Icon(Icons.lock),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Pragma4Button(
                  text: 'Cancelar',
                  variant: Pragma4ComponentVariant.ghost,
                  onPressed: _submitting ? null : () => Navigator.of(context).pop(),
                ),
                const SizedBox(width: 12),
                Pragma4Button(
                  text: 'Registrar',
                  variant: Pragma4ComponentVariant.primary,
                  onPressed: _submitting ? null : _submit,
                  isLoading: _submitting,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
