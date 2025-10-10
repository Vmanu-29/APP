import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../services/api_service.dart';
// ignore: unused_import
import '../models/department.dart'; // y otros si los usas

class ListViewPage extends StatelessWidget {
  final String endpoint;
  final ApiService api = ApiService();

  ListViewPage({super.key, required this.endpoint});

  Future<List<dynamic>> _load() async {
    switch (endpoint) {
      case 'Department':
        return api.getDepartments();
      case 'Region':
        return api.getRegions();
      case 'Airport':
        return api.getAirports();
      case 'Holiday':
        return api.getHolidaysByYear(DateTime.now().year);
      default:
        return Future.error('Endpoint no implementado');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Listado: $endpoint'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            if (context.canPop()) {
              context.pop(); // ✅ Volver si hay historial
            } else {
              context.go('/home'); // ✅ Cambiar por la ruta base que elijas
            }
          },
        ),
      ),
      body: FutureBuilder<List<dynamic>>(
        future: _load(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Error: ${snapshot.error}'),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    // ignore: invalid_use_of_protected_member
                    onPressed: () => (context as Element).reassemble(),
                    child: const Text('Reintentar'),
                  ),
                ],
              ),
            );
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No hay datos'));
          } else {
            final items = snapshot.data!;
            return ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, i) {
                final item = items[i];
                final id =
                    item['id']?.toString() ??
                    item['codigo']?.toString() ??
                    i.toString();
                final title =
                    item['name'] ??
                    item['nombre'] ??
                    item['description'] ??
                    'Elemento $i';

                return ListTile(
                  title: Text(title.toString()),
                  subtitle: Text('ID: $id'),
                  onTap: () {
                    context.goNamed(
                      'detail',
                      pathParameters: {'endpoint': endpoint, 'id': id},
                    );
                  },
                );
              },
            );
          }
        },
      ),
    );
  }
}
