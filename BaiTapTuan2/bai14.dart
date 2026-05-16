class UserProfile{
  String userName;
  String? bio;
  String avatarUrl;
  UserProfile({
    required this.userName,
    required this.bio,
    required this.avatarUrl,
  });
  factory UserProfile.fromMap(Map<String, dynamic> map) {
    return UserProfile(
      userName: map['user_name'] ?? 'Unknown',

      bio: map['bio'],

      avatarUrl: map['avatarUrl'] ??
          "https://example.com/default-avatar.png",
    );
  }

  // Object -> Map
  Map<String, dynamic> toMap() {
    return {
      'user_name': userName,
      'bio': bio,
      'avatarUrl': avatarUrl,
    };
  }
}
void main() {
  Map<String, dynamic> jsonData = {
    "user_name": "Thái",
    "bio": null
  };

  UserProfile user = UserProfile.fromMap(jsonData);

  print("Tên: ${user.userName}");
  print("Bio: ${user.bio}");
  print("Avatar: ${user.avatarUrl}");
}