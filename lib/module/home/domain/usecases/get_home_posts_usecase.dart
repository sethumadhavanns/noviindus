import '../entities/home_post_entity.dart';
import '../repositories/home_repository.dart';

class GetHomePostsUseCase {
  final HomeRepository repository;

  GetHomePostsUseCase({required this.repository});

  Future<List<HomePostEntity>> execute() {
    return repository.getPosts();
  }
}
