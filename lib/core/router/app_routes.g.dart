// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_routes.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$postsRoute];

RouteBase get $postsRoute => GoRouteData.$route(
  path: '/posts',
  factory: $PostsRoute._fromState,
  routes: [GoRouteData.$route(path: ':id', factory: $PostDetailRoute._fromState)],
);

mixin $PostsRoute on GoRouteData {
  static PostsRoute _fromState(GoRouterState state) => const PostsRoute();

  @override
  String get location => GoRouteData.$location('/posts');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) => context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $PostDetailRoute on GoRouteData {
  static PostDetailRoute _fromState(GoRouterState state) =>
      PostDetailRoute(id: int.parse(state.pathParameters['id']!));

  PostDetailRoute get _self => this as PostDetailRoute;

  @override
  String get location =>
      GoRouteData.$location('/posts/${Uri.encodeComponent(_self.id.toString())}');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) => context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}
