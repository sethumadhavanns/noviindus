import '../../domain/entities/my_feed_entity.dart';
// import '../../domain/entities/my_feed_user_entity.dart';
import '../../domain/repositories/my_feed_repository.dart';
import '../datasources/my_feed_remote_data_source.dart';
// import '../models/my_feed_model.dart';

class MyFeedRepositoryImpl implements MyFeedRepository {
  final MyFeedRemoteDataSource remoteDataSource;

  MyFeedRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<MyFeedEntity>> getMyFeeds() async {
    final models = await remoteDataSource.getMyFeeds();
    return models
        .map(
          (model) => MyFeedEntity(
            id: model.id,
            description: model.description,
            image: model.image,
            video: model.video,
            createdAt: model.createdAt,
            user: MyFeedUser(
              id: model.user.id,
              name: model.user.name,
              image: model.user.image,
            ),
          ),
        )
        .toList();
  }
}
