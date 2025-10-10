import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:parcial_2_datos_abiertos/widgets/card_endpoint.dart';

class DashboardView extends StatelessWidget {
  final List<Map<String, String>> endpoints = const [
    {'title': 'Departamentos', 'endpoint': 'Department'},
    {'title': 'Regiones', 'endpoint': 'Region'},
    {'title': 'Aeropuertos', 'endpoint': 'Airport'},
    {'title': 'Feriados (por año)', 'endpoint': 'Holiday'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard - API Colombia'),
        automaticallyImplyLeading:
            false, // ✅ Evita que aparezca un botón de volver automático
      ),
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(12),
        children: endpoints
            .map(
              (e) => GestureDetector(
                onTap: () {
                  context.pushNamed(
                    // ✅ Reemplazo goNamed por pushNamed para conservar historial
                    'list',
                    pathParameters: {'endpoint': e['endpoint']!},
                  );
                },
                child: CardEndpoint(title: e['title']!),
              ),
            )
            .toList(),
      ),
    );
  }
}
