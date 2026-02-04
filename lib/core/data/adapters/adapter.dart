/// Abstract adapter for converting between Domain entities and Data models.
///
/// Example:
/// ```dart
/// class PostAdapter extends Adapter<Post, PostModel> {
///   @override
///   PostModel entityToModel(Post entity) => PostModel(...);
///
///   @override
///   Post modelToEntity(PostModel model) => Post(...);
///
///   // Use helper methods for lists
///   final models = adapter.entitiesToModels(entities);
///   final entities = adapter.modelsToEntities(models);
/// }
/// ```
abstract class Adapter<Entity, Model> {
  /// Converts a domain entity into a data model.
  Model entityToModel(Entity entity);

  /// Converts a data model into a domain entity.
  Entity modelToEntity(Model model);

  /// Converts a list of entities into a list of models.
  List<Model> entitiesToModels(List<Entity> entities) {
    return entities.map(entityToModel).toList();
  }

  /// Converts a list of models into a list of entities.
  List<Entity> modelsToEntities(List<Model> models) {
    return models.map(modelToEntity).toList();
  }
}
