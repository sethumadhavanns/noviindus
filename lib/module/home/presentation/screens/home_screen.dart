import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:noviindus/core/colors/colors.dart';
import 'package:noviindus/core/widgets/common_feed_widgest.dart';
import 'package:noviindus/core/widgets/shimmer_widget.dart';
import 'package:noviindus/module/add_feed/presentation/screens/add_feed_screen.dart';
import 'package:noviindus/module/category_list/presentation/provider/category_provider.dart';
import 'package:noviindus/module/category_list/presentation/widgets/category_selector.dart';
import 'package:noviindus/module/my_feed/presentation/screens/my_feed_screen.dart';
import 'package:provider/provider.dart';

import '../provider/home_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // Load data only once after the first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final homeProvider = Provider.of<HomeProvider>(context, listen: false);
      final categoryProvider = Provider.of<CategoryProvider>(
        context,
        listen: false,
      );

      if (homeProvider.posts.isEmpty && !homeProvider.isLoading) {
        homeProvider.loadPosts();
      }
      if (categoryProvider.categories.isEmpty && !categoryProvider.isLoading) {
        categoryProvider.loadCategories();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<HomeProvider>(context);
    final categoryProvider = Provider.of<CategoryProvider>(context);

    return Scaffold(
      floatingActionButton: Padding(
        padding: EdgeInsets.only(bottom: 50.h, right: 25.w),
        child: FloatingActionButton(
          shape: CircleBorder(), // ensures circle shape explicitly
          backgroundColor: Colors.red, // Red circle background
          onPressed: () {
            Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (_) => AddFeedScreen()));
          },
          child: Icon(
            size: 40.sp,
            Icons.add,
            color: Colors.white, // White add icon
          ),
        ),
      ),

      backgroundColor: blackBackground,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              color: Colors.white.withOpacity(0.03),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 18.w),
                child: Column(
                  children: [
                    Gap(15.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Hello Maria",
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                            Gap(12.h),
                            Text(
                              "Welcome back to Section",
                              style: TextStyle(
                                color: text2,
                                fontWeight: FontWeight.w400,
                                fontSize: 12.sp,
                              ),
                            ),
                          ],
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => MyFeedScreen(),
                              ),
                            );
                          },
                          child: Image.asset(
                            "assets/images/profile.png",
                            height: 48.h,
                            width: 48.w,
                          ),
                        ),
                      ],
                    ),
                    Gap(32.h),
                    CategorySelector(), // This will now use loaded categories without re-fetching
                    Gap(15.h),
                  ],
                ),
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
                  : provider.errorMessage != null
                  ? Center(
                      child: Text(
                        provider.errorMessage!,
                        style: TextStyle(color: Colors.white, fontSize: 14.sp),
                      ),
                    )
                  : ListView.builder(
                      itemCount: provider.posts.length,
                      itemBuilder: (_, index) {
                        final post = provider.posts[index];
                        return CommonFeedWidget(
                          index: index,
                          post: post,
                          provider: provider,
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
