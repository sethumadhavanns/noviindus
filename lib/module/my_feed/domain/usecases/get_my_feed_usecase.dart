import '../entities/my_feed_entity.dart';
import '../repositories/my_feed_repository.dart';

class GetMyFeedUseCase {
  final MyFeedRepository repository;

  GetMyFeedUseCase({required this.repository});

  Future<List<MyFeedEntity>> call() {
    return repository.getMyFeeds();
  }
}
