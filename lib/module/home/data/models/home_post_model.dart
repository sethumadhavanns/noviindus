class HomePostModel {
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

  HomePostModel({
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

  factory HomePostModel.fromJson(Map<String, dynamic> json) => HomePostModel(
    id: json['id'],
    description: json['description'],
    image: json['image'],
    video: json['video'],
    likes: List<int>.from(json['likes'] ?? []),
    dislikes: List<int>.from(json['dislikes'] ?? []),
    bookmarks: List<int>.from(json['bookmarks'] ?? []),
    hide: List<int>.from(json['hide'] ?? []),
    createdAt: json['created_at'],
    follow: json['follow'],
    userName: json['user']['name'],
    userAvatar: json['user']['image'],
  );
}
