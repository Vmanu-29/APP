import 'package:go_router/go_router.dart';
import 'package:parcial_2_datos_abiertos/widgets/detail_view.dart';
import 'package:parcial_2_datos_abiertos/widgets/list_view.dart';
import '../views/dashboard_view.dart';

final GoRouter router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      name: 'home',
      path: '/',
      builder: (context, state) => DashboardView(),
    ),
    GoRoute(
      name: 'list',
      path: '/list/:endpoint',
      builder: (context, state) {
        final endpoint = state.pathParameters['endpoint']!;
        return ListViewPage(endpoint: endpoint);
      },
    ),
    GoRoute(
      name: 'detail',
      path: '/detail/:endpoint/:id',
      builder: (context, state) {
        final endpoint = state.pathParameters['endpoint']!;
        final id = state.pathParameters['id']!;
        return DetailView(endpoint: endpoint, id: id);
      },
    ),
  ],
);
