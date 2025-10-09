import '../../data/models/home_post_model.dart';

class HomePostEntity {
  final int id;
  final String description;
  final String image;
  final String video;
  final List<int> likes;
  final List<int> dislikes;
  final List<int> bookmarks;
  final List<int> hide;
  final String createdAt;
  final bool follow;
  final String userName;
  final String? userAvatar;

  HomePostEntity({
    required this.id,
    required this.description,
    required this.image,
    required this.video,
    required this.likes,
    required this.dislikes,
    required this.bookmarks,
    required this.hide,
    required this.createdAt,
    required this.follow,
    required this.userName,
    this.userAvatar,
  });

  factory HomePostEntity.fromModel(HomePostModel model) {
    return HomePostEntity(
      id: model.id,
      description: model.description,
      image: model.image,
      video: model.video,
      likes: model.likes,
      dislikes: model.dislikes,
      bookmarks: model.bookmarks,
      hide: model.hide,
      createdAt: model.createdAt,
      follow: model.follow,
      userName: model.userName,
      userAvatar: model.userAvatar,
    );
  }
}
