import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';

/// يلف أي هيكل ويعطيه حركة نبض خفيفة (controller واحد للهيكل كله).
class SkeletonLoader extends StatefulWidget {
  const SkeletonLoader({super.key, required this.child});

  final Widget child;

  @override
  State<SkeletonLoader> createState() => _SkeletonLoaderState();
}

class _SkeletonLoaderState extends State<SkeletonLoader>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  )..repeat(reverse: true);

  late final Animation<double> _opacity =
  Tween<double>(begin: 0.45, end: 1).animate(
    CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      FadeTransition(opacity: _opacity, child: widget.child);
}

/// مستطيل أو دايرة رمادية.
class SkeletonBox extends StatelessWidget {
  const SkeletonBox({
    super.key,
    this.width,
    this.height,
    this.radius,
    this.circle = false,
  });

  final double? width;
  final double? height;
  final double? radius;
  final bool circle;

  @override
  Widget build(BuildContext context) {
    final h = height ?? 14.h;
    return Container(
      width: circle ? h : width,
      height: h,
      decoration: BoxDecoration(
        color: AppColors.of(context).skeleton,
        shape: circle ? BoxShape.circle : BoxShape.rectangle,
        borderRadius: circle ? null : BorderRadius.circular(radius ?? 10.r),
      ),
    );
  }
}

/// قائمة كروت (صورة دايرية + سطرين): مناسبة لشاشات القوائم.
class ListSkeleton extends StatelessWidget {
  const ListSkeleton({super.key, this.count = 5});

  final int count;

  @override
  Widget build(BuildContext context) {
    return SkeletonLoader(
      child: SingleChildScrollView(
        child: Column(
          children: [
            for (var i = 0; i < count; i++)
              Padding(
                padding: EdgeInsets.only(bottom: 14.h),
                child: Container(
                  padding: EdgeInsets.all(12.r),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16.r),
                    border: Border.all(color: AppColors.of(context).border),
                  ),
                  child: Row(
                    children: [
                      SkeletonBox(height: 64.r, circle: true),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SkeletonBox(width: 160.w, height: 14.h),
                            SizedBox(height: 10.h),
                            SkeletonBox(width: 100.w, height: 12.h),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class BookGridSkeleton extends StatelessWidget {
  const BookGridSkeleton({super.key, this.count = 6});

  final int count;

  @override
  Widget build(BuildContext context) {
    return SkeletonLoader(
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 24.h),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 16.h,
          crossAxisSpacing: 14.w,
          mainAxisExtent: 236.h,
        ),
        itemCount: count,
        itemBuilder: (context, index) {
          return Container(
            padding: EdgeInsets.all(8.r),
            decoration: BoxDecoration(
              color: AppColors.of(context).card,
              borderRadius: BorderRadius.circular(22.r),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: SkeletonBox(height: double.infinity, radius: 18.r)),
                SizedBox(height: 8.h),
                SkeletonBox(width: 110.w, height: 14.h),
                SizedBox(height: 6.h),
                SkeletonBox(width: 70.w, height: 12.h),
                SizedBox(height: 8.h),
                Row(
                  children: [
                    SkeletonBox(width: 60.w, height: 14.h),
                    Spacer(),
                    SkeletonBox(width: 40.w, height: 12.h),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}