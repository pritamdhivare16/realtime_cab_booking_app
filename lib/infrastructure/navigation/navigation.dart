import 'package:get/get.dart';
import 'package:realtime_cab_booking_app/infrastructure/navigation/routes.dart';
import 'package:realtime_cab_booking_app/presentation/auth/splash/splash_binding.dart';
import 'package:realtime_cab_booking_app/presentation/auth/splash/splash_screen.dart';

class AppPages {
  static List<GetPage> pageList = [
    GetPage(
      name: Routes.splash,
      page: () => SplashScreen(),
      binding: SplashBinding(),
    ),

    // GetPage(
    //   name: Routes.login,
    //   page: () => LoginScreen(),
    //   binding: LoginBinding(),
    // ),
    // GetPage(
    //   name: Routes.verifyOtp,
    //   page: () => VerifyOtpScreen(),
    //   binding: VerifyOtpBinding(),
    // ),
    // GetPage(
    //   name: Routes.createAccount,
    //   page: () => CreateAccountScreen(),
    //   binding: CreateAccountBinding(),
    // ),
    // GetPage(
    //   name: Routes.slideScreen,
    //   page: () => SlideScreenScreen(),
    //   binding: SlideScreenBinding(),
    // ),
    // GetPage(
    //   name: Routes.intro,
    //   page: () => IntroScreen(),
    //   binding: IntroBinding(),
    // ),
    // GetPage(
    //   name: Routes.basehome,
    //   page: () => BasehomeScreen(),
    //   binding: BasehomeBinding(),
    // ),
    // GetPage(
    //   name: Routes.home,
    //   page: () => HomeScreen(),
    //   binding: HomeBinding(),
    // ),
    // GetPage(
    //   name: Routes.wallet,
    //   page: () => WalletScreen(),
    //   binding: WalletBinding(),
    // ),
  ];
}
