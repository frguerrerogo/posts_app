import '../../../../core/core.dart';
import '../../posts.dart';

/// Adapter para convertir CommentModel ↔ Comment (Entity)
class CommentAdapter extends Adapter<Comment, CommentModel> {
  @override
  CommentModel entityToModel(Comment entity) {
    return CommentModel(
      postId: entity.postId,
      id: entity.id,
      name: entity.name,
      email: entity.email,
      body: entity.body,
    );
  }

  @override
  Comment modelToEntity(CommentModel model) {
    return Comment(
      postId: model.postId,
      id: model.id,
      name: model.name,
      email: model.email,
      body: model.body,
    );
  }
}
