import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:lottie/lottie.dart';
import 'package:noviindus/core/colors/colors.dart';
import 'package:noviindus/module/add_feed/presentation/provider/add_feed_provider.dart';
import 'package:noviindus/module/category_list/presentation/provider/category_provider.dart';
import 'package:provider/provider.dart';
import 'package:video_player/video_player.dart';

class AddFeedScreen extends StatefulWidget {
  const AddFeedScreen({super.key});

  @override
  State<AddFeedScreen> createState() => _AddFeedScreenState();
}

class _AddFeedScreenState extends State<AddFeedScreen> {
  late AddFeedProvider addFeedProvider;
  late CategoryProvider categoryProvider;

  @override
  void initState() {
    super.initState();
    // Get the provider instance early
    WidgetsBinding.instance.addPostFrameCallback((_) {
      addFeedProvider = Provider.of<AddFeedProvider>(context, listen: false);
      categoryProvider = Provider.of<CategoryProvider>(context, listen: false);
    });
  }

  @override
  void dispose() {
    // Pause and clear media when screen is disposed
    addFeedProvider.clearMedia();
    categoryProvider.clearSelection();
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final ModalRoute? route = ModalRoute.of(context);

    if (route != null) {
      route.addScopedWillPopCallback(() async {
        // Use mounted to check if widget is still in tree
        if (mounted) {
          final provider = Provider.of<AddFeedProvider>(context, listen: false);
          await provider.videoPlayerController?.pause();
          await provider.videoPlayerController?.seekTo(Duration.zero);
        }
        return true; // allow pop
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CategoryProvider>(context);
    final addFeedProvider = Provider.of<AddFeedProvider>(context);

    return WillPopScope(
      onWillPop: () async {
        // Ensure cleanup happens before navigation
        await addFeedProvider.videoPlayerController?.pause();
        return true;
      },
      child: Scaffold(
        backgroundColor: Colors.black,
        body: SafeArea(
          child: Stack(
            children: [
              SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 18.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Gap(50.h),
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: Container(
                            height: 26.h,
                            width: 26.w,
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.white),
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Icon(
                                Icons.arrow_back_ios_rounded,
                                size: 15.sp,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                        Gap(20.w),
                        Text(
                          "Add Feeds",
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),
                        Spacer(),
                        GestureDetector(
                          onTap: () {
                            addFeedProvider.submitFeed(
                              video: File(
                                addFeedProvider.selectedVideo?.path ?? "",
                              ),
                              image: File(
                                addFeedProvider.selectedThumbnail?.path ?? "",
                              ),
                              description: addFeedProvider.descController.text,
                              categories: categoryProvider.selectedCategoryIds
                                  .toList(),
                              onSendProgress: (sent, total) {
                                addFeedProvider.uploadProgress = sent / total;
                                addFeedProvider.notifyListeners();
                              },
                              context: context,
                            );
                          },

                          child: Container(
                            padding: EdgeInsets.symmetric(
                              vertical: 10.h,
                              horizontal: 18.w,
                            ),
                            decoration: BoxDecoration(
                              border: Border.all(color: kRed.withOpacity(0.4)),
                              color: kRed.withOpacity(0.06),
                              borderRadius: BorderRadius.circular(18.r),
                            ),
                            child: Text(
                              "Share Post",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 13.sp,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Gap(32.h),
                    // Select Video widget
                    GestureDetector(
                      onTap: () => addFeedProvider.selectVideo(),
                      child: DottedBorder(
                        color: Colors.white24,
                        strokeWidth: 1.5,
                        dashPattern: [6, 4],
                        borderType: BorderType.RRect,
                        radius: Radius.circular(12.r),
                        child: Container(
                          height: 273.h,
                          decoration: BoxDecoration(
                            color: kBlack,
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: addFeedProvider.selectedVideo == null
                              ? Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image.asset(
                                        "assets/images/fromGallery.png",
                                        height: 52.h,
                                        width: 52.w,
                                      ),
                                      SizedBox(height: 26.h),
                                      Text(
                                        'Select a video from Gallery',
                                        style: TextStyle(
                                          color: Colors.white70,
                                          fontSize: 15.sp,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              : AspectRatio(
                                  aspectRatio:
                                      addFeedProvider
                                          .videoPlayerController
                                          ?.value
                                          .aspectRatio ??
                                      16 / 9,
                                  child: VideoPlayer(
                                    addFeedProvider.videoPlayerController!,
                                  ),
                                ),
                        ),
                      ),
                    ),
                    SizedBox(height: 38.h),
                    // Add thumbnail widget
                    GestureDetector(
                      onTap: () => addFeedProvider.selectThumbnail(),
                      child: DottedBorder(
                        color: Colors.white24,
                        strokeWidth: 1.5,
                        dashPattern: [6, 4],
                        borderType: BorderType.RRect,
                        radius: Radius.circular(12.r),
                        child: Container(
                          height: 128.h,
                          decoration: BoxDecoration(
                            color: kBlack,
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: addFeedProvider.selectedThumbnail == null
                              ? Center(
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image.asset(
                                        "assets/images/thumbnail.png",
                                        height: 23.h,
                                        width: 32.w,
                                      ),
                                      SizedBox(width: 50.w),
                                      Text(
                                        'Add a Thumbnail',
                                        style: TextStyle(
                                          color: Colors.white70,
                                          fontSize: 15.sp,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              : ClipRRect(
                                  borderRadius: BorderRadius.circular(12.r),
                                  child: Image.file(
                                    File(
                                      addFeedProvider.selectedThumbnail!.path,
                                    ),
                                    fit: BoxFit.cover,
                                    width: double.infinity,
                                    height: double.infinity,
                                  ),
                                ),
                        ),
                      ),
                    ),
                    SizedBox(height: 31.h),
                    // Add description
                    Text(
                      "Add Description",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                        fontSize: 14.sp,
                      ),
                    ),
                    SizedBox(height: 10.h),
                    TextField(
                      controller: addFeedProvider.descController,
                      maxLines: 4,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w400,
                      ),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white12,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10.r),
                          borderSide: BorderSide(
                            width: 0.5.w,
                            color: Colors.white,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10.r),
                          borderSide: BorderSide(
                            width: 0.5.w,
                            color: Colors.white,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10.r),
                          borderSide: BorderSide(
                            color: Colors.white.withOpacity(0.5),
                            width: 0.5.w,
                          ),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10.r),
                          borderSide: BorderSide(
                            width: 0.5.w,
                            color: Colors.white,
                          ),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10.r),
                          borderSide: BorderSide(
                            width: 0.5.w,
                            color: Colors.white,
                          ),
                        ),
                        hintText: 'Enter description...',
                        hintStyle: TextStyle(color: Colors.white54),
                      ),
                    ),
                    SizedBox(height: 18.h),
                    // Categories Project Section
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Categories This Project",
                          style: TextStyle(color: Colors.white),
                        ),
                        TextButton(
                          onPressed: provider.toggleShowAllCategories,
                          child: Row(
                            children: [
                              Text(
                                provider.showAllCategories
                                    ? "Show Less"
                                    : "View All",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 10.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Gap(10.w),
                              Container(
                                height: 20.h,
                                width: 20.w,
                                decoration: BoxDecoration(
                                  border: Border.all(color: Colors.white),
                                  shape: BoxShape.circle,
                                ),
                                child: Center(
                                  child: Icon(
                                    Icons.arrow_right_rounded,
                                    size: 15.sp,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Gap(13.h),
                    Wrap(
                      spacing: 18.w,
                      runSpacing: 12.w,
                      children: provider.categoriesToShow.map((cat) {
                        final selected = provider.isSelected(cat.id);
                        return GestureDetector(
                          onTap: () => provider.toggleCategory(cat.id),
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 22,
                              vertical: 12,
                            ),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Colors.red.withOpacity(0.4),
                                width: 1.2.w,
                              ),
                              borderRadius: BorderRadius.circular(24),
                              color: selected
                                  ? Colors.red.withOpacity(0.1)
                                  : Colors.transparent,
                            ),
                            child: Text(
                              cat.title,
                              style: TextStyle(
                                color: selected ? Colors.red : Colors.white,
                                fontSize: 10.sp,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
              if (addFeedProvider.isLoading)
                Positioned.fill(
                  child: Container(
                    color: Colors.transparent,
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Padding(
                            padding: EdgeInsetsGeometry.symmetric(
                              horizontal: 30.w,
                            ),
                            child: LinearProgressIndicator(
                              value: addFeedProvider.uploadProgress,
                              minHeight: 8.h,
                              backgroundColor: Colors.grey[300],
                              valueColor: AlwaysStoppedAnimation<Color>(kRed),
                            ),
                          ),
                          Lottie.asset(
                            'assets/lottie/plane.json', // Your downloaded lottie json file path
                            width: 500.w,
                            height: 500.h,
                            fit: BoxFit.contain,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
