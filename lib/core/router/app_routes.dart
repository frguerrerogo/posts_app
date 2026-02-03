import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/posts/presentation/pages/post_detail_page.dart';
import '../../features/posts/presentation/pages/posts_page.dart';

part 'app_routes.g.dart';

/// POSTS - Estructura jerárquica con rutas anidadas
@TypedGoRoute<PostsRoute>(
  path: '/posts',
  routes: [TypedGoRoute<PostDetailRoute>(path: ':id')],
)
class PostsRoute extends GoRouteData with $PostsRoute {
  const PostsRoute();

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return const MaterialPage(child: PostsPage());
  }
}

/// Detalle de un post específico - Ruta: /posts/:id
class PostDetailRoute extends GoRouteData with $PostDetailRoute {
  const PostDetailRoute({required this.id});

  final int id;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return MaterialPage(child: PostDetailPage(postId: id));
  }
}
