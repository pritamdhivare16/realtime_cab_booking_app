import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'loading_widget.dart';

abstract class BaseView<Controller> extends GetView<Controller> {
  final GlobalKey<ScaffoldState> globalKey = GlobalKey<ScaffoldState>();

  BaseView({super.key});

  Widget body(BuildContext context);

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      child: Stack(
        children: [
          annotatedRegion(context),
          isLoading() ? const LoadingWidget() : const SizedBox(),
        ],
      ),
      onWillPop: () async {
        return onBackPressed();
      },
    );
  }

  Widget annotatedRegion(BuildContext context) {
    return AnnotatedRegion(
      value: SystemUiOverlayStyle(
        statusBarColor: statusBarColor(),
        statusBarIconBrightness: statusBarIconBrightness(),
        statusBarBrightness: statusBarBrightness(),
      ),
      child: Material(color: Colors.transparent, child: pageScaffold(context)),
    );
  }

  Brightness statusBarBrightness() => Brightness.dark; //Brightness.light

  Brightness statusBarIconBrightness() =>
      statusBarBrightness() == Brightness.light
          ? Brightness.dark
          : Brightness.light;

  Widget pageScaffold(BuildContext context) {
    return overlayWidget() == null
        ? Scaffold(
          backgroundColor: pageBackgroundColor(),
          resizeToAvoidBottomInset: resizeToAvoidBottomInset(),
          extendBody: extendBody(),
          key: globalKey,
          body: body(context),
          appBar: appBar(),
          bottomNavigationBar: bottomNavigationBar(),
          drawer: appDrawer(),
          floatingActionButton: floatingActionButton(),
        )
        : Stack(
          children: [
            Scaffold(
              backgroundColor: pageBackgroundColor(),
              resizeToAvoidBottomInset: resizeToAvoidBottomInset(),
              extendBody: extendBody(),
              key: globalKey,
              body: body(context),
              appBar: appBar(),
              bottomNavigationBar: bottomNavigationBar(),
              drawer: appDrawer(),
              floatingActionButton: floatingActionButton(),
            ),
            overlayWidget()!,
          ],
        );
  }

  Widget showErrorSnackBar(String message) {
    final snackBar = SnackBar(content: Text(message));
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      ScaffoldMessenger.of(Get.context!).showSnackBar(snackBar);
    });

    return Container();
  }

  void showToast(String message) {}

  Color pageBackgroundColor() => Get.theme.colorScheme.background;

  bool resizeToAvoidBottomInset() => true;

  bool extendBody() => false;

  Color statusBarColor() => Colors.transparent;

  Widget? bottomNavigationBar() {
    return null;
  }

  appBar() {
    if (GetPlatform.isIOS) {
      return PreferredSize(
        preferredSize: const Size(0, 0),
        child: AppBar(
          centerTitle: false,
          backgroundColor: Colors.white,
          automaticallyImplyLeading: false,
          primary: false,
        ),
      );
    }
    return null;
  }

  Widget? appDrawer() {
    return null;
  }

  Widget? floatingActionButton() {
    return null;
  }

  Widget? overlayWidget() {
    return null;
  }

  bool isLoading() {
    return false;
  }

  bool onBackPressed() {
    return true;
  }
}
