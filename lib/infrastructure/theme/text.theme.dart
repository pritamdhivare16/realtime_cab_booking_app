import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// EXTRA LIGHT
TextStyle extraLightTextStyle({
  required double fontSize,
  required Color color,
  double? height,
}) {
  return TextStyle(
    fontFamily: 'Inter',
    fontSize: fontSize,
    color: color,
    fontWeight: FontWeight.w200,
    height: height,
  );
}

/// LIGHT
TextStyle lightTextStyle({
  required double fontSize,
  required Color color,
  double? height,
}) {
  return TextStyle(
    fontFamily: 'Inter',
    fontSize: fontSize,
    color: color,
    fontWeight: FontWeight.w300,
    height: height,
  );
}

/// REGULAR
TextStyle regularTextStyle({
  required double fontSize,
  required Color color,
  TextDecoration? decoration,
  Color? decorationColor,
  double? height,
  double? decorationThickness,
}) {
  return TextStyle(
    fontFamily: 'Inter',
    fontSize: fontSize,
    color: color,
    fontWeight: FontWeight.w400,
    height: height,
    decoration: decoration,
    decorationColor: decorationColor,
    decorationThickness: decorationThickness,
  );
}

TextStyle regularTextStyle1({
  required double fontSize,
  required Color color,
  double? height,
  String? fontfamily,
  TextDecoration? decoration,
}) {
  return TextStyle(
    fontFamily: fontfamily ?? 'Inter',
    fontSize: fontSize,
    color: color,
    fontWeight: FontWeight.w400,
    decoration: decoration,
    height: height,
  );
}

/// MEDIUM
TextStyle mediumTextStyle({
  required double fontSize,
  required Color color,
  double? height,
  TextDecoration? decoration,
  Color? decorationColor,
  double? decorationThickness,
}) {
  return TextStyle(
    fontFamily: 'Inter',
    fontSize: fontSize,
    color: color,
    fontWeight: FontWeight.w500,
    height: height,
    decoration: decoration,
    decorationColor: decorationColor,
    decorationThickness: decorationThickness,
  );
}

TextStyle mediumTextStyle1({
  required double fontSize,
  required Color color,
  double? height,
  required String fontfamily,
}) {
  return TextStyle(
    fontFamily: fontfamily,
    fontSize: fontSize,
    color: color,
    fontWeight: FontWeight.w500,
    height: height,
  );
}

/// SEMI BOLD
TextStyle semiBoldTextStyle({
  required double fontSize,
  required Color color,
  double? height,
}) {
  return TextStyle(
    fontFamily: 'Inter',
    fontSize: fontSize,
    color: color,
    fontWeight: FontWeight.w600,
    height: height,
  );
}

/// BOLD
TextStyle boldTextStyle({
  required double fontSize,
  required Color color,
  double? height,
  TextDecoration? decoration,
  Color? decorationColor,
  double? decorationThickness,
}) {
  return TextStyle(
    fontFamily: 'Inter',
    fontSize: fontSize,
    color: color,
    fontWeight: FontWeight.w700,
    height: height,
    decoration: decoration,
    decorationColor: decorationColor,
    decorationThickness: decorationThickness,
  );
}

TextStyle boldTextStyle1({
  required double fontSize,
  required Color color,
  double? height,
  required String fontfamily,
}) {
  return TextStyle(
    fontFamily: fontfamily,
    fontSize: fontSize,
    color: color,
    fontWeight: FontWeight.w700,
    height: height,
  );
}

/// EXTRA BOLD
TextStyle extraBoldTextStyle({
  required double fontSize,
  required Color color,
  double? height,
}) {
  return TextStyle(
    fontFamily: 'Inter',
    fontSize: fontSize,
    color: color,
    fontWeight: FontWeight.w800,
    height: height,
  );
}

/// BOLD UNDERLINE
TextStyle boldTextStyleUnderline({
  required double fontSize,
  required Color color,
  double? height,
  required Color underlineColor,
}) {
  return TextStyle(
    fontFamily: 'Inter',
    fontSize: fontSize,
    color: color,
    fontWeight: FontWeight.w700,
    height: height,
    decoration: TextDecoration.underline,
    decorationColor: underlineColor,
  );
}

/// MEDIUM UNDERLINE
TextStyle mediumTextStyleUnderline({
  required double fontSize,
  required Color color,
  double? height,
  required Color underlineColor,
}) {
  return TextStyle(
    fontFamily: 'Inter',
    fontSize: fontSize,
    color: color,
    fontWeight: FontWeight.w600,
    height: height,
    decoration: TextDecoration.underline,
    decorationColor: underlineColor,
  );
}

//manrope
TextStyle regularManropeTextStyle({
  required double fontSize,
  required Color color,
  TextDecoration? decoration,
  Color? decorationColor,
  double? height,
  double? decorationThickness,
}) {
  return TextStyle(
    fontFamily: 'manrope',
    fontSize: fontSize,
    color: color,
    fontWeight: FontWeight.w400,
    height: height,
    decoration: decoration,
    decorationColor: decorationColor,
    decorationThickness: decorationThickness,
  );
}

TextStyle mediumManropeTextStyle({
  required double fontSize,
  required Color color,
  double? height,
  TextDecoration? decoration,
  Color? decorationColor,
  double? decorationThickness,
}) {
  return TextStyle(
    fontFamily: 'manrope',
    fontSize: fontSize,
    color: color,
    fontWeight: FontWeight.w500,
    height: height,
    decoration: decoration,
    decorationColor: decorationColor,
    decorationThickness: decorationThickness,
  );
}

TextStyle semiBoldManropeTextStyle({
  required double fontSize,
  required Color color,
  double? height,
}) {
  return TextStyle(
    fontFamily: 'manrope',
    fontSize: fontSize,
    color: color,
    fontWeight: FontWeight.w600,
    height: height,
  );
}

TextStyle boldManropeTextStyle({
  required double fontSize,
  required Color color,
  double? height,
  TextDecoration? decoration,
  Color? decorationColor,
  double? decorationThickness,
}) {
  return TextStyle(
    fontFamily: 'manrope',
    fontSize: fontSize,
    color: color,
    fontWeight: FontWeight.w700,
    height: height,
    decoration: decoration,
    decorationColor: decorationColor,
    decorationThickness: decorationThickness,
  );
}

TextStyle extraboldManropeTextStyle({
  required double fontSize,
  required Color color,
  double? height,
  TextDecoration? decoration,
  Color? decorationColor,
  double? decorationThickness,
}) {
  return TextStyle(
    fontFamily: 'manrope',
    fontSize: fontSize,
    color: color,
    fontWeight: FontWeight.w900,
    height: height,
    decoration: decoration,
    decorationColor: decorationColor,
    decorationThickness: decorationThickness,
  );
}

//bricolage_grotesque
TextStyle regularBricolageTextStyle({
  required double fontSize,
  required Color color,
  TextDecoration? decoration,
  Color? decorationColor,
  double? height,
  double? decorationThickness,
}) {
  return TextStyle(
    fontFamily: 'bricolage_grotesque',
    fontSize: fontSize,
    color: color,
    fontWeight: FontWeight.w400,
    height: height,
    decoration: decoration,
    decorationColor: decorationColor,
    decorationThickness: decorationThickness,
  );
}

TextStyle mediumBricolageTextStyle({
  required double fontSize,
  required Color color,
  double? height,
  TextDecoration? decoration,
  Color? decorationColor,
  double? decorationThickness,
}) {
  return TextStyle(
    fontFamily: 'bricolage_grotesque',
    fontSize: fontSize,
    color: color,
    fontWeight: FontWeight.w500,
    height: height,
    decoration: decoration,
    decorationColor: decorationColor,
    decorationThickness: decorationThickness,
  );
}

TextStyle semiBoldBricolageTextStyle({
  required double fontSize,
  required Color color,
  double? height,
}) {
  return TextStyle(
    fontFamily: 'bricolage_grotesque',
    fontSize: fontSize,
    color: color,
    fontWeight: FontWeight.w600,
    height: height,
  );
}

TextStyle boldBricolageTextStyle({
  required double fontSize,
  required Color color,
  double? height,
  TextDecoration? decoration,
  Color? decorationColor,
  double? decorationThickness,
}) {
  return TextStyle(
    fontFamily: 'bricolage_grotesque',
    fontSize: fontSize,
    color: color,
    fontWeight: FontWeight.w700,
    height: height,
    decoration: decoration,
    decorationColor: decorationColor,
    decorationThickness: decorationThickness,
  );
}

TextStyle extraboldBricolageTextStyle({
  required double fontSize,
  required Color color,
  double? height,
  TextDecoration? decoration,
  Color? decorationColor,
  double? decorationThickness,
}) {
  return TextStyle(
    fontFamily: 'bricolage_grotesque',
    fontSize: fontSize,
    color: color,
    fontWeight: FontWeight.w900,
    height: height,
    decoration: decoration,
    decorationColor: decorationColor,
    decorationThickness: decorationThickness,
  );
}


/// APP BAR TEXT
TextStyle appBarTextStyle({double? fontSize, required Color color}) {
  return TextStyle(
    fontFamily: 'Inter',
    fontSize: fontSize ?? dimen20,
    color: color,
    fontWeight: FontWeight.w700,
  );
}

/// FONT SIZES
var dimen8 = 7.0.sp;
var dimen9 = 8.0.sp;
var dimen10 = 9.0.sp;
var dimen11 = 10.0.sp;
var dimen12 = 11.0.sp;
var dimen13 = 12.0.sp;
var dimen14 = 13.0.sp;
var dimen15 = 14.0.sp;
var dimen16 = 15.0.sp;
var dimen17 = 16.0.sp;
var dimen18 = 17.0.sp;
var dimen19 = 18.0.sp;
var dimen20 = 19.0.sp;
var dimen21 = 20.0.sp;
var dimen22 = 21.0.sp;
var dimen23 = 22.0.sp;
var dimen24 = 23.0.sp;
var dimen25 = 24.0.sp;
var dimen26 = 26.0.sp;
var dimen27 = 27.0.sp;
var dimen28 = 28.0.sp;
var dimen29 = 29.0.sp;
var dimen30 = 30.0.sp;
var dimen31 = 31.0.sp;
var dimen32 = 32.0.sp;
var dimen36 = 36.0.sp;
var dimen50 = 50.0.sp;
