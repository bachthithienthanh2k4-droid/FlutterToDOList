class User {
  String user_id;
  String display_name;

  User({
    required this.user_id,
    required this.display_name,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': user_id,
      'name': display_name,
    };
  }

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      user_id: map['id'],
      display_name: map['name'],
    );
  }
}

class Comment {
  String id;
  String content;
  User author;

  Comment({
    required this.id,
    required this.content,
    required this.author,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'content': content,
      'author': author.toMap(),
    };
  }

  factory Comment.fromMap(Map<String, dynamic> map) {
    return Comment(
      id: map['id'],
      content: map['content'],
      author: User.fromMap(map['author']),
    );
  }
}

void main(List<String> args) {
  User user = User(
    user_id: "U99",
    display_name: "Thái Lê"
  );

  Comment comment = Comment(
    id: "comment_101",
  content: "Bài viết này rất hay!",
    author: user,
  );

  Map<String, dynamic> data = comment.toMap();

  print(data);

  Comment newComment = Comment.fromMap(data);

  print("\nThông tin comment:");
  print("ID: ${newComment.id}");
  print("Nội dung: ${newComment.content}");
  print("Tác giả: ${newComment.author.display_name}");
}