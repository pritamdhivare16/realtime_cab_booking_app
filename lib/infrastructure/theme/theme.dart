import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'button.theme.dart';
import 'colors.theme.dart';

ThemeData themeData = ThemeData(
  colorScheme: ColorScheme.fromSeed(
    seedColor: ColorsTheme.colPrimary,
    primary: ColorsTheme.colPrimary,
    secondary: ColorsTheme.colSecondary,
    brightness: Brightness.dark,
    background: ColorsTheme.colBackground,
  ),
  primaryColor: ColorsTheme.colPrimary,
  hintColor: ColorsTheme.colHint,
  appBarTheme: AppBarTheme(
    backgroundColor: Colors.white, // ColorsTheme.col0B1437,
    elevation: 0,

    titleTextStyle: TextStyle(
      color: Colors.white,
      fontSize: 18,
      fontWeight: FontWeight.w600,
    ),

    iconTheme: IconThemeData(
      color: Colors.white, // ✅ WHITE ICONS
    ),

    // systemOverlayStyle: SystemUiOverlayStyle(
    //   statusBarColor: Colors.transparent, // ✅ IMPORTANT
    //   statusBarIconBrightness: Brightness.light, // ✅ WHITE ICONS
    // ),
    systemOverlayStyle: SystemUiOverlayStyle(
      statusBarColor: Colors.white, // ✅ white bar
      statusBarIconBrightness: Brightness.light, // ✅ Android → black icons
      statusBarBrightness: Brightness.light, // ✅ iOS → black icons
    ),
  ),
  elevatedButtonTheme: buttonTheme,
  fontFamily: "Plus Jakarta Sans",
  scaffoldBackgroundColor: ColorsTheme.col0e1016,
  useMaterial3: true,
);
