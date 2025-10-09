import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
import 'package:noviindus/module/add_feed/domain/usecases/add_feed_usecase.dart';
import 'package:video_player/video_player.dart';

class AddFeedProvider with ChangeNotifier {
  bool isLoading = false;
  final AddFeedUseCase addFeedUseCase;

  AddFeedProvider({required this.addFeedUseCase});
  XFile? selectedVideo;
  double uploadProgress = 0.0;

  VideoPlayerController? videoPlayerController;
  XFile? selectedThumbnail;
  TextEditingController descController = TextEditingController();

  final ImagePicker _picker = ImagePicker();

  Future<void> submitFeed({
    required File video,
    required File image,
    required String description,
    required List<int> categories,
    required void Function(int, int) onSendProgress,
    required BuildContext context,
  }) async {
    if (video.path.isEmpty ||
        image.path.isEmpty ||
        description.isEmpty ||
        categories.isEmpty ||
        selectedVideo == null ||
        selectedThumbnail == null) {
      Fluttertoast.showToast(
        msg: "All Fields are required",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.CENTER,
        backgroundColor: Colors.red,
        textColor: Colors.white,
        fontSize: 16.0.sp,
      );
      return;
    }

    isLoading = true;
    notifyListeners();

    try {
      final success = await addFeedUseCase.call(
        video: video,
        image: image,
        description: description,
        categories: categories,
        onSendProgress: onSendProgress,
      );

      if (success) {
        Fluttertoast.showToast(
          msg: "Feed Added Successfully",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.CENTER,
          backgroundColor: Colors.green,
          textColor: Colors.white,
          fontSize: 16.0.sp,
        );
        Navigator.of(context).pop(); // or go to home screen
      } else {
        Fluttertoast.showToast(msg: 'Failed to add feed');
      }
    } catch (e) {
      log(e.toString());
      Fluttertoast.showToast(msg: 'Failed to add feed: $e');
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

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

  void clearMedia() {
    // Pause video first
    isLoading = false;
    videoPlayerController?.pause();
    descController.clear();

    // Seek to beginning
    videoPlayerController?.seekTo(Duration.zero);

    // Dispose the controller
    videoPlayerController?.dispose();

    // Clear all references
    selectedVideo = null;
    selectedThumbnail = null;
    videoPlayerController = null;

    // notifyListeners();
  }

  @override
  void dispose() {
    // Final cleanup when provider is disposed
    videoPlayerController?.pause();
    videoPlayerController?.dispose();
    super.dispose();
  }
}
