import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';

class AddFeedProvider with ChangeNotifier {
  // This will hold selected category ids or titles
  XFile? selectedVideo;
  VideoPlayerController? videoPlayerController;
  XFile? selectedThumbnail;

  final ImagePicker _picker = ImagePicker();

  Future<void> selectVideo() async {
    final pickedFile = await _picker.pickVideo(
      source: ImageSource.gallery,
      maxDuration: Duration(minutes: 5),
    );

    if (pickedFile != null) {
      if (!pickedFile.path.endsWith('.mp4')) {
        // Show error, only mp4 allowed
        return;
      }
      selectedVideo = pickedFile;

      // Initialize video controller
      videoPlayerController?.dispose();
      videoPlayerController = VideoPlayerController.file(File(pickedFile.path));
      await videoPlayerController!.initialize();
      videoPlayerController!.setLooping(true);
      videoPlayerController!.play();

      notifyListeners();
    }
  }

  Future<void> selectThumbnail() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      selectedThumbnail = pickedFile;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    videoPlayerController?.dispose();
    super.dispose();
  }
}
