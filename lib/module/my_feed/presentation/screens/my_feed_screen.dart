import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:noviindus/core/colors/colors.dart';
import 'package:noviindus/core/widgets/common_my_feed.dart';
import 'package:noviindus/core/widgets/shimmer_widget.dart';
import 'package:noviindus/module/my_feed/presentation/provider/my_feed_provider.dart';
import 'package:provider/provider.dart';

class MyFeedScreen extends StatefulWidget {
  const MyFeedScreen({super.key});

  @override
  State<MyFeedScreen> createState() => _MyFeedScreenState();
}

class _MyFeedScreenState extends State<MyFeedScreen> {
  @override
  void initState() {
    super.initState();
    // Load feeds on init
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<MyFeedProvider>(context, listen: false).loadFeeds();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<MyFeedProvider>(context);
    return Scaffold(
      backgroundColor: blackBackground,
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 18.w),
            child: Column(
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
                      "My Feeds",
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Gap(20.h),
          Expanded(
            child: provider.isLoading
                ? ListView.builder(
                    itemCount: 3,
                    itemBuilder: (_, __) =>
                        ShimmerWidget(height: 300.h, width: double.infinity),
                  )
                : provider.error != null
                ? Center(
                    child: Text(
                      provider.error!,
                      style: TextStyle(color: Colors.white, fontSize: 14.sp),
                    ),
                  )
                : ListView.builder(
                    itemCount: provider.feeds.length,
                    itemBuilder: (_, index) {
                      final feed = provider.feeds[index];
                      return CommonMyFeedWidget(
                        index: index,
                        post: feed,
                        provider: provider,
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
