import 'package:focusplan/features/home/view/home_page.dart';
import 'package:focusplan/features/projet/project_view.dart';
import 'package:go_router/go_router.dart';

import 'core/layout/main_layout.dart';
import 'core/layout/secondery_layout.dart';

final goRouter = GoRouter(
  initialLocation: '/',
  routes: [
    // --- LAYOUT PRINCIPAL (Avec BottomNav et Drawer) ---
    ShellRoute(
      builder: (context, state, child) {
        return MainLayout(
          title: _getTitle(state.matchedLocation),
          child: child,
        );
      },
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const MyHomePage(title: 'title'),
        ),
      ],
    ),

    // --- LAYOUT SECONDAIRE (Sans BottomNav, avec Back Button) ---
    GoRoute(
      path: '/details/:projectId',
      builder: (context, state) {
        final id = state.pathParameters['projectId']!;
        return SecondaryLayout(
          title: "Détails $id",
          child: const ProjectListPage(),
        );
      },
    ),
  ],
  redirect: (context, state) {},
);

// Helper pour le titre dynamique
String _getTitle(String location) {
  if (location == '/projects') return "Mes Projets";
  return "Accueil";
}
