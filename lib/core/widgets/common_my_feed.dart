import 'dart:developer';

import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:noviindus/core/colors/colors.dart';
import 'package:noviindus/module/home/domain/entities/home_post_entity.dart';
import 'package:noviindus/module/home/presentation/provider/home_provider.dart';
import 'package:noviindus/module/my_feed/domain/entities/my_feed_entity.dart';
import 'package:noviindus/module/my_feed/presentation/provider/my_feed_provider.dart';

class CommonMyFeedWidget extends StatelessWidget {
  final int index;
  final MyFeedEntity post;
  final MyFeedProvider provider;

  const CommonMyFeedWidget({
    super.key,
    required this.index,
    required this.post,
    required this.provider,
  });

  @override
  Widget build(BuildContext context) {
    final isPlaying = provider.isPlaying(index);
    final isLoadingVideo = provider.isLoadingVideo(index);
    final chewieController = provider.getChewieController(index);
    log(post.user.image.toString());
    return Card(
      color: Colors.white.withOpacity(0.05),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      // your UI here same as before
      child: Column(
        children: [
          Row(
            children: [
              Padding(
                padding: EdgeInsets.only(left: 10.w, top: 10.h, bottom: 10.h),
                child: Column(
                  children: [
                    post.user.image == null || post.user.image!.isEmpty
                        ? CircleAvatar(
                            radius: 20.r,
                            backgroundColor: Colors.grey[800],
                            child: Icon(
                              Icons.person,
                              color: Colors.white,
                              size: 24.r,
                            ),
                          )
                        : Image.network(
                            post.user.image!,
                            height: 40.h,
                            width: 40.w,
                            fit: BoxFit.cover,
                          ),

                    // Text(),
                  ],
                ),
              ),
              Gap(10.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    post.user.name.toString(),
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                      fontSize: 13.sp,
                    ),
                  ),
                  Gap(5.h),
                  Text(
                    provider.getRelativeTime(post.createdAt),
                    style: TextStyle(
                      color: text3,
                      fontWeight: FontWeight.w400,
                      fontSize: 10.sp,
                    ),
                  ),
                ],
              ),
            ],
          ),
          // User Info
          //...
          GestureDetector(
            onTap: () {
              if (!isPlaying && !isLoadingVideo) {
                provider.initializeVideo(index);
              }
            },
            child: Stack(
              alignment: Alignment.center,
              children: [
                isPlaying && chewieController != null
                    ? ConstrainedBox(
                        constraints: BoxConstraints(
                          maxHeight: 450.h,
                          maxWidth: double.infinity,
                        ),
                        child: AspectRatio(
                          aspectRatio: chewieController
                              .videoPlayerController
                              .value
                              .aspectRatio,
                          child: Chewie(controller: chewieController),
                        ),
                      )
                    : Image.network(
                        post.image,
                        height: 200,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                if (isLoadingVideo)
                  const Center(child: CircularProgressIndicator())
                else if (!isPlaying)
                  const CircleAvatar(
                    backgroundColor: Colors.white70,
                    radius: 28,
                    child: Icon(
                      Icons.play_arrow,
                      color: Colors.black87,
                      size: 36,
                    ),
                  ),
              ],
            ),
          ),
          Gap(20.h),

          Padding(
            padding: const EdgeInsets.all(0),
            child: Text(
              post.description,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w400,
                color: text3,
              ),
            ),
          ),
          Gap(20.h),
        ],
      ),
    );
  }
}
