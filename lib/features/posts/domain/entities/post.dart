/// Domain entity representing a Post.
class Post {
  const Post({
    required this.id,
    required this.userId,
    required this.title,
    required this.body,
    this.isLiked = false,
  });

  final int id;
  final int userId;
  final String title;
  final String body;
  final bool isLiked;

  /// Creates a copy with modified fields.
  Post copyWith({int? id, int? userId, String? title, String? body, bool? isLiked}) {
    return Post(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      body: body ?? this.body,
      isLiked: isLiked ?? this.isLiked,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Post &&
        other.id == id &&
        other.userId == userId &&
        other.title == title &&
        other.body == body &&
        other.isLiked == isLiked;
  }

  @override
  int get hashCode {
    return id.hashCode ^ userId.hashCode ^ title.hashCode ^ body.hashCode ^ isLiked.hashCode;
  }

  @override
  String toString() {
    return 'Post(id: $id, userId: $userId, title: $title, body: $body, isLiked: $isLiked)';
  }
}
