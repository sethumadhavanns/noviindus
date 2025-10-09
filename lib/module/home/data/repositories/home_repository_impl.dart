// import '../../domain/entities/home_post_entity.dart';
// import '../../domain/repositories/home_repository.dart';
import 'package:noviindus/module/home/domain/entities/home_post_entity.dart';
import 'package:noviindus/module/home/domain/repositories/home_repository.dart';

import '../datasources/home_remote_data_source.dart';
import '../models/home_post_model.dart';

class HomeRepositoryImpl implements HomeRepository {
  final HomeRemoteDataSource remoteDataSource;

  HomeRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<HomePostEntity>> getPosts() async {
    final models = await remoteDataSource.fetchHomePosts();
    return models.map((m) => HomePostEntity.fromModel(m)).toList();
  }
}
