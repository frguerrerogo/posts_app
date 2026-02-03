import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';

import 'app_routes.dart';
import 'error_page.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/posts',
  routes: $appRoutes,

  // Habilita logging detallado en modo debug
  debugLogDiagnostics: kDebugMode,

  // Página de error personalizada
  errorBuilder: (context, state) => ErrorPage(error: state.error),

  // Redirecciones globales (útil para autenticación en el futuro)
  redirect: (context, state) {
    // Ejemplo de uso futuro:
    // final isAuthenticated = authService.isAuthenticated;
    // if (!isAuthenticated && state.matchedLocation != '/login') {
    //   return '/login';
    // }
    return null; // Sin redirección por ahora
  },
);
