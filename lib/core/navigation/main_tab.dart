import 'package:flutter/foundation.dart';

/// تبويب الصفحة الرئيسية الحالي: 0 الرئيسية، 1 المفضلة، 2 طلباتي، 3 حسابي.
/// أي شاشة تقدر تغيّره (مثلاً زر "عرض طلباتي") بدون ما تعرف الـ layout.
final ValueNotifier<int> mainTabIndex = ValueNotifier<int>(0);
