/// Centralized dependency injection container
///
/// This file exports all application providers,
/// maintaining a single point of entry for dependency configuration.

library;

// Core providers
export 'core/dio_providers.dart';
// Feature-specific DI providers
export '../../features/posts/core/di/posts_injection.dart';
