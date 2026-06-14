import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';
import 'package:realtime_cab_booking_app/firebase_options.dart';
import 'package:realtime_cab_booking_app/infrastructure/navigation/navigation.dart';
import 'package:realtime_cab_booking_app/infrastructure/navigation/routes.dart';
import 'package:realtime_cab_booking_app/infrastructure/services/language_translation/language_change_provider.dart';
import 'package:realtime_cab_booking_app/infrastructure/services/language_translation/language_translations.dart';
import 'package:realtime_cab_booking_app/infrastructure/services/notification_services.dart';
import 'package:realtime_cab_booking_app/infrastructure/theme/colors.theme.dart';
import 'package:realtime_cab_booking_app/infrastructure/theme/theme.dart';
import 'package:realtime_cab_booking_app/infrastructure/utils/network_controller.dart';
import 'package:sizer/sizer.dart';

final RouteObserver<ModalRoute<void>> routeObserver =
    RouteObserver<ModalRoute<void>>();
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(
      statusBarColor: ColorsTheme.col0B1437,
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.light, // ✅ iOS → black icons
    ),
  );

  // ✅ Initialize Firebase safely
  try {
    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
      debugPrint("✅ Firebase initialized successfully.");
    } else {
      debugPrint("⚠️ Firebase already initialized.");
    }
  } catch (e, stack) {
    debugPrint("❌ Firebase initialization error: $e");
    debugPrint(stack.toString());
  }

  // ✅ Allow self-signed certificates (for dev only)
  HttpOverrides.global = MyHttpOverrides();

  // ✅ Initialize Notification Services
  await NotificationService.initialize();
  // print("Working");
  Get.put(NetworkController());

  // ✅ Request Notification Permission if denied
  if (await Permission.notification.isDenied) {
    await Permission.notification.request();
  }

  // ✅ Get FCM Token safely
  try {
    await Future.delayed(
      const Duration(seconds: 1),
    ); // Ensure Firebase is ready
    final fcmToken = await NotificationService.getFCMToken();
    debugPrint("📱 FCM Token: $fcmToken");
  } catch (e) {
    debugPrint("⚠️ Error fetching FCM Token: $e");
  }

  // ✅ Ensure screen size is set before running app
  await ScreenUtil.ensureScreenSize();

  // runApp(const MyApp());
  runApp(
    ChangeNotifierProvider(
      create: (_) => LanguageChangeProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Uri? uri;
  String? deepLinkId;
  String? itemId;
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  @override
  void initState() {
    super.initState();
    // initUniLinks();
  }

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      useInheritedMediaQuery: true,
      designSize: const Size(375, 813),
      minTextAdapt: true,
      splitScreenMode: true,
      child: Sizer(
        builder: (context, orientation, deviceType) {
          return Directionality(
            textDirection: TextDirection.ltr,
            child: GetMaterialApp(
              navigatorObservers: [routeObserver],
              navigatorKey: navigatorKey,
              initialRoute: Routes.splash,
              getPages: AppPages.pageList,
              debugShowCheckedModeBanner: false,
              theme: themeData,
              builder: (context, Widget? child) {
                final MediaQueryData data = MediaQuery.of(context);
                return MediaQuery(
                  data: data.copyWith(textScaler: const TextScaler.linear(1.1)),
                  child: child!,
                );
              },
              // supportedLocales: AppTranslations.locales,
              // locale: AppTranslations.locale,
              // fallbackLocale: AppTranslations.fallbackLocale,
              // translations: AppTranslations(),
              translations: LanguageTranslations(),
              locale:
                  Provider.of<LanguageChangeProvider>(
                    context,
                  ).currentLocale, // 🔥 Updated
              fallbackLocale: const Locale('en'),
              unknownRoute: AppPages.pageList[0],
            ),
          );
        },
      ),
    );
  }
}

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}
