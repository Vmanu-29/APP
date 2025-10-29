import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taller_jwt/screens/home_screen.dart' show HomeScreen;
import '../services/auth_provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _emailCtrl,
                decoration: const InputDecoration(labelText: 'Email'),
                validator: (v) =>
                    v != null && v.contains('@') ? null : 'Email inválido',
              ),
              TextFormField(
                controller: _passCtrl,
                decoration: const InputDecoration(labelText: 'Contraseña'),
                obscureText: true,
                validator: (v) =>
                    v != null && v.length >= 4 ? null : 'Contraseña inválida',
              ),
              const SizedBox(height: 20),
              if (auth.status == AuthStatus.loading)
                const CircularProgressIndicator(),
              if (auth.status != AuthStatus.loading)
                ElevatedButton(
                  onPressed: () async {
                    if (_formKey.currentState!.validate()) {
                      await auth.login(
                          _emailCtrl.text.trim(), _passCtrl.text.trim());
                      if (auth.isAuthenticated) {
                        // ignore: use_build_context_synchronously
                        Navigator.of(context).pushReplacement(MaterialPageRoute(
                            builder: (_) => const HomeScreen()));
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(auth.errorMessage ?? 'Error')),
                        );
                      }
                    }
                  },
                  child: const Text('Iniciar sesión'),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
