import '../../../../core/core.dart';
import '../../posts.dart';

/// Adapter para convertir PostModel ↔ Post (Entity)
class PostAdapter extends Adapter<Post, PostModel> {
  @override
  Post modelToEntity(PostModel model) {
    return Post(userId: model.userId, id: model.id, title: model.title, body: model.body);
  }

  @override
  PostModel entityToModel(Post entity) {
    return PostModel(userId: entity.userId, id: entity.id, title: entity.title, body: entity.body);
  }
}
