import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/di/posts_injection.dart';
import '../../domain/entities/post.dart';

final postsProvider = FutureProvider<List<Post>>((ref) async {
  final useCase = ref.watch(getPostsUseCaseProvider);
  return await useCase.call();
});
