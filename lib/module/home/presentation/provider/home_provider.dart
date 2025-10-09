import 'package:flutter/material.dart';
import 'package:noviindus/module/home/domain/entities/home_post_entity.dart';
import 'package:noviindus/module/home/domain/usecases/get_home_posts_usecase.dart';
import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart';
import '../../data/models/home_post_model.dart';

class HomeProvider extends ChangeNotifier {
  final GetHomePostsUseCase getPostsUseCase;
  String getRelativeTime(String isoString) {
    final dateTime = DateTime.parse(isoString).toLocal();
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays > 1) {
      return '${difference.inDays} days ago';
    } else if (difference.inDays == 1) {
      return '1 day ago';
    } else if (difference.inHours > 1) {
      return '${difference.inHours} hours ago';
    } else if (difference.inHours == 1) {
      return '1 hour ago';
    } else if (difference.inMinutes > 1) {
      return '${difference.inMinutes} minutes ago';
    } else if (difference.inMinutes == 1) {
      return '1 minute ago';
    } else {
      return 'just now';
    }
  }

  List<HomePostEntity> posts = [];
  bool isLoading = false;
  String? errorMessage;

  // Playback control maps (indexed by post index)
  final Map<int, VideoPlayerController> _videoControllers = {};
  final Map<int, ChewieController> _chewieControllers = {};

  // Tracking playing and loading status
  final Set<int> _playingIndices = {};
  final Set<int> _loadingIndices = {};

  HomeProvider({required this.getPostsUseCase});

  Future<void> loadPosts() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      posts = await getPostsUseCase.execute();
    } catch (e) {
      errorMessage = e.toString();
    }

    isLoading = false;
    notifyListeners();
  }

  bool isLoadingVideo(int index) => _loadingIndices.contains(index);

  bool isPlaying(int index) => _playingIndices.contains(index);

  ChewieController? getChewieController(int index) => _chewieControllers[index];

  Future<void> initializeVideo(int index) async {
    if (!_loadingIndices.contains(index)) {
      _loadingIndices.add(index);
      notifyListeners();

      final videoUrl = posts[index].video;
      final videoController = VideoPlayerController.network(videoUrl);
      await videoController.initialize();

      final chewieController = ChewieController(
        videoPlayerController: videoController,
        autoPlay: true,
        looping: false,
      );

      _videoControllers[index] = videoController;
      _chewieControllers[index] = chewieController;

      _loadingIndices.remove(index);
      _playingIndices.add(index);
      notifyListeners();

      videoController.addListener(() {
        if (!videoController.value.isPlaying &&
            videoController.value.position >= videoController.value.duration) {
          stopVideo(index);
        }
      });
    }
  }

  void stopVideo(int index) {
    if (_playingIndices.contains(index)) {
      _playingIndices.remove(index);
      _chewieControllers[index]?.dispose();
      _videoControllers[index]?.dispose();
      _chewieControllers.remove(index);
      _videoControllers.remove(index);
      notifyListeners();
    }
  }

  @override
  void dispose() {
    for (var c in _chewieControllers.values) {
      c.dispose();
    }
    for (var c in _videoControllers.values) {
      c.dispose();
    }
    super.dispose();
  }
}
