/// Domain entity representing a Comment.
class Comment {
  const Comment({
    required this.postId,
    required this.id,
    required this.name,
    required this.email,
    required this.body,
  });

  final int postId;
  final int id;
  final String name;
  final String email;
  final String body;

  /// Creates a copy with modified fields.
  Comment copyWith({int? postId, int? id, String? name, String? email, String? body}) {
    return Comment(
      postId: postId ?? this.postId,
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      body: body ?? this.body,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is Comment &&
        other.postId == postId &&
        other.id == id &&
        other.name == name &&
        other.email == email &&
        other.body == body;
  }

  @override
  int get hashCode =>
      postId.hashCode ^ id.hashCode ^ name.hashCode ^ email.hashCode ^ body.hashCode;

  @override
  String toString() => 'Comment(postId: $postId, id: $id, name: $name, email: $email, body: $body)';
}
