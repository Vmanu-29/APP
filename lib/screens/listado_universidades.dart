import 'package:flutter/material.dart';
import '../models/universidad.dart';
import '../services/firestore_service.dart';
import 'form_universidad.dart';

class ListadoUniversidadesScreen extends StatelessWidget {
  const ListadoUniversidadesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final fs = FirestoreService();

    return Scaffold(
      appBar: AppBar(title: const Text('Listado de Universidades')),
      body: StreamBuilder<List<Universidad>>(
        stream: fs.streamUniversidades(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('Error: \${snapshot.error}'));
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final lista = snapshot.data ?? [];

          if (lista.isEmpty) {
            return const Center(
              child: Text('No hay universidades registradas'),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: lista.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final u = lista[index];
              return ListTile(
                title: Text(u.nombre),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('NIT: \${u.nit}'),
                    Text('Tel: \${u.telefono}'),
                    Text('Web: \${u.paginaWeb}'),
                  ],
                ),
                isThreeLine: true,
                trailing: PopupMenuButton<String>(
                  onSelected: (value) async {
                    if (value == 'editar') {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => FormUniversidadScreen(universidad: u),
                        ),
                      );
                    } else if (value == 'eliminar') {
                      final confirm = await showDialog<bool>(
                        context: context,
                        builder: (_) => AlertDialog(
                          title: const Text('Confirmar'),
                          content: const Text('¿Eliminar esta universidad?'),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.of(context).pop(false),
                              child: const Text('No'),
                            ),
                            TextButton(
                              onPressed: () => Navigator.of(context).pop(true),
                              child: const Text('Sí'),
                            ),
                          ],
                        ),
                      );
                      if (confirm == true) {
                        await fs.eliminarUniversidad(u.id);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Universidad eliminada'),
                          ),
                        );
                      }
                    }
                  },
                  itemBuilder: (context) => const [
                    PopupMenuItem(value: 'editar', child: Text('Editar')),
                    PopupMenuItem(value: 'eliminar', child: Text('Eliminar')),
                  ],
                ),
                onTap: () {
                  // ver detalle o editar
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => FormUniversidadScreen(universidad: u),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const FormUniversidadScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
