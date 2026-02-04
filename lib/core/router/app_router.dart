import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';

import 'app_routes.dart';
import 'error_page.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/posts',
  routes: $appRoutes,
  debugLogDiagnostics: kDebugMode,
  errorBuilder: (context, state) => ErrorPage(error: state.error),
);
