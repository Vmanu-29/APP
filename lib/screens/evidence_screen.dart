import 'package:flutter/material.dart';
import 'package:taller_jwt/services/storage_services.dart';

class EvidenceScreen extends StatefulWidget {
  const EvidenceScreen({super.key});

  @override
  State<EvidenceScreen> createState() => _EvidenceScreenState();
}

class _EvidenceScreenState extends State<EvidenceScreen> {
  String? name;
  String? email;
  String tokenStatus = 'Cargando...';

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    final user = await StorageService.readUserData();
    final token = await StorageService.readToken();
    setState(() {
      name = user['name'];
      email = user['email'];
      tokenStatus =
          (token == null || token.isEmpty) ? 'sin token' : 'token presente';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Evidencia')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Nombre: \${name ?? "-"}'),
            Text('Email: \${email ?? "-"}'),
            const SizedBox(height: 12),
            Text('Indicador de sesión: \$tokenStatus'),
          ],
        ),
      ),
    );
  }
}
