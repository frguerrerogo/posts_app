// ignore_for_file: directives_ordering
/// Centralized dependency injection container.
///
/// Exposes all application providers and maintains
/// a single entry point for dependency configuration.

library;

export '../../features/posts/core/di/posts_injection.dart';
export 'core/dio_providers.dart';
export 'core/notification_service_providers.dart';
