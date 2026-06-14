import 'package:get/get.dart';
import 'package:realtime_cab_booking_app/presentation/auth/splash/splash_controller.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SplashController());
  }
}
