import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart'; // Add this import if not already (for Gap widget)
import 'package:noviindus/core/widgets/shimmer_widget.dart';
import 'package:provider/provider.dart';

import '../provider/category_provider.dart';

class CategorySelector extends StatelessWidget {
  const CategorySelector({super.key});

  // Base URL for images (adjust if needed)
  static const String baseUrl = 'https://frijo.noviindus.in';

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CategoryProvider>(context);
    // log('CategorySelector build() called. isLoading: ${provider.isLoading}, categories length: ${provider.categories.length}, error: ${provider.error ?? 'none'}');

    if (provider.isLoading) {
      log('Showing shimmers (loading state)');
      return SizedBox(
        height: 38.h,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: 3,
          itemBuilder: (_, index) => Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: ShimmerWidget(
              height: 38.h,
              width:
                  110.w, // Increased width slightly to account for image + text
            ),
          ),
        ),
      );
    }

    if (provider.categories.isEmpty) {
      log('Categories empty - showing empty state');
      return SizedBox(
        height: 38.h,
        child: Center(child: Text('No categories available')),
      );
    }

    // if (provider.error != null) {
    //   log('Error state: ${provider.error}');
    //   return SizedBox(
    //     height: 38.h,
    //     child: Center(
    //       child: Text(
    //         'Error: ${provider.error}',
    //         style: TextStyle(color: Colors.red, fontSize: 12.sp),
    //       ),
    //     ),
    //   );
    // }

    log('Rendering ${provider.categories.length} categories');
    return SizedBox(
      height: 38.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: provider.categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final cat = provider.categories[index];
          final selected = provider.selectedIndex == index;
          log('Building category at index $index: ${cat.toString()}');

          // Full image URL
          // final imageUrl = cat.image.isNotEmpty ? '$baseUrl${cat.image}' : null;
          final imageUrl = cat.image.isNotEmpty ? '$baseUrl${cat.image}' : null;
          return GestureDetector(
            onTap: () => provider.selectIndex(index),
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 8,
              ), // Adjusted padding for image space
              decoration: BoxDecoration(
                color: selected ? const Color(0xFF3A1313) : Colors.transparent,
                border: Border.all(
                  color: selected ? const Color(0xFF3A1313) : Colors.white30,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min, // Shrink to fit content
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Image (with placeholder on error)
                  // Full image URL (unchanged)

                  // Inside the Row:
                  if (imageUrl != null)
                    Container(
                      width: 20.w,
                      height: 20.h,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle, // Keep for circular container
                        // Removed: borderRadius: BorderRadius.circular(10.r), // This was the conflict!
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(
                          10.r,
                        ), // Keep this: clips image to circle
                        child: Image.network(
                          imageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            // Placeholder on error (unchanged, already consistent)
                            return Container(
                              width: 20.w,
                              height: 20.h,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.3),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.category,
                                size: 12.sp,
                                color: Colors.white,
                              ),
                            );
                          },
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return Container(
                              width: 20.w,
                              height: 20.h,
                              color: Colors.white.withOpacity(
                                0.1,
                              ), // Subtle shimmer-like
                              child: const Center(
                                child: CircularProgressIndicator(
                                  strokeWidth: 1,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    )
                  else
                    // No image: show placeholder icon (unchanged)
                    Container(
                      width: 20.w,
                      height: 20.h,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.3),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.category,
                        size: 12.sp,
                        color: Colors.white,
                      ),
                    ),
                  Gap(4.w), // Small gap between image and text
                  // Text
                  Text(
                    cat.title,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: selected ? Colors.white : Colors.white,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
