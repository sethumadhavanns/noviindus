import 'package:noviindus/module/my_feed/models/my_feed_model.dart';

// import 'my_feed_user_entity.dart';

class MyFeedEntity {
  final int id;
  final String description;
  final String image;
  final String video;
  final String createdAt;
  final MyFeedUser user;

  MyFeedEntity({
    required this.id,
    required this.description,
    required this.image,
    required this.video,
    required this.createdAt,
    required this.user,
  });
}

class MyFeedUser {
  final int id;
  final String? name;
  final String? image;

  MyFeedUser({required this.id, this.name, this.image});
}
