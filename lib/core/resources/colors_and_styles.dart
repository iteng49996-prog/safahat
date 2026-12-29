import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

///..............Colors....................

// Primary:
const Color appPrimaryColor600 = Color(0xFF3A33B5);
const Color appPrimaryColor500 = Color(0xFF5A52D5);
const Color appPrimaryColorShadow = Color(0xFF242A6B);
const Color appPrimaryBorderColor = Color.fromRGBO(219, 219, 219, 1);

 const Color top = Color(0xFFEFEDFB);
 const Color bottom = Color(0xFFE4F5F1);
 const Color green = Color(0xFF1E9E6A);

// Secondary:
const Color appSecondaryColor600 = Color(0xFFE8603C);
const Color appSecondaryColor500 = Color(0xFFFF7F5C);
const Color appSecondaryColor400 = Color(0xFFFF9E85);
const Color appSecondaryColor100 = Color(0xFFFFE1D9);

// Accent
const Color appAccentColor = Color(0xFFFFC857);
const Color appNavyColor = Color(0xFF1B1F5A);

const Color iconColor = Color(0xFFB9B5F0);

const Color appBlackColor = Colors.black;
const Color appWhiteColor = Colors.white;


const Color logoPurple = Color(0xFF423687);
const Color splashGradientTop = Color(0xFF3A307D);
const Color splashGradientBottom = Color(0xFF4A3E91);


const Color appBackgroundColor = Color(0xFFF4F2FE);
const Color appFieldBorderColor = Color(0xFFEAE7F8);
const Color appTextGreyColor = Color(0xFF8A8AA3);
const Color appErrorColor = Color(0xFFE5484D);
const Color appErrorFillColor = Color(0xFFFFF5F5);


///...........Text Style........................
TextStyle get primaryButtonTextStyle => GoogleFonts.ibmPlexSansArabic(
  fontWeight: FontWeight.w500,
  fontSize: 20.sp,
  height: 1.4,
  letterSpacing: 0,
  color: Colors.white,
);

TextStyle get mainTextStyle => GoogleFonts.ibmPlexSansArabic(
  fontWeight: FontWeight.w800,
  fontSize: 28.sp,
  height: 1.4,
  letterSpacing: 0,
);

TextStyle get mediumTextStyle => GoogleFonts.ibmPlexSansArabic(
  fontWeight: FontWeight.w400,
  fontSize: 18.sp,
  height: 1.4,
  letterSpacing: 0,
);

TextStyle get smallTextStyle => GoogleFonts.ibmPlexSansArabic(
  fontWeight: FontWeight.w400,
  fontSize: 16.sp,
  height: 1.4,
  letterSpacing: 0,
);

TextStyle hintTextStyle = GoogleFonts.tajawal(color: Colors.grey);

///...........Gradient........................
LinearGradient buildGradient(
    List<Color> colors, {
      Alignment begin = Alignment.topLeft,
      Alignment end = Alignment.bottomRight,
    }) {
  return LinearGradient(begin: begin, end: end, colors: colors);
}

Widget gradientText(String text, List<Color> colors, TextStyle style) {
  return ShaderMask(
    shaderCallback: (bounds) => buildGradient(colors).createShader(bounds),
    child: Text(text, style: style.copyWith(color: Colors.white)),
  );
}

/// ألوان تتغير حسب الوضع (فاتح / داكن).
/// الأسماء حسب الاستخدام مو حسب اللون.
class AppColors {
  final Color background; // خلفية الشاشة
  final Color card; // البطاقات والحقول
  final Color textPrimary; // النص الأساسي
  final Color textGrey; // النص الرمادي
  final Color border; // الحدود والخطوط الفاصلة
  final Color iconBackground; // مربع الأيقونة
  final Color softTop; // تدرج خفيف (أعلى)
  final Color softBottom; // تدرج خفيف (أسفل)
  final Color errorFill; // خلفية حقل الخطأ
  final Color primary; // البنفسجي كنص أو أيقونة
  final Color accentFill; // خلفية العنصر المميز (نصه أبيض)
  final Color outline; // حدود الأزرار المفرغة
  final Color chipBorder; // حدود الشارات
  final Color success; // نص "متوفر"
  final Color successFill; // خلفية شارة "متوفر"
  final Color error; // نص وحدود الخطأ
  final Color errorChipFill; // خلفية شارة "غير متوفر"
  final Color navSelected; // أيقونة ونص التبويب المحدد
  final Color navSelectedFill; // خلفية التبويب المحدد
  final Color disabled; // خلفية الزر المعطل
  final Color onDisabled; // نص الزر المعطل
  final Color skeleton; // هياكل التحميل
  final Color buttonStart; // بداية تدرج الزر الرئيسي
  final Color buttonEnd; // نهاية تدرج الزر الرئيسي
  final Color headerTop; // تدرج الهيدر (أعلى)
  final Color headerBottom; // تدرج الهيدر (أسفل)

  const AppColors({
    required this.background,
    required this.card,
    required this.textPrimary,
    required this.textGrey,
    required this.border,
    required this.iconBackground,
    required this.softTop,
    required this.softBottom,
    required this.errorFill,
    required this.primary,
    required this.accentFill,
    required this.outline,
    required this.chipBorder,
    required this.success,
    required this.successFill,
    required this.error,
    required this.errorChipFill,
    required this.navSelected,
    required this.navSelectedFill,
    required this.disabled,
    required this.onDisabled,
    required this.skeleton,
    required this.buttonStart,
    required this.buttonEnd,
    required this.headerTop,
    required this.headerBottom,
  });

  static const light = AppColors(
    background: appBackgroundColor,
    card: appWhiteColor,
    textPrimary: appNavyColor,
    textGrey: appTextGreyColor,
    border: appFieldBorderColor,
    iconBackground: top,
    softTop: top,
    softBottom: bottom,
    errorFill: appErrorFillColor,
    primary: appPrimaryColor600,
    accentFill: appNavyColor,
    outline: appNavyColor,
    chipBorder: Color(0xFFDADCE6),
    success: green,
    successFill: Color(0xFFE3F6F0),
    error: appErrorColor,
    errorChipFill: Color(0xFFFDE8E8),
    navSelected: appSecondaryColor600,
    navSelectedFill: appSecondaryColor100,
    disabled: Color(0xFFD9DBE3),
    onDisabled: appWhiteColor,
    skeleton: Color(0xFFE0E0E0),
    buttonStart: appNavyColor,
    buttonEnd: appPrimaryColor600,
    headerTop: appNavyColor,
    headerBottom: appPrimaryColor600,
  );

  static const dark = AppColors(
    background: Color(0xFF11132B),
    card: Color(0xFF1C1F3F),
    textPrimary: Color(0xFFF2F3FA),
    textGrey: Color(0xFFA3A6C4),
    border: Color(0xFF2C3058),
    iconBackground: Color(0xFF2A2D52),
    softTop: Color(0xFF1E2048),
    softBottom: Color(0xFF173A36),
    errorFill: Color(0xFF3A1F26),
    primary: Color(0xFF9C97FF),
    accentFill: Color(0xFF5A52D5),
    outline: Color(0xFF4A4F82),
    chipBorder: Color(0xFF3A3F6E),
    success: Color(0xFF4FD1A0),
    successFill: Color(0xFF163A32),
    error: Color(0xFFFF7A7E),
    errorChipFill: Color(0xFF42222B),
    navSelected: appSecondaryColor400,
    navSelectedFill: Color(0xFF42293A),
    disabled: Color(0xFF2C3058),
    onDisabled: Color(0xFFA3A6C4),
    skeleton: Color(0xFF2C3058),
    buttonStart: Color(0xFF4A43C4),
    buttonEnd: Color(0xFF6A63E6),
    headerTop: Color(0xFF1F2259),
    headerBottom: Color(0xFF302B80),
  );


  static AppColors of(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark ? dark : light;
  }
}
