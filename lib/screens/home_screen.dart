import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taller_jwt/screens/login_screen.dart';
import '../services/auth_provider.dart';
import 'evidence_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await auth.logout();
              if (!auth.isAuthenticated) {
                // ignore: use_build_context_synchronously
                Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (_) => const LoginScreen()));
              }
            },
          )
        ],
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Bienvenido al módulo de Taller JWT'),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const EvidenceScreen()));
              },
              child: const Text('Ver evidencia (almacenamiento local)'),
            )
          ],
        ),
      ),
    );
  }
}
