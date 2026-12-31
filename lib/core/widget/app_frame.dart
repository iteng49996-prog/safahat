import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// بيحدّد عرض التطبيق على الشاشات العريضة (المتصفح) وبيوسّطه
class AppFrame extends StatefulWidget {
  const AppFrame({super.key, required this.child});

  static const double maxWidth = 430;

  final Widget child;

  @override
  State<AppFrame> createState() => _AppFrameState();
}

class _AppFrameState extends State<AppFrame> {
  MediaQueryData? _data;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final full = MediaQuery.of(context);
    final data = full.copyWith(
      size: Size(min(full.size.width, AppFrame.maxWidth), full.size.height),
    );
    final resized = _data != null && _data!.size != data.size;
    _data = data;

    // القياسات (.w .h .sp) لازم تنحسب على العرض المحدود مو عرض المتصفح
    ScreenUtil.configure(
      data: data,
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: false,
      fontSizeResolver: FontSizeResolvers.width,
    );

    if (resized) {
      void rebuild(Element element) {
        element.markNeedsBuild();
        element.visitChildren(rebuild);
      }

      (context as Element).visitChildren(rebuild);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: const Color(0xFF2B2B2B),
      child: Center(
        child: SizedBox(
          width: _data!.size.width,
          height: double.infinity,
          child: ClipRect(
            child: MediaQuery(data: _data!, child: widget.child),
          ),
        ),
      ),
    );
  }
}
