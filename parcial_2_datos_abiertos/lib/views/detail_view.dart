import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../services/api_service.dart';

class DetailView extends StatefulWidget {
  final String endpoint;
  final String id;

  DetailView({required this.endpoint, required this.id});

  @override
  State<DetailView> createState() => _DetailViewState();
}

class _DetailViewState extends State<DetailView> {
  final ApiService api = ApiService();
  late Future<Map<String, dynamic>> _future;

  @override
  void initState() {
    super.initState();
    _future = api.getDetail(widget.endpoint, widget.id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.endpoint} - ${widget.id}'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            if (context.canPop()) {
              context.pop(); // ✅ Volver si hay historial
            } else {
              context.goNamed(
                'home',
              ); // ✅ Cambia '/home' por tu pantalla principal
            }
          },
        ),
      ),
      body: FutureBuilder<Map<String, dynamic>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting)
            return const Center(child: CircularProgressIndicator());

          if (snapshot.hasError)
            return Center(child: Text('Error: ${snapshot.error}'));

          final data = snapshot.data!;

          return ListView(
            padding: const EdgeInsets.all(12),
            children: data.entries
                .map(
                  (entry) => ListTile(
                    title: Text(entry.key),
                    subtitle: Text(entry.value?.toString() ?? ''),
                  ),
                )
                .toList(),
          );
        },
      ),
    );
  }
}
