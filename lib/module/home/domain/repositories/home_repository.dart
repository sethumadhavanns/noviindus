import '../entities/home_post_entity.dart';

abstract class HomeRepository {
  Future<List<HomePostEntity>> getPosts();
}
