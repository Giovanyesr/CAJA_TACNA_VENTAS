import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodel/auth_oficial_viewmodel.dart';

class LoginOficialScreen extends StatefulWidget {
  const LoginOficialScreen({super.key});

  @override
  State<LoginOficialScreen> createState() => _LoginOficialScreenState();
}

class _LoginOficialScreenState extends State<LoginOficialScreen> {
  final _codeController = TextEditingController();
  final _passController = TextEditingController();

  @override
  void dispose() {
    _codeController.dispose();
    _passController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authViewModel = context.watch<AuthOficialViewModel>();

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'img/logo_cajatacna.png',
                  height: 80,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(Icons.account_balance, size: 80, color: Colors.white);
                  },
                ),
                const SizedBox(height: 16),
                const Text(
                  "Portal Oficial de Crédito",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 48),
                TextField(
                  controller: _codeController,
                  decoration: const InputDecoration(
                    labelText: "Código de empleado",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.badge),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _passController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: "Contraseña",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.lock),
                  ),
                ),
                const SizedBox(height: 24),
                if (authViewModel.state == AuthState.error)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 16.0),
                    child: Text(
                      authViewModel.errorMessage ?? "Error",
                      style: const TextStyle(color: Colors.redAccent),
                    ),
                  ),
                ElevatedButton(
                  onPressed: authViewModel.state == AuthState.loading
                      ? null
                      : () async {
                          final success = await authViewModel.login(
                            _codeController.text,
                            _passController.text,
                          );
                          if (success && context.mounted) {
                            Navigator.pushReplacementNamed(context, '/cartera');
                          }
                        },
                  child: authViewModel.state == AuthState.loading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text("INGRESAR AL PORTAL"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
