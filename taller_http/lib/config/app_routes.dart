import 'package:go_router/go_router.dart';
import '../views/lista_pagina.dart';
import '../views/detalles_pagina.dart';

class AppRoutes {
  static final router = GoRoute(
    initialLocation: '/',
    routes: [
      GoRoute(
        name: 'list',
        path: '/',
        builder: (constText, state) => const ListingScreen(),
      ),
      GoRoute(
        name: 'detail',
        path: 'detail/:id/:name/:image',
        builder: (context, state) {
          final id = state.params[id] ?? '';
          final name = Uri.decodeComponent(state.params['name'] ?? '');
          final image = Uri.decodeComponent(state.params['image'] ?? '');
          final extra = state.extra;
          return DetailScreen(
            id: id,
            name: name,
            imageUrl: image,
            extra: extra,
          );
        },
      ),
    ],
  );
}
