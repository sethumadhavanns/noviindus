class MyFeedModel {
  final int id;
  final String description;
  final String image;
  final String video;
  final String createdAt;
  final MyFeedUser user;

  MyFeedModel({
    required this.id,
    required this.description,
    required this.image,
    required this.video,
    required this.createdAt,
    required this.user,
  });

  factory MyFeedModel.fromJson(Map<String, dynamic> json) {
    return MyFeedModel(
      id: json['id'],
      description: json['description'] ?? '',
      image: json['image'] ?? '',
      video: json['video'] ?? '',
      createdAt: json['created_at'],
      user: MyFeedUser.fromJson(json['user']),
    );
  }
}

class MyFeedUser {
  final int id;
  final String? name;
  final String? image;

  MyFeedUser({required this.id, this.name, this.image});

  factory MyFeedUser.fromJson(Map<String, dynamic> json) {
    return MyFeedUser(id: json['id'], name: json['name'], image: json['image']);
  }
}
