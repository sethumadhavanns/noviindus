import 'package:noviindus/module/add_feed/data/repositories/add_feed_repository.dart';
import 'dart:io';

class AddFeedUseCase {
  final AddFeedRepository repository;

  AddFeedUseCase({required this.repository});

  Future<bool> call({
    required File video,
    required File image,
    required String description,
    required List<int> categories,
    required void Function(int, int) onSendProgress,
  }) {
    return repository.addFeed(
      video: video,
      image: image,
      description: description,
      categories: categories,
      onSendProgress: onSendProgress,
    );
  }
}
