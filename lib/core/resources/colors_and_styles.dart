import 'package:flutter/material.dart';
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

// ألوان خلفية السبلاش، مطابقة للون مربع اللوغو (#423687) بمنتصف التدرج
const Color logoPurple = Color(0xFF423687);
const Color splashGradientTop = Color(0xFF3A307D);
const Color splashGradientBottom = Color(0xFF4A3E91);


const Color appBackgroundColor = Color(0xFFF4F2FE);
const Color appFieldBorderColor = Color(0xFFEAE7F8);
const Color appTextGreyColor = Color(0xFF8A8AA3);
const Color appErrorColor = Color(0xFFE5484D);
const Color appErrorFillColor = Color(0xFFFFF5F5);


///...........Text Style........................
TextStyle primaryButtonTextStyle = GoogleFonts.ibmPlexSansArabic(
  fontWeight: FontWeight.w500,
  fontSize: 20,
  height: 1.4,
  letterSpacing: 0,
  color: Colors.white,
);

TextStyle mainTextStyle = GoogleFonts.ibmPlexSansArabic(
  fontWeight: FontWeight.w800,
  fontSize: 28,
  height: 1.4,
  letterSpacing: 0,
);

TextStyle mediumTextStyle = GoogleFonts.ibmPlexSansArabic(
  fontWeight: FontWeight.w400,
  fontSize: 18,
  height: 1.4,
  letterSpacing: 0,
  color: appBlackColor,
);

TextStyle smallTextStyle = GoogleFonts.ibmPlexSansArabic(
  fontWeight: FontWeight.w400,
  fontSize: 16,
  height: 1.4,
  letterSpacing: 0,
  color: appBlackColor,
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